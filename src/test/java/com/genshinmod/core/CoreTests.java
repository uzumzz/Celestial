package com.genshinmod.core;

/** Plain-Java tests for the game rules (no Minecraft, no JUnit): run with `java -cp out com.genshinmod.core.CoreTests`. */
public final class CoreTests {
    static int passed = 0, failed = 0;

    static void check(boolean ok, String name) {
        if (ok) passed++; else { failed++; System.out.println("FAIL: " + name); }
    }
    static boolean near(double a, double b) { return Math.abs(a - b) < 1e-6; }

    static final PassiveEngine E = new PassiveEngine();

    static Stats stats(double cr, double cd, double em, double[] bonus) { return new Stats(cr, cd, 1.0, em, 300, 200, bonus); }
    static double[] bonus(Element e, double v) { double[] b = new double[Element.values().length]; b[e.ordinal()] = v; return b; }
    static Loadout load(Characters.Info c, int weapon, int refine, int cons, int[] sets, Stats s) { return new Loadout(c, weapon, refine, cons, sets, s); }
    static HitContext hit(HitKind k, double dmg, boolean weak, int flight, long tick) { return new HitContext(k, dmg, weak, flight, tick); }
    static DamageResult run(Loadout l, HitContext h, BuffBook b, double roll) { return E.resolve(l, h, b, () -> roll); }

    public static void main(String[] a) {
        // ---------- CRIT
        Loadout plain = load(Characters.AMBER, 1, 1, 0, null, stats(0.05, 0.50, 0, null));
        DamageResult r = run(plain, hit(HitKind.NORMAL, 10, false, 0, 0), new BuffBook(), 0.99);
        check(!r.crit() && near(r.finalDamage(), 10), "no crit, no bonus -> vanilla damage");
        r = run(plain, hit(HitKind.NORMAL, 10, false, 0, 0), new BuffBook(), 0.01);
        check(r.crit() && near(r.finalDamage(), 15) && near(r.critMultiplier(), 1.5), "crit multiplies by 1 + CRIT DMG");
        r = run(plain, hit(HitKind.NORMAL, 10, false, 0, 0), new BuffBook(), 0.0499);
        check(r.crit(), "crit just under the rate");
        r = run(plain, hit(HitKind.NORMAL, 10, false, 0, 0), new BuffBook(), 0.05);
        check(!r.crit(), "no crit exactly at the rate");
        Loadout always = load(Characters.AMBER, 1, 1, 0, null, stats(2.0, 1.0, 0, null));
        check(run(always, hit(HitKind.NORMAL, 10, false, 0, 0), new BuffBook(), 0.999).crit(), "crit rate above 100% always crits");
        Loadout never = load(Characters.AMBER, 1, 1, 0, null, stats(-1.0, 1.0, 0, null));
        check(!run(never, hit(HitKind.NORMAL, 10, false, 0, 0), new BuffBook(), 0.0).crit(), "negative crit rate never crits");
        // statistical: 5% crit rate over many rolls
        java.util.Random rnd = new java.util.Random(7);
        int crits = 0; for (int i = 0; i < 20000; i++) if (E.resolve(plain, hit(HitKind.NORMAL, 10, false, 0, 0), new BuffBook(), rnd::nextDouble).crit()) crits++;
        check(Math.abs(crits / 20000.0 - 0.05) < 0.01, "crit frequency matches the crit rate (" + crits / 200.0 + "%)");

        // ---------- element + DMG bonus
        check(E.elementFor(plain, HitKind.NORMAL) == Element.PHYSICAL, "bow normal attack is physical");
        check(E.elementFor(plain, HitKind.CHARGED) == Element.PYRO, "Amber aimed shot is Pyro");
        check(E.elementFor(plain, HitKind.ELEMENTAL) == Element.PYRO, "Amber skills are Pyro");
        Loadout barb = load(Characters.BARBARA, 2, 1, 0, null, stats(0, 0.5, 0, null));
        check(E.elementFor(barb, HitKind.NORMAL) == Element.HYDRO, "catalyst normal attack is elemental");
        Loadout pyro = load(Characters.AMBER, 1, 1, 0, null, stats(0, 0.5, 0, bonus(Element.PYRO, 0.466)));
        check(near(run(pyro, hit(HitKind.CHARGED, 10, false, 0, 0), new BuffBook(), 0.9).finalDamage(), 14.66), "Pyro DMG bonus applies to a Pyro hit");
        check(near(run(pyro, hit(HitKind.NORMAL, 10, false, 0, 0), new BuffBook(), 0.9).finalDamage(), 10), "Pyro DMG bonus does not apply to a physical hit");

        // ---------- weapon passives
        for (int rf = 1; rf <= 5; rf++) {
            Loadout rust = load(Characters.AMBER, PassiveEngine.RUST, rf, 0, null, stats(0, 0.5, 0, null));
            check(near(run(rust, hit(HitKind.NORMAL, 10, false, 0, 0), new BuffBook(), 0.9).finalDamage(), 10 * (1 + 0.30 + 0.10 * rf)), "Rust R" + rf + " normal attack");
            check(near(run(rust, hit(HitKind.CHARGED, 10, false, 0, 0), new BuffBook(), 0.9).finalDamage(), 9.0), "Rust R" + rf + " charged -10%");
        }
        Loadout oath = load(Characters.AMBER, PassiveEngine.SHARPSHOOTERS_OATH, 1, 0, null, stats(0, 0.5, 0, null));
        check(near(run(oath, hit(HitKind.CHARGED, 10, true, 0, 0), new BuffBook(), 0.9).finalDamage(), 12.4), "Sharpshooter's Oath weak point +24%");
        check(near(run(oath, hit(HitKind.CHARGED, 10, false, 0, 0), new BuffBook(), 0.9).finalDamage(), 10.0), "Sharpshooter's Oath needs a weak point");
        Loadout oath5 = load(Characters.AMBER, PassiveEngine.SHARPSHOOTERS_OATH, 5, 0, null, stats(0, 0.5, 0, null));
        check(near(run(oath5, hit(HitKind.CHARGED, 10, true, 0, 0), new BuffBook(), 0.9).finalDamage(), 14.8), "Sharpshooter's Oath R5 +48%");
        Loadout amos = load(Characters.AMBER, PassiveEngine.AMOS_BOW, 1, 0, null, stats(0, 0.5, 0, null));
        check(near(run(amos, hit(HitKind.CHARGED, 10, false, 10, 0), new BuffBook(), 0.9).finalDamage(), 15.2), "Amos' Bow R1, 5 stacks: +12% +5x8%");
        check(near(run(amos, hit(HitKind.CHARGED, 10, false, 4, 0), new BuffBook(), 0.9).finalDamage(), 12.8), "Amos' Bow R1, 2 stacks");
        check(near(run(amos, hit(HitKind.CHARGED, 10, false, 100, 0), new BuffBook(), 0.9).finalDamage(), 15.2), "Amos' Bow stacks cap at 5");
        check(near(run(amos, hit(HitKind.ELEMENTAL, 10, false, 0, 0), new BuffBook(), 0.9).finalDamage(), 10.0), "Amos' Bow does not boost skills");

        // ---------- artifact sets
        int[] wand = new int[6]; wand[PassiveEngine.WANDERERS] = 4;
        Loadout w4 = load(Characters.AMBER, 1, 1, 0, wand, stats(0, 0.5, 0, null));
        check(near(run(w4, hit(HitKind.CHARGED, 10, false, 0, 0), new BuffBook(), 0.9).finalDamage(), 13.5), "Wanderer's Troupe 4pc: charged +35%");
        check(near(run(w4, hit(HitKind.NORMAL, 10, false, 0, 0), new BuffBook(), 0.9).finalDamage(), 10.0), "Wanderer's Troupe 4pc: normal unchanged");
        wand[PassiveEngine.WANDERERS] = 3;
        check(near(run(load(Characters.AMBER, 1, 1, 0, wand, stats(0, 0.5, 0, null)), hit(HitKind.CHARGED, 10, false, 0, 0), new BuffBook(), 0.9).finalDamage(), 10.0), "3 pieces give no 4pc bonus");
        int[] glad = new int[6]; glad[PassiveEngine.GLADIATORS] = 4;
        check(near(run(load(Characters.AMBER, 1, 1, 0, glad, stats(0, 0.5, 0, null)), hit(HitKind.NORMAL, 10, false, 0, 0), new BuffBook(), 0.9).finalDamage(), 10.0), "Gladiator's 4pc does nothing for bow users (like the game)");
        int[] hod = new int[6]; hod[PassiveEngine.HEART_OF_DEPTH] = 4;
        Loadout h4 = load(Characters.AMBER, 1, 1, 0, hod, stats(0, 0.5, 0, null));
        BuffBook b = new BuffBook();
        check(near(run(h4, hit(HitKind.NORMAL, 10, false, 0, 0), b, 0.9).finalDamage(), 10.0), "Heart of Depth: no buff before a skill hit");
        run(h4, hit(HitKind.ELEMENTAL, 10, false, 0, 100), b, 0.9);
        check(near(run(h4, hit(HitKind.NORMAL, 10, false, 0, 110), b, 0.9).finalDamage(), 13.0), "Heart of Depth: +30% after a skill hit");
        check(near(run(h4, hit(HitKind.NORMAL, 10, false, 0, 100 + 300 + 1), b, 0.9).finalDamage(), 10.0), "Heart of Depth: expires after 15s");

        // ---------- talent / constellation / EM passives
        Loadout amber = load(Characters.AMBER, 1, 1, 0, null, stats(0, 0.5, 0, null));
        BuffBook b2 = new BuffBook();
        double atk = 300, base = 200;
        run(amber, hit(HitKind.CHARGED, 10, true, 0, 0), b2, 0.9);   // weak point -> Precise Shot starts
        double expect = 10 * (atk + 0.15 * base) / atk;
        check(near(run(amber, hit(HitKind.NORMAL, 10, false, 0, 40), b2, 0.9).finalDamage(), expect), "Amber A4 Precise Shot: ATK +15% after a weak-point aimed shot");
        check(near(run(amber, hit(HitKind.NORMAL, 10, false, 0, 205), b2, 0.9).finalDamage(), 10.0), "Amber A4 Precise Shot expires after 10s");
        Loadout c1 = load(Characters.AMBER, 1, 1, 1, null, stats(0, 0.5, 0, null));
        check(near(run(c1, hit(HitKind.CHARGED, 10, false, 0, 0), new BuffBook(), 0.9).finalDamage(), 12.0), "Amber C1: charged +20%");
        check(near(run(c1, hit(HitKind.NORMAL, 10, false, 0, 0), new BuffBook(), 0.9).finalDamage(), 10.0), "Amber C1 only affects aimed shots");
        Loadout fisC1 = load(Characters.FISCHL, 1, 1, 1, null, stats(0, 0.5, 0, null));
        check(near(run(fisC1, hit(HitKind.CHARGED, 10, false, 0, 0), new BuffBook(), 0.9).finalDamage(), 10.0), "Amber C1 does not leak to other characters");
        check(near(CombatMath.emBonus(0), 0) && near(CombatMath.emBonus(1400), 1.39), "EM bonus formula");
        Loadout em = load(Characters.AMBER, 1, 1, 0, null, stats(0, 0.5, 400, null));
        check(near(run(em, hit(HitKind.ELEMENTAL, 10, false, 0, 0), new BuffBook(), 0.9).finalDamage(), 10 * (1 + 2.78 * 400 / 1800)), "EM boosts elemental (reaction) damage");
        check(near(run(em, hit(HitKind.NORMAL, 10, false, 0, 0), new BuffBook(), 0.9).finalDamage(), 10.0), "EM does not boost plain hits");
        Loadout df = load(Characters.BARBARA, PassiveEngine.DAWNING_FROST, 1, 0, null, stats(0, 0.5, 0, null));
        BuffBook b3 = new BuffBook();
        run(df, hit(HitKind.CHARGED, 10, false, 0, 0), b3, 0.9);                       // starts +72 EM
        check(near(run(df, hit(HitKind.ELEMENTAL, 10, false, 0, 20), b3, 0.9).finalDamage(), 10 * (1 + 2.78 * 72 / (72 + 1400))), "Dawning Frost: +72 EM after a charged hit (the skill hit itself starts +48 afterwards)");
        check(near(run(df, hit(HitKind.ELEMENTAL, 10, false, 0, 25), b3, 0.9).finalDamage(), 10 * (1 + 2.78 * 120 / (120 + 1400))), "Dawning Frost: +72 and +48 together");
        check(near(run(df, hit(HitKind.ELEMENTAL, 10, false, 0, 210), b3, 0.9).finalDamage(), 10 * (1 + 2.78 * 48 / (48 + 1400))), "Dawning Frost: the charged-hit buff expires after 10s, the skill one is still up");
        BuffBook b4 = new BuffBook(); b4.put("x", 5, 1); b4.purge(10);
        check(b4.size() == 0, "buff book purges expired buffs");

        // ---------- energy
        EnergyConfig cfg = EnergyConfig.defaults();
        EnergyState es = new EnergyState();
        EnergyState.Output o = es.tick(1, 100, new int[]{0, 0, 50, 0}, 0, cfg);
        check(o.activeValue() == 100 && o.stored()[2] == 50, "energy: first tick adopts the scores");
        o = es.tick(1, 100, new int[]{0, 0, 50, 0}, 2.0, cfg);
        check(o.activeValue() == 103 && o.stored()[2] == 53, "energy: passive regen applies to every character (" + o.activeValue() + ")");
        o = es.tick(2, 103, new int[]{0, 103, 53, 3}, 0, cfg);
        check(o.active() == 2 && o.activeValue() == 53 && o.stored()[1] == 103, "energy: switching swaps the stored value into the bar");
        o = es.tick(2, 53, new int[]{0, 103, 53, 3}, 0, cfg);
        check(o.activeValue() == 53, "energy: no phantom change after the write");
        o = es.tick(2, 0, new int[]{0, 103, 53, 3}, 0, cfg);
        check(o.activeValue() == 0 && o.stored()[1] == 103, "energy: a burst reset of the bar is adopted");
        o = es.tick(1, 0, new int[]{0, 103, 0, 3}, 0, cfg);
        check(o.activeValue() == 103 && o.stored()[2] == 0, "energy: back to Amber restores her energy, Barbara keeps 0");
        // hits
        EnergyState hs = new EnergyState(); hs.tick(1, 0, new int[4], 0, cfg);
        hs.onHit(HitKind.NORMAL, 1, new boolean[]{false, true, true, false}, new double[]{0, 1.5, 1.0, 1.0}, cfg);
        check(near(hs.energyOf(1), 7.5) && near(hs.energyOf(2), 2.5) && near(hs.energyOf(3), 0), "energy: hit gain scales with ER, off-field team share, non-team gets none");
        hs.onHit(HitKind.ELEMENTAL, 1, new boolean[]{false, true, false, false}, new double[]{0, 1.0, 1.0, 1.0}, cfg);
        check(near(hs.energyOf(1), 22.5), "energy: skill hits give more");
        for (int i = 0; i < 100; i++) hs.onHit(HitKind.ELEMENTAL, 1, new boolean[]{false, true, true, true}, new double[]{0, 2, 2, 2}, cfg);
        check(near(hs.energyOf(1), 300), "energy: capped at the bar maximum");

        // ---------- damage log + text
        DamageLog log = new DamageLog();
        log.add(new DamageLog.Entry(0, 10, false, Element.PYRO, HitKind.NORMAL));
        log.add(new DamageLog.Entry(20, 30, true, Element.PYRO, HitKind.CHARGED));
        check(near(log.total(), 40) && log.hits() == 2 && log.crits() == 1 && near(log.critShare(), 0.5), "log: totals and crit share");
        check(near(log.dps(40, 100), 8.0), "log: DPS over a 5s window");
        check(near(log.dps(200, 100), 0.0), "log: old hits leave the DPS window");
        DamageResult crit = new DamageResult(31.7, true, Element.PYRO, HitKind.CHARGED, 1.5, java.util.List.of());
        check(DamageFormat.floating(crit, 1.0).equals("31.7!"), "text: crit gets a !");
        check(DamageFormat.floating(new DamageResult(12.44, false, Element.PYRO, HitKind.NORMAL, 1.0, java.util.List.of()), 1.0).equals("12.4"), "text: plain hit");
        check(DamageFormat.actionBar(crit, 42.1, 1.0).equals("Pyro 31.7  CRIT x1.50  |  DPS 42.1"), "text: action bar line");
        check(DamageFormat.floating(crit, 10.0).equals("317.0!"), "text: display scale");

        System.out.println(passed + " passed, " + failed + " failed");
        if (failed > 0) System.exit(1);
    }
}
