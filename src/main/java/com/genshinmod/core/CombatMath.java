package com.genshinmod.core;

/** Small formulas shared by the combat rules. */
public final class CombatMath {
    private CombatMath() {}

    public static double clamp(double v, double lo, double hi) { return Math.max(lo, Math.min(hi, v)); }

    /** Amplifying-reaction bonus from Elemental Mastery (the in-game vaporize/melt formula): +2.78 * EM / (EM + 1400). */
    public static double emBonus(double em) { return em <= 0 ? 0.0 : 2.78 * em / (em + 1400.0); }
}
