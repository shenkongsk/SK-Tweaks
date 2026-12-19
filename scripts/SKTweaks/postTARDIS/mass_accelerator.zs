#loader crafttweaker reloadable
import crafttweaker.data.IData;
import crafttweaker.item.IItemStack;
import crafttweaker.item.IIngredient;
import mods.modularmachinery.RecipeBuilder;
import mods.modularmachinery.RecipeCheckEvent;
import mods.modularmachinery.FactoryRecipeStartEvent;
import mods.modularmachinery.FactoryRecipeFinishEvent;
import mods.modularmachinery.RecipeModifierBuilder;
import mods.modularmachinery.MMEvents;
import mods.modularmachinery.MachineTickEvent;
import mods.modularmachinery.ControllerGUIRenderEvent;
import mods.modularmachinery.IMachineController;
import mods.modularmachinery.MachineModifier;
import mods.modularmachinery.SmartInterfaceType;
import mods.modularmachinery.FactoryRecipeThread;
import mods.modularmachinery.FactoryRecipeTickEvent;
import mods.modularmachinery.SmartInterfaceData;
import mods.modularmachinery.GeoMachineModel;
import mods.modularmachinery.ControllerModelAnimationEvent;
import crafttweaker.world.IBlockPos;
import mods.ctutils.utils.Math;
import native.java.math.BigInteger;
import mods.modularmachinery.MachineUpgradeHelper;
import mods.modularmachinery.MachineUpgradeBuilder;
import mods.modularmachinery.ActiveMachineRecipe;

val MACHINE = "mass_accelerator";
MachineModifier.setMaxThreads(MACHINE, 0);
val threadStoneInput = game.localize("gui.skt.modularmachinery.mass_accelerator.stone_input");
val threadEzzoGenerator = game.localize("gui.skt.modularmachinery.mass_accelerator.ezzo_generator");

MachineModifier.addCoreThread(MACHINE, FactoryRecipeThread.createCoreThread(threadStoneInput));
MachineModifier.addCoreThread(MACHINE, FactoryRecipeThread.createCoreThread(threadEzzoGenerator));


//提高概率
val RecipeStoneBulider = RecipeBuilder.newBuilder("stone_input",MACHINE,120);
RecipeStoneBulider
    .addItemInput(<contenttweaker:stone_of_boundless_curiosity> * 1).setTag("stone_input")
    .setThreadName(threadStoneInput)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
        val ctrl = event.controller;
        val chance = Get_CustomData_int(ctrl.customData, "Chance", 0);

        if (chance >= 100) {
            event.setFailed(game.localize("gui.skt.modularmachinery.mass_accelerator.chance_full"));
        }
    })
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        var data = ctrl.customData;
        if (isNull(data)) data = {} as IData;

        val current = Get_CustomData_int(data, "Chance", 0);
        val newChance = current + 1 > 100 ? 100 : current + 1;

        ctrl.customData = data + { "Chance": newChance } as IData;
    })
    .addRecipeTooltip(
        game.localize("recipetooltip.skt.modularmachinery.mass_accelerator.recipe_stone.tooltip")
    )
    .addItemOutput(<contenttweaker:stone_of_the_divine_love> * 1).setTag("stone_output")
    .build();


val DE_COST = BigInteger("20000000000000000");
// 零素尘输出
RecipeBuilder.newBuilder("zero_bloom_make", MACHINE, 1200)
    .setMaxThreads(1)
    .setThreadName(threadEzzoGenerator)
    .addItemInput(<contenttweaker:black_hole_alloy_ingot> * 1)
    .addFluidInput(<liquid:black_hole_juice> * 50)
    .addFluidInput(<liquid:strange_quark_gluon_plasma> * 50)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
        if (!DE_Energy_PreCheck(event, DE_COST)) return;
        val active = event.activeRecipe;
        if (!isNull(active)) {
            active.maxParallelism = 1;
        }
    })
    .addItemOutput(<contenttweaker:zero_bloom_dust> * 1)
    .addItemModifier(function(ctrl, item) as IItemStack {
        val data = ctrl.customData;
        val chance = Get_CustomData_int(data, "Chance", 0);   // 0~100
        val roll = Math.floor(Math.random() * 100) as int;     // 0~99
        if (roll < chance) {
            ctrl.customData = data + { "lastOutputSuccess": 1 } as IData;
            return item;
        } else {
            ctrl.customData = data + { "lastOutputSuccess": 0 } as IData;
            return null;
        }
    })
    .setPreViewNBT({display:{Lore:[game.localize("gui.skt.modularmachinery.mass_accelerator.preview.zero_bloom")]}} as IData)
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        var data = ctrl.customData;
        if (isNull(data)) data = {} as IData;
        val success = Get_CustomData_int(data, "lastOutputSuccess", 0);
        var chance = Get_CustomData_int(data, "Chance", 0);
        if (success == 1) {
            chance = chance - 10;
            if (chance < 0) chance = 0;
        } else {
            chance = chance + 3;
            if (chance > 100) chance = 100;
        }
        data = data - "lastOutputSuccess" + { "Chance": chance } as IData;
        ctrl.customData = data;
        DE_Energy_IO(ctrl, DE_COST.negate());
    })
    .addRecipeTooltip(
        game.localize("recipetooltip.skt.decore.need_connection"),
        game.localize("recipetooltip.skt.decore.energy_input")
            .replace("%energy%", formatBigNumber_not_recursive(DE_COST))
    )
    .build();



MMEvents.onControllerGUIRender(MACHINE, function(event as ControllerGUIRenderEvent) {
    val ctrl = event.controller;
    if (isNull(ctrl)) return;
    val data = ctrl.customData;
    var chance = Get_CustomData_int(data, "Chance", 0);

    var info as string[] = [];
    val baseKey = "gui.skt.modularmachinery.mass_accelerator.gui.";
    info += game.localize(baseKey + "1");
    info += game.localize(baseKey + "2").replace("%chance%", "" + chance);

    event.extraInfo = info;
});