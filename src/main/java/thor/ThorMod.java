package thor;

import java.util.function.Function;
import net.fabricmc.api.ModInitializer;
import net.fabricmc.fabric.api.object.builder.v1.entity.FabricDefaultAttributeRegistry;
import net.minecraft.world.entity.MobCategory;
import net.minecraft.world.entity.monster.zombie.Zombie;
import net.fabricmc.fabric.api.itemgroup.v1.ItemGroupEvents;
import net.minecraft.core.Registry;
import net.minecraft.core.registries.BuiltInRegistries;
import net.minecraft.core.registries.Registries;
import net.minecraft.core.component.DataComponents;
import net.minecraft.resources.Identifier;
import net.minecraft.resources.ResourceKey;
import net.minecraft.world.entity.EntityType;
import net.minecraft.world.item.*;
import net.minecraft.world.item.equipment.ArmorMaterials;
import net.minecraft.world.item.equipment.ArmorType;

public class ThorMod implements ModInitializer {
    private static final ResourceKey<EntityType<?>> THOR_KEY =
        ResourceKey.create(Registries.ENTITY_TYPE, Identifier.fromNamespaceAndPath("thor", "thor"));
    public static final EntityType<ThorEntity> THOR = Registry.register(BuiltInRegistries.ENTITY_TYPE, THOR_KEY,
        EntityType.Builder.<ThorEntity>of(ThorEntity::new, MobCategory.MONSTER)
            .sized(0.6F, 1.95F).clientTrackingRange(10).build(THOR_KEY));

    private static Item register(String name, Function<Item.Properties, Item> factory, Item.Properties props) {
        ResourceKey<Item> key = ResourceKey.create(Registries.ITEM, Identifier.fromNamespaceAndPath("thor", name));
        return Registry.register(BuiltInRegistries.ITEM, key, factory.apply(props.setId(key)));
    }

    private static Item armor(String name, ArmorType type) {
        return register(name, Item::new, new Item.Properties().humanoidArmor(ArmorMaterials.NETHERITE, type).fireResistant().rarity(Rarity.EPIC));
    }

    @Override
    public void onInitialize() {
        FabricDefaultAttributeRegistry.register(THOR, Zombie.createAttributes());

        Item[] items = {
            register("mjolnir", MaceItem::new, new Item.Properties().durability(1500).rarity(Rarity.EPIC)
                .component(DataComponents.TOOL, MaceItem.createToolProperties())
                .attributes(MaceItem.createAttributes()).fireResistant()),
            register("stormbreaker", p -> new AxeItem(ToolMaterial.NETHERITE, 5.0F, -3.0F, p),
                new Item.Properties().rarity(Rarity.EPIC).fireResistant()),
            register("poder", p -> new FoodOnAStickItem<>(EntityType.STRIDER, 0, p),
                new Item.Properties().stacksTo(1).rarity(Rarity.EPIC).fireResistant()),
            armor("casco", ArmorType.HELMET),
            armor("pechera", ArmorType.CHESTPLATE),
            armor("grebas", ArmorType.LEGGINGS),
            armor("botas", ArmorType.BOOTS)
        };
        ItemGroupEvents.modifyEntriesEvent(CreativeModeTabs.COMBAT).register(entries -> {
            for (Item item : items) entries.accept(item);
        });
    }
}
