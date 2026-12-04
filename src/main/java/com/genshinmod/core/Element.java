package com.genshinmod.core;

/** Damage elements. The order matches the pack's scoreboard names (d&lt;name&gt;_&lt;character&gt;). */
public enum Element {
    PYRO("pyro", "#FF7A45"), HYDRO("hydro", "#4CC2FF"), DENDRO("dendro", "#8FD14F"), ELECTRO("electro", "#C69BFF"),
    ANEMO("anemo", "#74E3C1"), CRYO("cryo", "#A5E8F5"), GEO("geo", "#F0C24B"), PHYSICAL("phys", "#FFFFFF");

    public final String key;
    public final String color;

    Element(String key, String color) {
        this.key = key;
        this.color = color;
    }
}
