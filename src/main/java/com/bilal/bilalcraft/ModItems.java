package com.bilal.bilalcraft;

import net.fabricmc.fabric.api.itemgroup.v1.ItemGroupEvents;
import net.minecraft.item.Item;
import net.minecraft.item.ItemGroups;
import net.minecraft.item.SwordItem;
import net.minecraft.item.ToolMaterials;
import net.minecraft.registry.Registries;
import net.minecraft.registry.Registry;
import net.minecraft.util.Identifier;

public final class ModItems {
    private ModItems() {}

    // Iron material contributes +2 attack damage.
    // 7 + 2 item attribute + 1 player's base attack = 10 damage shown/dealt on a full hit.
    public static final Item KATANA = Registry.register(
            Registries.ITEM,
            Identifier.of(BilalCraft.MOD_ID, "katana"),
            new KatanaItem(
                    ToolMaterials.IRON,
                    new Item.Settings()
                            .attributeModifiers(SwordItem.createAttributeModifiers(ToolMaterials.IRON, 7, -2.2F))
            )
    );

    public static void initialize() {
        ItemGroupEvents.modifyEntriesEvent(ItemGroups.COMBAT)
                .register(entries -> entries.add(KATANA));
    }
}
