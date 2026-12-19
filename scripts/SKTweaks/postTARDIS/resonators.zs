#loader crafttweaker reloadable
import mods.modularmachinery.RecipeBuilder;
import mods.modularmachinery.MachineModifier;
import mods.modularmachinery.RecipeCheckEvent;
import mods.modularmachinery.FactoryRecipeStartEvent;
import mods.modularmachinery.FactoryRecipeFinishEvent;
import mods.modularmachinery.FactoryRecipeThread;
import mods.modularmachinery.IMachineController;
import mods.modularmachinery.ActiveMachineRecipe;
import mods.modularmachinery.MMEvents;
import mods.modularmachinery.ControllerGUIRenderEvent;

import mods.modularmachinery.RecipeAdapterBuilder;
import mods.modularmachinery.RecipeModifierBuilder;
import crafttweaker.item.IItemStack;
import crafttweaker.world.IWorld;
import crafttweaker.world.IBlockPos;
import crafttweaker.block.IBlock;
import native.net.minecraft.nbt.NBTTagCompound;
import native.net.minecraft.nbt.NBTTagList;
import crafttweaker.data.IData;
import mods.ctutils.utils.Math;
import mods.modularmachinery.MachineStructureFormedEvent;
import mods.modularmachinery.MachineStructureUpdateEvent;
import native.net.minecraft.util.math.BlockPos;
import mods.contenttweaker.Commands;
import native.net.minecraft.util.EnumParticleTypes;
import crafttweaker.liquid.ILiquidStack;
val MACHINE_H = "harmony_resonator";
val MACHINE_T = "taint_resonator";
val threadHarmonyMain = game.localize("gui.skt.modularmachinery." + MACHINE_H + ".thread.main");
val threadHarmonyConv = game.localize("gui.skt.modularmachinery." + MACHINE_H + ".thread.converter");
val threadTaintMain = game.localize("gui.skt.modularmachinery." + MACHINE_T + ".thread.main");
val threadTaintConv = game.localize("gui.skt.modularmachinery." + MACHINE_T + ".thread.converter");
MachineModifier.setMaxThreads(MACHINE_H, 0);
MachineModifier.addCoreThread(MACHINE_H, FactoryRecipeThread.createCoreThread(threadHarmonyMain));
MachineModifier.addCoreThread(MACHINE_H, FactoryRecipeThread.createCoreThread(threadHarmonyConv));
MachineModifier.setMaxThreads(MACHINE_T, 0);
MachineModifier.addCoreThread(MACHINE_T, FactoryRecipeThread.createCoreThread(threadTaintMain));
MachineModifier.addCoreThread(MACHINE_T, FactoryRecipeThread.createCoreThread(threadTaintConv));
// ================================================= 辅助函数 =================================================
// 目前只适用于合成拓展的基座

function Pedestal_Item_Check(world as IWorld, pos as IBlockPos, checkitem as IItemStack) as bool {
    val nbt = world.getBlock(pos).data;
    if (isNull(nbt)) return false;
    print("NBT checked");
    val itemsData = nbt.memberGet("Items");
    if (isNull(itemsData)) return false;
    print("itemsData checked");
    val items = itemsData.asList();
    if (items.length == 0) return false;
    print("items checked");
    for item in items {
        val id = item.memberGet("id");
        if (!isNull(id) && id.asString() == checkitem.definition.id) {
            return true;
        }
    }
    return false;
}
function Pedestal_Item_Replace(world as IWorld, pos as IBlockPos, newItem as IItemStack) as void {
    val tile = world.native.getTileEntity(pos);
    if (isNull(tile)) return;
    val nbt = NBTTagCompound();
    tile.writeToNBT(nbt);
    if (isNull(nbt)) return;
    val itemsTag = nbt.getTagList("Items", 10);
    if (isNull(itemsTag) || itemsTag.tagCount() == 0) return;
    val firstItem = itemsTag.getCompoundTagAt(0);
    val slot = firstItem.getByte("Slot");
    val newItemTag = NBTTagCompound();
    newItemTag.setByte("Slot", slot);
    newItemTag.setString("id", newItem.definition.id);
    newItemTag.setByte("Count", newItem.amount as byte);
    newItemTag.setShort("Damage", newItem.damage as short);
    itemsTag.set(0, newItemTag);
    tile.readFromNBT(nbt);
    tile.markDirty();
}

function Resonator_Recipe_builder(
    RecipeName as string,
    MachineName as string,
    dimension as int,
    FluidInput as ILiquidStack,
    ItemOutput as IItemStack,
    time as long,
    Resonation as int,
    BaseItem as IItemStack
) as void {
    val BaseItem_Localization = isNull(BaseItem.displayName) ? BaseItem.definition.id : BaseItem.displayName as string;
    val resonator = RecipeBuilder.newBuilder(RecipeName, MachineName, time);
    
    var ThreadName = "";
    if (dimension == 192) {
        ThreadName = game.localize("gui.skt.modularmachinery.taint_resonator.thread.converter");
    } else if (dimension == 191) {
        ThreadName = game.localize("gui.skt.modularmachinery.harmony_resonator.thread.converter");
    } 
    
    resonator
        .addDimensionInput(dimension)
        .addFluidInput(FluidInput)
        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val world = ctrl.world;
            val H_resonator = Get_CustomData_int(ctrl.customData, "resonator_level", 0);
            if (H_resonator < Resonation) {
                event.setFailed(game.localize("gui.skt.modularmachinery." + MachineName + ".error.not_enough_resonance"));
            }
            val check_pos = getOffsetPos(ctrl, 0, 1, -6);
            if (!Pedestal_Item_Check(world, check_pos, BaseItem)) {
                event.setFailed(game.localize("gui.skt.modularmachinery." + MachineName + ".error.missing_base"));
            }
        })
        .addItemOutput(ItemOutput)
        .addItemModifier(function(ctrl, item) as IItemStack {
            return null;
        })
        .setPreViewNBT({display: {Lore: [
            game.localize("recipetooltip.skt.modularmachinery." + MachineName + "." + RecipeName + ".preview").replace("%base_item%", BaseItem_Localization)
        ]}} as IData)
        .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
            val ctrl = event.controller;
            val world = ctrl.world;
            val basePos = getOffsetPos(ctrl, 0, 1, -6);
            val player = ctrl.ownerPlayer;
            if (!isNull(player)) {
                Commands.call(
                    "particle mobSpell " + basePos.x + " " + (basePos.y + 0.5) + " " + basePos.z + " 0 0 0 2 100",
                    player,
                    world,
                    false,
                    false
                );
            }
            Pedestal_Item_Replace(world, basePos, ItemOutput);
            var data = ctrl.customData;
            if (isNull(data)) data = {} as IData;
            val current = Get_CustomData_int(data, "resonator_level", 0);
            val newLevel = current - Resonation;
            val newData = data + { "resonator_level": newLevel } as IData;
            ctrl.customData = newData;
        })
        .setMaxThreads(1)
        .addRecipeTooltip(
            game.localize("recipetooltip.skt.modularmachinery." + MachineName + "." + RecipeName + ".1"),
            game.localize("recipetooltip.skt.modularmachinery." + MachineName + "." + RecipeName + ".2").replace("%resonation%", "" + Resonation)
        )
        .setThreadName(ThreadName)
        .build();
}
// ================================================= 辅助函数 =================================================



// =========================================================== 和谐共鸣器 ===========================================================

Resonator_Recipe_builder(
    "harmony_crystal_make",        // RecipeName
    "harmony_resonator",           // MachineName
    191,                             // dimension
    <liquid:harmonic_divine_lattice>*1000, // FluidInput
    <contenttweaker:harmonic_crystal>*1,   // ItemOutput
    30,                            // time
    100,                           // Resonation
    <contenttweaker:defined_ingot>// BaseItem
);
Resonator_Recipe_builder(
    "harmonic_ingot_make",        // RecipeName
    "harmony_resonator",           // MachineName
    191,                             // dimension
    <liquid:mythical_mix>*200, // FluidInput
    <contenttweaker:harmonic_ingot>*1,   // ItemOutput
    30,                            // time
    400,                           // Resonation
    <contenttweaker:harmonic_star> // BaseItem
);

// 共鸣器配方
val resonator_harmony = RecipeBuilder.newBuilder("harmony_resonance", MACHINE_H, 400);
resonator_harmony
    .addDimensionInput(191)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
        val ctrl = event.controller;
        val H_resonator = Get_CustomData_int(ctrl.customData,"resonator_level",0);
        if (H_resonator >= 1000) {
            event.setFailed(game.localize("gui.skt.modularmachinery." + MACHINE_H + ".error.max_resonance"));
        }
    })
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        var data = ctrl.customData;
        if (isNull(data)) data = {} as IData;
        val current = Get_CustomData_int(data, "resonator_level", 0);
        var result = Math.floor(Math.random() * (30 - 10 + 1)) + 10;
        if(Get_CustomData_string(data, "catalyst", "balance") == "one_power") {
            result = result * 5;
        }
        var new_result = current + result;
        if (new_result > 1000)  new_result = 1000;
        val newData = data + { "resonator_level": new_result } as IData;
        ctrl.customData = newData;
    })
    .setThreadName(threadHarmonyMain)
    .addRecipeTooltip(
        game.localize("recipetooltip.skt.modularmachinery." + MACHINE_H + ".harmony_resonance.1"),
        game.localize("recipetooltip.skt.modularmachinery." + MACHINE_H + ".harmony_resonance.2")
    )
    .build();

// =========================================================== 和谐共鸣器 ===========================================================








// =========================================================== 腐化共鸣器 ===========================================================

// 转化器配方

Resonator_Recipe_builder(
    "taint_crystal_make",        // RecipeName
    "taint_resonator",           // MachineName
    192,                             // dimension
    <liquid:fractallite_taint>*200, // FluidInput
    <contenttweaker:taint_crystal>*1,   // ItemOutput
    30,                            // time
    100,                           // Resonation
    <contenttweaker:defined_ingot> // BaseItem
);
Resonator_Recipe_builder(
    "taint_ingot_make",        // RecipeName
    "taint_resonator",           // MachineName
    192,                             // dimension
    <liquid:mythical_mix>*200, // FluidInput
    <contenttweaker:taint_ingot>*1,   // ItemOutput
    30,                            // time
    400,                           // Resonation
    <contenttweaker:taint_star> // BaseItem
);

// 共鸣器配方

val resonator_taint = RecipeBuilder.newBuilder("taint_resonance", MACHINE_T, 400);
resonator_taint
    .addDimensionInput(192)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
        val ctrl = event.controller;
        val H_resonator = Get_CustomData_int(ctrl.customData,"resonator_level",0);
        if (H_resonator >= 1000) {
            event.setFailed(game.localize("gui.skt.modularmachinery." + MACHINE_T + ".error.max_resonance"));
        }
    })
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        var data = ctrl.customData;
        if (isNull(data)) data = {} as IData;
        val current = Get_CustomData_int(data, "resonator_level", 0);
        var result = Math.floor(Math.random() * (30 - 10 + 1)) + 10;
        if(Get_CustomData_string(data, "catalyst", "balance") == "binding") {
            result = result * 5;
        }
        var new_result = current + result;
        if (new_result > 1000)  new_result = 1000;
        val newData = data + { "resonator_level": new_result } as IData;
        ctrl.customData = newData;
    })
    .setThreadName(threadTaintMain)
    .addRecipeTooltip(
        game.localize("recipetooltip.skt.modularmachinery." + MACHINE_T + ".taint_resonance.1"),
        game.localize("recipetooltip.skt.modularmachinery." + MACHINE_T + ".taint_resonance.2")
    )
    .build();

// =========================================================== 腐化共鸣器 ===========================================================
// ===================== GUI 显示 =====================
MMEvents.onControllerGUIRender(MACHINE_H, function(event as ControllerGUIRenderEvent) {
    val ctrl = event.controller;
    if (isNull(ctrl)) return;
    val data = ctrl.customData;
    var resonator_level = Get_CustomData_int(data, "resonator_level", 0);
    var catalystId = Get_CustomData_string(data, "catalyst", "balance");
    var catalystName = game.localize("gui.skt.modularmachinery.resonator.catalyst." + catalystId);
    
    var info as string[] = [];
    val baseKey = "gui.skt.modularmachinery.harmony_resonator.";
    info += game.localize(baseKey + "1");
    info += game.localize(baseKey + "2").replace("%level%", "" + resonator_level);
    info += game.localize(baseKey + "3").replace("%catalyst%", catalystName);
    
    event.extraInfo = info;
});

MMEvents.onControllerGUIRender(MACHINE_T, function(event as ControllerGUIRenderEvent) {
    val ctrl = event.controller;
    if (isNull(ctrl)) return;
    val data = ctrl.customData;
    var resonator_level = Get_CustomData_int(data, "resonator_level", 0);
    var catalystId = Get_CustomData_string(data, "catalyst", "balance");
    var catalystName = game.localize("gui.skt.modularmachinery.resonator.catalyst." + catalystId);
    
    var info as string[] = [];
    val baseKey = "gui.skt.modularmachinery.taint_resonator.";
    info += game.localize(baseKey + "1");
    info += game.localize(baseKey + "2").replace("%level%", "" + resonator_level);
    info += game.localize(baseKey + "3").replace("%catalyst%", catalystName);
    
    event.extraInfo = info;
});
// ===================== GUI 显示 =====================
// ===================== 结构形成/更新事件 =====================
MMEvents.onStructureUpdate(MACHINE_H, function(event as MachineStructureUpdateEvent) {
    val ctrl = event.controller;
    var data = ctrl.customData;
    if (isNull(data)) data = {} as IData;
    val world = ctrl.world;
    val targetPos = getOffsetPos(ctrl, 0, -1, -6);
    val blockState = world.getBlockState(targetPos);
    val blockId = blockState.block.definition.id;
    
    if (blockId == "contenttweaker:catalyst_of_balance") {
        data = data + { "catalyst": "balance" as string } as IData;
        ctrl.customData = data;
    } else if (blockId == "contenttweaker:one_power_resonate_core") {
        data = data + { "catalyst": "one_power" as string } as IData;
        ctrl.customData = data;
    }
});

MMEvents.onStructureUpdate(MACHINE_T, function(event as MachineStructureUpdateEvent) {
    val ctrl = event.controller;
    var data = ctrl.customData;
    if (isNull(data)) data = {} as IData;
    val world = ctrl.world;
    val targetPos = getOffsetPos(ctrl, 0, -1, -6);
    val blockState = world.getBlockState(targetPos);
    val blockId = blockState.block.definition.id;
    
    if (blockId == "contenttweaker:catalyst_of_balance") {
        data = data + { "catalyst": "balance" as string } as IData;
        ctrl.customData = data;
    } else if (blockId == "contenttweaker:binding_resonate_core") {
        data = data + { "catalyst": "binding" as string } as IData;
        ctrl.customData = data;
    }
});
// ===================== 结构形成/更新事件 =====================