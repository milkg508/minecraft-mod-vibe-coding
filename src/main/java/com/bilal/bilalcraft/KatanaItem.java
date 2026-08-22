package com.bilal.bilalcraft;

import net.minecraft.entity.LivingEntity;
import net.minecraft.entity.damage.DamageSource;
import net.minecraft.entity.player.PlayerEntity;
import net.minecraft.item.Item;
import net.minecraft.item.ItemStack;
import net.minecraft.item.SwordItem;
import net.minecraft.item.ToolMaterial;
import net.minecraft.util.math.Box;

public class KatanaItem extends SwordItem {
    public static final float SPLASH_DAMAGE = 10.0F;
    public static final double SPLASH_RADIUS = 2.5D;

    public KatanaItem(ToolMaterial material, Item.Settings settings) {
        super(material, settings);
    }

    @Override
    public boolean postHit(ItemStack stack, LivingEntity target, LivingEntity attacker) {
        if (!attacker.getWorld().isClient) {
            Box area = target.getBoundingBox().expand(SPLASH_RADIUS);

            DamageSource splashSource = attacker instanceof PlayerEntity player
                    ? attacker.getDamageSources().playerAttack(player)
                    : attacker.getDamageSources().mobAttack(attacker);

            for (LivingEntity nearby : attacker.getWorld().getEntitiesByClass(
                    LivingEntity.class,
                    area,
                    entity -> entity.isAlive() && entity != attacker && entity != target
            )) {
                nearby.damage(splashSource, SPLASH_DAMAGE);
            }
        }

        return super.postHit(stack, target, attacker);
    }
}
