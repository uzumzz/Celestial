package com.genshinmod.mc;

import net.minecraft.server.MinecraftServer;
import net.minecraft.server.level.ServerPlayer;
import net.minecraft.world.scores.Objective;
import net.minecraft.world.scores.ReadOnlyScoreInfo;
import net.minecraft.world.scores.Scoreboard;

/**
 * The only place that touches the scoreboard API. The datapack side keeps all of its state in scoreboards
 * (genshin_cur, genshin_energy, genshin_cr_amber, ...), so this is the bridge between the pack and the Java rules.
 */
final class Scores {
    private Scores() {}

    static MinecraftServer server(ServerPlayer p) { return p.level().getServer(); }

    static int get(ServerPlayer p, String objective) {
        Scoreboard sb = server(p).getScoreboard();
        Objective o = sb.getObjective(objective);
        if (o == null) return 0;
        ReadOnlyScoreInfo info = sb.getPlayerScoreInfo(p, o);
        return info == null ? 0 : info.value();
    }

    static void set(ServerPlayer p, String objective, int value) {
        Scoreboard sb = server(p).getScoreboard();
        Objective o = sb.getObjective(objective);
        if (o == null) return;
        sb.getOrCreatePlayerScore(p, o).set(value);
    }
}
