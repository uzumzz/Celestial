package com.genshinmod;

import com.mojang.logging.LogUtils;
import net.neoforged.bus.api.IEventBus;
import net.neoforged.fml.ModContainer;
import net.neoforged.fml.common.Mod;
import net.neoforged.fml.config.ModConfig;
import org.slf4j.Logger;

/**
 * Genshin addon for Palladium.
 * The data-driven part (powers, screens, inventories, wishes) ships inside this jar as ordinary resources
 * (src/main/resources/{addon,assets,data}/genshin). This class adds the parts a datapack cannot do:
 * CRIT, damage bonuses, weapon/artifact/talent passives, per-character energy and the damage display.
 */
@Mod(GenshinMod.MODID)
public class GenshinMod {
    public static final String MODID = "genshin";
    public static final Logger LOGGER = LogUtils.getLogger();

    public GenshinMod(IEventBus modEventBus, ModContainer modContainer) {
        modContainer.registerConfig(ModConfig.Type.COMMON, Config.SPEC);
        LOGGER.info("Genshin addon loaded (combat layer: crit, passives, energy, damage display)");
    }
}
