package com.genshinmod.mc;

import com.genshinmod.core.Characters;
import com.genshinmod.core.Element;
import com.genshinmod.core.Loadout;
import com.genshinmod.core.Stats;
import net.minecraft.server.level.ServerPlayer;

/** Reads the active character's numbers from the pack's scoreboards into the pure-Java rules. */
final class PlayerSnapshot {
    private PlayerSnapshot() {}

    static int activeCharacter(ServerPlayer p) { return Scores.get(p, "genshin_cur"); }

    /** @return the loadout of the active character, or null when the player has no active character. */
    static Loadout read(ServerPlayer p) {
        Characters.Info c = Characters.byId(activeCharacter(p));
        if (c == null) return null;
        String k = c.key();
        double[] bonus = new double[Element.values().length];
        for (Element e : Element.values()) bonus[e.ordinal()] = Scores.get(p, "genshin_d" + e.key + "_" + k) / 1000.0;   // tenths of a percent
        Stats stats = new Stats(
                Scores.get(p, "genshin_cr_" + k) / 1000.0,
                Scores.get(p, "genshin_cd_" + k) / 1000.0,
                Scores.get(p, "genshin_er_" + k) / 1000.0,
                Scores.get(p, "genshin_em_" + k),
                Scores.get(p, "genshin_atk_" + k),
                Scores.get(p, "genshin_atkb_" + k),
                bonus);
        int[] sets = new int[6];
        for (int s = 1; s <= 5; s++) sets[s] = Scores.get(p, "genshin_setc" + s + "_" + k);
        return new Loadout(c, Scores.get(p, "genshin_cw_" + k), Math.max(1, Scores.get(p, "genshin_cwref_" + k)),
                Scores.get(p, "genshin_cons_" + k), sets, stats);
    }

    static double[] energyRecharge(ServerPlayer p) {
        double[] er = new double[Characters.count() + 1];
        for (int id = 1; id <= Characters.count(); id++) er[id] = Math.max(0.0, Scores.get(p, "genshin_er_" + Characters.byId(id).key()) / 1000.0);
        return er;
    }

    static boolean[] inTeam(ServerPlayer p) {
        boolean[] t = new boolean[Characters.count() + 1];
        // the pack mirrors its genshin_team_<name> tags into genshin_in_<name> scores every tick
        for (int id = 1; id <= Characters.count(); id++) t[id] = Scores.get(p, "genshin_in_" + Characters.byId(id).key()) > 0;
        return t;
    }
}
