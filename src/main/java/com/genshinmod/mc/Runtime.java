package com.genshinmod.mc;

import com.genshinmod.Config;
import com.genshinmod.core.BuffBook;
import com.genshinmod.core.DamageLog;
import com.genshinmod.core.EnergyConfig;
import com.genshinmod.core.EnergyState;
import java.util.ArrayDeque;
import java.util.Deque;
import java.util.HashMap;
import java.util.Map;
import java.util.Random;
import java.util.UUID;
import net.minecraft.commands.CommandSourceStack;
import net.minecraft.server.MinecraftServer;

/** Per-player runtime state, the server tick counter, and a tiny delayed-command queue. */
final class Runtime {
    private Runtime() {}

    static final class PlayerData {
        final BuffBook buffs = new BuffBook();
        final DamageLog log = new DamageLog();
        final EnergyState energy = new EnergyState();
    }

    private record Delayed(long when, String command) {}

    static final Map<UUID, PlayerData> DATA = new HashMap<>();
    static final Random RNG = new Random();
    static long ticks = 0;
    static long textSeq = 0;
    private static final Deque<Delayed> DELAYED = new ArrayDeque<>();

    static PlayerData of(UUID id) { return DATA.computeIfAbsent(id, k -> new PlayerData()); }

    static EnergyConfig energyConfig() {
        return new EnergyConfig(300, Config.ENERGY_PASSIVE.getAsDouble(), Config.ENERGY_NORMAL.getAsDouble(),
                Config.ENERGY_CHARGED.getAsDouble(), Config.ENERGY_ELEMENTAL.getAsDouble(), Config.ENERGY_OFF_FIELD.getAsDouble());
    }

    /** Runs a command as the server (no chat output). Commands are the most version-stable way to spawn entities. */
    static void run(MinecraftServer server, String command) {
        CommandSourceStack source = server.createCommandSourceStack().withSuppressedOutput();
        server.getCommands().performPrefixedCommand(source, command);
    }

    static void schedule(long delayTicks, String command) { DELAYED.addLast(new Delayed(ticks + delayTicks, command)); }

    static void runDue(MinecraftServer server) {
        while (!DELAYED.isEmpty() && DELAYED.peekFirst().when <= ticks) run(server, DELAYED.pollFirst().command);
    }
}
