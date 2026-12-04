package com.genshinmod.core;

/** The combat stats of one character, already converted to plain numbers (0.05 = 5%). */
public record Stats(double critRate, double critDmg, double energyRecharge, double elementalMastery,
                    double atk, double baseAtk, double[] dmgBonus) {
    public Stats {
        if (dmgBonus == null || dmgBonus.length != Element.values().length) {
            dmgBonus = new double[Element.values().length];
        }
    }

    public double bonus(Element e) { return dmgBonus[e.ordinal()]; }

    public static Stats defaults() { return new Stats(0.05, 0.50, 1.0, 0, 100, 100, null); }
}
