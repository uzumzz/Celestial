package com.genshinmod.core;

import java.util.ArrayDeque;
import java.util.Deque;

/** Recent hits of one player: last hit, DPS over a window, crit statistics. */
public final class DamageLog {
    public record Entry(long tick, double damage, boolean crit, Element element, HitKind kind) {}

    private static final int MAX = 256;
    private final Deque<Entry> entries = new ArrayDeque<>();
    private double total;
    private int hits;
    private int crits;

    public void add(Entry e) {
        entries.addLast(e);
        if (entries.size() > MAX) entries.removeFirst();
        total += e.damage();
        hits++;
        if (e.crit()) crits++;
    }

    public Entry last() { return entries.peekLast(); }

    public double dps(long now, long windowTicks) {
        double sum = 0;
        for (Entry e : entries) if (now - e.tick() <= windowTicks) sum += e.damage();
        return sum / (windowTicks / 20.0);
    }

    public double total() { return total; }
    public int hits() { return hits; }
    public int crits() { return crits; }
    public double critShare() { return hits == 0 ? 0 : (double) crits / hits; }

    public void reset() { entries.clear(); total = 0; hits = 0; crits = 0; }
}
