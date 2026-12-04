package com.genshinmod.mc;

import com.genshinmod.Config;
import com.genshinmod.core.DamageFormat;
import com.genshinmod.core.DamageLog;
import com.genshinmod.core.DamageResult;
import java.util.Locale;
import net.minecraft.server.level.ServerPlayer;
import net.minecraft.world.entity.LivingEntity;

/** Shows how much damage was done and whether it crit: a floating number at the target plus an action-bar line. */
final class DamageText {
    private DamageText() {}

    static void show(ServerPlayer player, LivingEntity target, DamageResult r, DamageLog log) {
        double scale = Config.DISPLAY_SCALE.getAsDouble();
        if (Config.ACTION_BAR.getAsBoolean()) {
            double dps = log.dps(Runtime.ticks, 100);
            // sent as a command: the title/actionbar command is stable across versions, the Player#displayClientMessage method is not
            String line = DamageFormat.actionBar(r, dps, scale);
            Runtime.run(Scores.server(player), "title " + player.getStringUUID() + " actionbar {text:\"" + line + "\",color:\"" + (r.crit() ? "gold" : "white") + "\"}");
        }
        if (!Config.DAMAGE_TEXT.getAsBoolean()) return;
        String tag = "gd" + (Runtime.textSeq++ % 1_000_000L);
        double dx = (Runtime.RNG.nextDouble() - 0.5) * 0.6;
        double dz = (Runtime.RNG.nextDouble() - 0.5) * 0.6;
        double dy = target.getBbHeight() + 0.25;
        String size = r.crit() ? "1.7f" : "1.0f";
        // Run "as the target" so the text lands in the target's own dimension.
        String cmd = String.format(Locale.ROOT,
                "execute as %s at @s run summon minecraft:text_display ~%.2f ~%.2f ~%.2f "
                        + "{text:{text:\"%s\",color:\"%s\",bold:%s},billboard:\"center\",background:0,shadow:1b,see_through:1b,view_range:0.6f,"
                        + "Tags:[\"genshin_dmgtext\",\"%s\"],"
                        + "transformation:{left_translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[%s,%s,%s],right_translation:[0f,0f,0f],right_rotation:[0f,0f,0f,1f]}}",
                target.getStringUUID(), dx, dy, dz, DamageFormat.floating(r, scale), r.element().color, r.crit(), tag, size, size, size);
        Runtime.run(Scores.server(player), cmd);
        Runtime.schedule(24, "kill @e[type=minecraft:text_display,tag=" + tag + "]");
    }
}
