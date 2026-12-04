package com.genshinmod.core;

import java.util.ArrayList;
import java.util.List;
import java.util.function.DoubleSupplier;

/**
 * Turns one vanilla hit into a Genshin-style hit: element, damage bonuses, weapon / artifact / talent passives,
 * Elemental Mastery and the CRIT roll. Pure Java so it can be unit-tested without Minecraft.
 *
 * final = vanilla x ATK buffs x (1 + sum of DMG bonuses) x extra multipliers x EM bonus x (1 + CRIT DMG if it crits)
 */
public final class PassiveEngine {
    // weapon ids (see the pack's weapon catalog)
    public static final int SHARPSHOOTERS_OATH = 3, RUST = 4, AMOS_BOW = 5, DAWNING_FROST = 7;
    // artifact set ids
    public static final int GLADIATORS = 1, WANDERERS = 2, CRIMSON_WITCH = 3, THUNDERING_FURY = 4, HEART_OF_DEPTH = 5;
    private static final long SECOND = 20;

    public Element elementFor(Loadout l, HitKind kind) {
        Characters.Info c = l.character();
        return switch (kind) {
            case ELEMENTAL, CHARGED -> c.element();
            case NORMAL -> c.weapon() == WeaponType.CATALYST ? c.element() : Element.PHYSICAL;
        };
    }

    public DamageResult resolve(Loadout l, HitContext h, BuffBook buffs, DoubleSupplier rng) {
        final long now = h.gameTick();
        final Stats st = l.stats();
        final HitKind kind = h.kind();
        final int r = l.refine();
        final List<String> notes = new ArrayList<>();
        buffs.purge(now);

        // ---- additive damage bonus
        final Element element = elementFor(l, kind);
        double bonus = st.bonus(element);
        if (bonus != 0) notes.add(element.key + " DMG bonus " + pct(bonus));
        boolean direct = kind == HitKind.NORMAL || kind == HitKind.CHARGED;

        switch (l.weaponId()) {
            case SHARPSHOOTERS_OATH -> {
                if (h.weakPoint()) { double v = 0.24 + 0.06 * (r - 1); bonus += v; notes.add("Precise " + pct(v)); }
            }
            case RUST -> {
                if (kind == HitKind.NORMAL) { double v = 0.40 + 0.10 * (r - 1); bonus += v; notes.add("Rapid Firing " + pct(v)); }
                if (kind == HitKind.CHARGED) { bonus -= 0.10; notes.add("Rapid Firing -10%"); }
            }
            case AMOS_BOW -> {
                if (direct) {
                    double v = 0.12 + 0.02 * (r - 1);
                    int stacks = Math.min(5, Math.max(0, h.flightTicks() / 2));   // one stack per 0.1s in the air
                    double per = 0.08 + 0.02 * (r - 1);
                    bonus += v + stacks * per;
                    notes.add("Strong-Willed " + pct(v + stacks * per));
                }
            }
            default -> { }
        }
        if (l.setCount(WANDERERS) >= 4 && kind == HitKind.CHARGED
                && (l.character().weapon() == WeaponType.BOW || l.character().weapon() == WeaponType.CATALYST)) {
            bonus += 0.35; notes.add("Wanderer's Troupe 4pc +35%");
        }
        if (l.setCount(GLADIATORS) >= 4 && kind == HitKind.NORMAL && l.character().weapon() == WeaponType.MELEE) {
            bonus += 0.35; notes.add("Gladiator's Finale 4pc +35%");
        }
        if (direct && buffs.active("heart_of_depth", now)) {
            bonus += buffs.value("heart_of_depth", now); notes.add("Heart of Depth 4pc +30%");
        }

        // ---- multiplicative parts
        double atkMult = 1.0;
        if (buffs.active("precise_shot", now) && st.atk() > 0) {
            atkMult = (st.atk() + buffs.value("precise_shot", now) * st.baseAtk()) / st.atk();
            notes.add("Precise Shot ATK +15%");
        }
        double extra = 1.0;
        if (l.character().id() == Characters.AMBER.id() && l.constellation() >= 1 && kind == HitKind.CHARGED) {
            extra *= 1.20;                                                      // C1: the second arrow deals 20%
            notes.add("C1 second arrow +20%");
        }
        double em = st.elementalMastery() + buffs.value("dawning_frost_charged", now) + buffs.value("dawning_frost_skill", now);
        double emMult = 1.0;
        if (kind == HitKind.ELEMENTAL && em > 0) {
            emMult += CombatMath.emBonus(em);
            notes.add("EM " + Math.round(em) + " +" + Math.round(CombatMath.emBonus(em) * 100) + "%");
        }

        // ---- CRIT
        double rate = CombatMath.clamp(st.critRate(), 0.0, 1.0);
        boolean crit = rng.getAsDouble() < rate;
        double critMult = crit ? 1.0 + Math.max(0.0, st.critDmg()) : 1.0;

        double result = h.vanillaDamage() * atkMult * Math.max(0.0, 1.0 + bonus) * extra * emMult * critMult;
        // ---- effects that START on this hit: they apply to the NEXT hits, not to the one that triggers them (like the game)
        if (l.weaponId() == DAWNING_FROST) {
            if (kind == HitKind.CHARGED) buffs.put("dawning_frost_charged", now + 10 * SECOND, 72);
            if (kind == HitKind.ELEMENTAL) buffs.put("dawning_frost_skill", now + 10 * SECOND, 48);
        }
        if (l.character().id() == Characters.AMBER.id() && kind == HitKind.CHARGED && h.weakPoint()) {
            buffs.put("precise_shot", now + 10 * SECOND, 0.15);                 // Amber A4: ATK +15% for 10s
        }
        if (l.setCount(HEART_OF_DEPTH) >= 4 && kind == HitKind.ELEMENTAL) {
            buffs.put("heart_of_depth", now + 15 * SECOND, 0.30);               // 4pc: skill -> NA/CA DMG +30% for 15s
        }

        return new DamageResult(result, crit, element, kind, critMult, notes);
    }

    private static String pct(double v) { return (v >= 0 ? "+" : "") + Math.round(v * 100) + "%"; }
}
