package com.genshinmod.core;

/**
 * One hit as seen by the combat rules.
 *
 * @param vanillaDamage damage Minecraft was about to deal (before armor)
 * @param weakPoint     arrow hit the upper part of the target
 * @param flightTicks   how long the arrow was in the air (0 for melee / skills)
 * @param gameTick      server tick counter, used for buff timers
 */
public record HitContext(HitKind kind, double vanillaDamage, boolean weakPoint, int flightTicks, long gameTick) {}
