package com.genshinmod;

import net.neoforged.neoforge.common.ModConfigSpec;

/** Server-side tuning. Edit config/genshin-common.toml. */
public class Config {
    private static final ModConfigSpec.Builder BUILDER = new ModConfigSpec.Builder();

    public static final ModConfigSpec.BooleanValue COMBAT_ENABLED = BUILDER
            .comment("Master switch for the combat layer (CRIT, DMG bonuses, passives). Energy and the wish keep working.")
            .define("combatEnabled", true);
    public static final ModConfigSpec.BooleanValue DAMAGE_TEXT = BUILDER
            .comment("Show floating damage numbers above hit targets (crits are bigger and end with !).")
            .define("damageText", true);
    public static final ModConfigSpec.BooleanValue ACTION_BAR = BUILDER
            .comment("Show the last hit and your DPS on the action bar.")
            .define("actionBarSummary", true);
    public static final ModConfigSpec.DoubleValue DISPLAY_SCALE = BUILDER
            .comment("Multiplies the SHOWN damage only (use 10 to see Genshin-sized numbers). Real damage is unchanged.")
            .defineInRange("displayScale", 1.0, 0.01, 1000.0);

    public static final ModConfigSpec.DoubleValue ENERGY_PASSIVE = BUILDER
            .comment("Energy every character regenerates per second (bar holds 300).")
            .defineInRange("energyPassivePerSecond", 1.5, 0.0, 100.0);
    public static final ModConfigSpec.DoubleValue ENERGY_NORMAL = BUILDER
            .comment("Energy gained by the active character per normal hit (multiplied by Energy Recharge).")
            .defineInRange("energyPerNormalHit", 5.0, 0.0, 300.0);
    public static final ModConfigSpec.DoubleValue ENERGY_CHARGED = BUILDER
            .comment("Energy per charged / aimed hit.")
            .defineInRange("energyPerChargedHit", 10.0, 0.0, 300.0);
    public static final ModConfigSpec.DoubleValue ENERGY_ELEMENTAL = BUILDER
            .comment("Energy per skill / burst / reaction hit.")
            .defineInRange("energyPerElementalHit", 15.0, 0.0, 300.0);
    public static final ModConfigSpec.DoubleValue ENERGY_OFF_FIELD = BUILDER
            .comment("Share of a hit's energy that the other team members receive (0.5 = half).")
            .defineInRange("energyOffFieldShare", 0.5, 0.0, 1.0);

    public static final ModConfigSpec SPEC = BUILDER.build();
}
