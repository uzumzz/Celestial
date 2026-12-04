package com.genshinmod.core;

import java.util.List;

public record DamageResult(double finalDamage, boolean crit, Element element, HitKind kind, double critMultiplier, List<String> notes) {}
