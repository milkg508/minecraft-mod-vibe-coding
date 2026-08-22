package com.bilal.bilalcraft;

import net.fabricmc.api.ModInitializer;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

public class BilalCraft implements ModInitializer {
    public static final String MOD_ID = "bilalcraft";
    public static final Logger LOGGER = LoggerFactory.getLogger(MOD_ID);

    @Override
    public void onInitialize() {
        ModItems.initialize();
        LOGGER.info("Bilal Katana loaded.");
    }
}
