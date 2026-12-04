package com.genshinmod.mc;

import com.genshinmod.GenshinMod;
import com.genshinmod.core.Characters;
import com.genshinmod.core.DamageLog;
import com.genshinmod.core.EnergyState;
import com.mojang.brigadier.exceptions.CommandSyntaxException;
import java.util.Locale;
import net.minecraft.commands.CommandSourceStack;
import net.minecraft.commands.Commands;
import net.minecraft.network.chat.Component;
import net.minecraft.server.MinecraftServer;
import net.minecraft.server.level.ServerPlayer;
import net.neoforged.bus.api.SubscribeEvent;
import net.neoforged.fml.common.EventBusSubscriber;
import net.neoforged.neoforge.event.RegisterCommandsEvent;
import net.neoforged.neoforge.event.entity.player.PlayerEvent;
import net.neoforged.neoforge.event.tick.ServerTickEvent;

/** Per-character energy, the tick counter, and the /genshin commands. */
@EventBusSubscriber(modid = GenshinMod.MODID)
public final class ServerEvents {
    private ServerEvents() {}

    @SubscribeEvent
    public static void onServerTick(ServerTickEvent.Post event) {
        Runtime.ticks++;
        MinecraftServer server = event.getServer();
        Runtime.runDue(server);
        for (ServerPlayer player : server.getPlayerList().getPlayers()) syncEnergy(player);
    }

    /**
     * The active character's energy lives in `genshin_energy` (the bar and the bursts read it); the others in
     * `genshin_en_<name>`. EnergyState decides the new values, we only read and write the scores.
     */
    private static void syncEnergy(ServerPlayer p) {
        int n = Characters.count();
        int cur = PlayerSnapshot.activeCharacter(p);
        int activeScore = Scores.get(p, "genshin_energy");
        int[] stored = new int[n + 1];
        for (int k = 1; k <= n; k++) stored[k] = Scores.get(p, "genshin_en_" + Characters.byId(k).key());
        EnergyState.Output out = Runtime.of(p.getUUID()).energy.tick(cur, activeScore, stored, 1.0 / 20.0, Runtime.energyConfig());
        if (out.active() > 0 && out.activeValue() != activeScore) Scores.set(p, "genshin_energy", out.activeValue());
        for (int k = 1; k <= n; k++) {
            if (k != out.active() && out.stored()[k] != stored[k]) Scores.set(p, "genshin_en_" + Characters.byId(k).key(), out.stored()[k]);
        }
    }

    @SubscribeEvent
    public static void onLogout(PlayerEvent.PlayerLoggedOutEvent event) {
        Runtime.DATA.remove(event.getEntity().getUUID());
    }

    @SubscribeEvent
    public static void onCommands(RegisterCommandsEvent event) {
        event.getDispatcher().register(Commands.literal("genshin")
                .then(Commands.literal("damage")
                        .executes(ctx -> damage(ctx.getSource(), false))
                        .then(Commands.literal("reset").executes(ctx -> damage(ctx.getSource(), true))))
                .then(Commands.literal("energy").executes(ctx -> energy(ctx.getSource()))));
    }

    private static int damage(CommandSourceStack src, boolean reset) throws CommandSyntaxException {
        ServerPlayer p = src.getPlayerOrException();
        DamageLog log = Runtime.of(p.getUUID()).log;
        if (reset) {
            log.reset();
            src.sendSuccess(() -> Component.literal("Damage log reset."), false);
            return 1;
        }
        String msg = String.format(Locale.ROOT, "Total %.1f damage in %d hits | %d crits (%.0f%%) | DPS over 5s: %.1f",
                log.total(), log.hits(), log.crits(), log.critShare() * 100.0, log.dps(Runtime.ticks, 100));
        src.sendSuccess(() -> Component.literal(msg), false);
        return 1;
    }

    private static int energy(CommandSourceStack src) throws CommandSyntaxException {
        ServerPlayer p = src.getPlayerOrException();
        int cur = PlayerSnapshot.activeCharacter(p);
        StringBuilder sb = new StringBuilder("Energy: ");
        for (int k = 1; k <= Characters.count(); k++) {
            Characters.Info c = Characters.byId(k);
            int v = k == cur ? Scores.get(p, "genshin_energy") : Scores.get(p, "genshin_en_" + c.key());
            sb.append(c.name()).append(' ').append(v).append(k == cur ? "* " : "  ");
        }
        String msg = sb.toString();
        src.sendSuccess(() -> Component.literal(msg), false);
        return 1;
    }
}
