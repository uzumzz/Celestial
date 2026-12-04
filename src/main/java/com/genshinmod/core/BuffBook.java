package com.genshinmod.core;

import java.util.HashMap;
import java.util.Map;

/** Timed buffs of one player (a buff is just a value that expires at a game tick). */
public final class BuffBook {
    private record Buff(long expiresAt, double value) {}

    private final Map<String, Buff> buffs = new HashMap<>();

    public void put(String key, long expiresAt, double value) { buffs.put(key, new Buff(expiresAt, value)); }

    public boolean active(String key, long now) {
        Buff b = buffs.get(key);
        return b != null && b.expiresAt > now;
    }

    public double value(String key, long now) { return active(key, now) ? buffs.get(key).value : 0.0; }

    public void purge(long now) { buffs.values().removeIf(b -> b.expiresAt <= now); }

    public int size() { return buffs.size(); }
}
