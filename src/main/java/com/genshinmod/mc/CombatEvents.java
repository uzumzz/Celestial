package com.genshinmod.mc;

import com.genshinmod.Config;
import com.genshinmod.GenshinMod;
import com.genshinmod.core.DamageLog;
import com.genshinmod.core.DamageResult;
import com.genshinmod.core.HitContext;
import com.genshinmod.core.HitKind;
import com.genshinmod.core.Loadout;
import com.genshinmod.core.PassiveEngine;
import java.lang.reflect.Method;
import java.util.HashMap;
import java.util.Map;
import net.minecraft.server.level.ServerPlayer;
import net.minecraft.world.damagesource.DamageSource;
import net.minecraft.world.damagesource.DamageTypes;
import net.minecraft.world.entity.Entity;
import net.minecraft.world.entity.LivingEntity;
import net.neoforged.bus.api.SubscribeEvent;
import net.neoforged.fml.common.EventBusSubscriber;
import net.neoforged.neoforge.event.entity.living.LivingIncomingDamageEvent;

/**
 * Every hit a player lands is passed through the Genshin combat rules:
 *  - melee: a fully charged swing counts as a CHARGED attack, spam clicking as NORMAL,
 *  - arrows: a fully drawn arrow is an aimed (CHARGED) shot, a weak-point hit is an arrow hitting the upper quarter of the target,
 *  - everything else the pack deals "by @p" (skills, bursts, reactions) is ELEMENTAL.
 * The pack's 80 damage commands name the nearest player as the attacker, which is what makes them visible here.
 */
@EventBusSubscriber(modid = GenshinMod.MODID)
public final class CombatEvents {
    private static final PassiveEngine ENGINE = new PassiveEngine();
    private static final Map<Class<?>, Method> CRIT_ARROW = new HashMap<>();

    private CombatEvents() {}

    @SubscribeEvent
    public static void onIncomingDamage(LivingIncomingDamageEvent event) {
        DamageSource source = event.getSource();
        if (!(source.getEntity() instanceof ServerPlayer player)) return;
        LivingEntity target = event.getEntity();
        if (target == player || target instanceof ServerPlayer) return;
        if (event.getAmount() <= 0.0F) return;
        Loadout loadout = PlayerSnapshot.read(player);
        if (loadout == null) return;

        Entity direct = source.getDirectEntity();
        HitKind kind;
        boolean weakPoint = false;
        int flightTicks = 0;
        if (source.is(DamageTypes.PLAYER_ATTACK)) {
            kind = player.getAttackStrengthScale(0.5F) >= 0.9F ? HitKind.CHARGED : HitKind.NORMAL;
        } else if (source.is(DamageTypes.ARROW) && direct != null) {
            kind = isFullyDrawn(direct) ? HitKind.CHARGED : HitKind.NORMAL;
            flightTicks = direct.tickCount;
            weakPoint = direct.getY() >= target.getY() + target.getBbHeight() * 0.75;
        } else {
            kind = HitKind.ELEMENTAL;
        }

        Runtime.PlayerData data = Runtime.of(player.getUUID());
        // every hit charges energy, even when the combat tuning is switched off
        data.energy.onHit(kind, loadout.character().id(), PlayerSnapshot.inTeam(player), PlayerSnapshot.energyRecharge(player), Runtime.energyConfig());
        if (!Config.COMBAT_ENABLED.getAsBoolean()) return;

        DamageResult result = ENGINE.resolve(loadout, new HitContext(kind, event.getAmount(), weakPoint, flightTicks, Runtime.ticks),
                data.buffs, Runtime.RNG::nextDouble);
        event.setAmount((float) result.finalDamage());
        data.log.add(new DamageLog.Entry(Runtime.ticks, result.finalDamage(), result.crit(), result.element(), kind));
        DamageText.show(player, target, result, data.log);
    }

    /** Vanilla arrows expose isCritArrow() (true for a fully drawn bow). Looked up by reflection so a moved package cannot break the build. */
    private static boolean isFullyDrawn(Entity arrow) {
        Method m = CRIT_ARROW.computeIfAbsent(arrow.getClass(), c -> {
            try { return c.getMethod("isCritArrow"); } catch (NoSuchMethodException ex) { return null; }
        });
        if (m == null) return false;
        try { return Boolean.TRUE.equals(m.invoke(arrow)); } catch (ReflectiveOperationException ex) { return false; }
    }
}
