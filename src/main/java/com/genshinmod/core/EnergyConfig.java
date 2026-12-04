package com.genshinmod.core;

/** Tunable energy numbers (all in "bar units"; the pack's energy bar holds 300). */
public record EnergyConfig(double max, double passivePerSecond, double hitNormal, double hitCharged, double hitElemental, double offFieldShare) {
    public static EnergyConfig defaults() { return new EnergyConfig(300, 1.5, 5, 10, 15, 0.5); }

    public double gainFor(HitKind kind) {
        return switch (kind) {
            case NORMAL -> hitNormal;
            case CHARGED -> hitCharged;
            case ELEMENTAL -> hitElemental;
        };
    }
}
