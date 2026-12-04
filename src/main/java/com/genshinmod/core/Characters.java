package com.genshinmod.core;

/** The playable characters of the pack. Ids match the pack's genshin_cur scoreboard (1..3). */
public final class Characters {
    public record Info(int id, String key, String name, Element element, WeaponType weapon) {}

    public static final Info AMBER = new Info(1, "amber", "Amber", Element.PYRO, WeaponType.BOW);
    public static final Info BARBARA = new Info(2, "barbara", "Barbara", Element.HYDRO, WeaponType.CATALYST);
    public static final Info FISCHL = new Info(3, "fischl", "Fischl", Element.ELECTRO, WeaponType.BOW);
    private static final Info[] ALL = {AMBER, BARBARA, FISCHL};

    private Characters() {}

    public static int count() { return ALL.length; }

    /** @param id 1-based character id; returns null for 0 / unknown. */
    public static Info byId(int id) { return id >= 1 && id <= ALL.length ? ALL[id - 1] : null; }
}
