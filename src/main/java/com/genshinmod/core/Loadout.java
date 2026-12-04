package com.genshinmod.core;

/** Everything the combat rules need to know about the active character. */
public record Loadout(Characters.Info character, int weaponId, int refine, int constellation, int[] setCounts, Stats stats) {
    public Loadout {
        if (setCounts == null || setCounts.length < 6) setCounts = new int[6];   // index 1..5 = artifact set ids
        if (refine < 1) refine = 1;
        if (refine > 5) refine = 5;
    }

    public int setCount(int setId) { return setId >= 1 && setId < setCounts.length ? setCounts[setId] : 0; }
}
