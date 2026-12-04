package com.genshinmod.core;

/**
 * Energy of every character of one player. The ACTIVE character's energy lives in the pack's `genshin_energy` score
 * (that is what the bar and the bursts read); the others are stored in `genshin_en_<name>`. This class tracks real
 * numbers (fractions) and reconciles with those scores every tick:
 *  - switching characters swaps the stored values in and out of the bar,
 *  - a burst (the pack sets the bar to 0) or any command that changes the bar is adopted, not overwritten,
 *  - hits add energy scaled by that character's Energy Recharge; off-field team members get a share.
 */
public final class EnergyState {
    public record Output(int active, int activeValue, int[] stored) {}

    private final double[] energy = new double[Characters.count() + 1];   // index 1..n
    private int active = 0;
    private int lastWritten = Integer.MIN_VALUE;
    private boolean initialised = false;

    public double energyOf(int id) { return energy[id]; }

    public void onHit(HitKind kind, int activeChar, boolean[] inTeam, double[] er, EnergyConfig cfg) {
        if (activeChar < 1) return;
        double base = cfg.gainFor(kind);
        for (int k = 1; k <= Characters.count(); k++) {
            double gain;
            if (k == activeChar) gain = base * er[k];
            else if (inTeam[k]) gain = base * cfg.offFieldShare() * er[k];
            else continue;
            energy[k] = Math.min(cfg.max(), energy[k] + gain);
        }
    }

    public Output tick(int activeChar, int activeScore, int[] storedScores, double dtSeconds, EnergyConfig cfg) {
        int n = Characters.count();
        if (!initialised) {
            for (int k = 1; k <= n; k++) energy[k] = (k == activeChar) ? activeScore : storedScores[k];
            active = activeChar;
            initialised = true;
        } else {
            if (active > 0 && activeScore != lastWritten) energy[active] = activeScore;   // burst reset / command
            if (activeChar != active) active = activeChar;                                // character switch
        }
        for (int k = 1; k <= n; k++) {
            energy[k] = Math.max(0.0, Math.min(cfg.max(), energy[k] + cfg.passivePerSecond() * dtSeconds));
        }
        int activeValue = active > 0 ? (int) Math.floor(energy[active]) : activeScore;
        int[] stored = new int[n + 1];
        for (int k = 1; k <= n; k++) stored[k] = (int) Math.floor(energy[k]);
        lastWritten = activeValue;
        return new Output(active, activeValue, stored);
    }
}
