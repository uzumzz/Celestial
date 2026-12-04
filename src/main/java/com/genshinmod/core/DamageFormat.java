package com.genshinmod.core;

import java.util.Locale;

/** Text shown to the player. Pure strings; the Minecraft layer turns them into components. */
public final class DamageFormat {
    private DamageFormat() {}

    public static String number(double v, double displayScale) {
        return String.format(Locale.ROOT, "%.1f", v * displayScale);
    }

    /** Floating text above the target, e.g. "12.4" or "31.7!" for a crit. */
    public static String floating(DamageResult r, double displayScale) {
        return number(r.finalDamage(), displayScale) + (r.crit() ? "!" : "");
    }

    /** Action bar line, e.g. "Pyro 31.7 CRIT x1.50 | DPS 42.1". */
    public static String actionBar(DamageResult r, double dps, double displayScale) {
        String el = r.element().name().charAt(0) + r.element().name().substring(1).toLowerCase(Locale.ROOT);
        return el + " " + number(r.finalDamage(), displayScale) + (r.crit() ? "  CRIT x" + String.format(Locale.ROOT, "%.2f", r.critMultiplier()) : "")
                + "  |  DPS " + String.format(Locale.ROOT, "%.1f", dps * displayScale);
    }
}
