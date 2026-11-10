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
import crafttweaker.data.IData;

// ===================== 全局并行同步函数 =====================
// 二次魔改自Nyonio
// https://www.mcmod.cn/post/6160.html
function SK_SyncParallelUpgrade(ctrl as IMachineController, recipe as ActiveMachineRecipe) as void {
    // 只对指定的目标机器生效
    val machineName = ctrl.formedMachineName;
    if (machineName != "modularmachinery:infinite_recursive_factory") {
        return;
    }
    val data = ctrl.customData;
    val map = data.asMap();
    var upgrades = (isNull(map["parallelUpgrades"]) ? 0 : map["parallelUpgrades"]) as int;
    val baseParallel = 256;                                          // 默认256并行
    val extra = upgrades * 256;                                       // 每放入一个升级物品增加256并行
    var newParallel = baseParallel + extra;
    if (newParallel > 4194304) {                                     // 最大并行数量
        newParallel = 4194304;                                       // 这个并行数覆盖并行控制器
    }
    recipe.maxParallelism = newParallel;
}
 
// ===================== 线程配置 =====================
val MACHINE = "infinite_recursive_factory"; // 机器ID
val threadUpgrade = game.localize("gui.skt.modularmachinery." + MACHINE + ".thread.parallel_upgrade");
val threadDowngrade = game.localize("gui.skt.modularmachinery." + MACHINE + ".thread.parallel_downgrade");
MachineModifier.setMaxThreads(MACHINE, 32);
MachineModifier.addCoreThread(MACHINE, 
    FactoryRecipeThread.createCoreThread(threadUpgrade).addRecipe("parallel_upgrade")
);
MachineModifier.addCoreThread(MACHINE, 
    FactoryRecipeThread.createCoreThread(threadDowngrade).addRecipe("parallel_downgrade")
);

// ===================== 并行升级配方 =====================


RecipeBuilder.newBuilder("parallel_upgrade", MACHINE, 1)
    .setParallelized(false)
    .addItemInput(<avaritiaitem:cosmic_balance>*1)    //这里决定了消耗的物品和数量
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        var current = (isNull(map["parallelUpgrades"]) ? 0 : map["parallelUpgrades"]) as int;
        if (current >= 16383) {//这里决定了最多允许安装多少个  并行升级物品
            event.setFailed(game.localize("gui.skt.modularmachinery." + MACHINE + ".error.max_parallel"));
        }
    })
    .addFactoryStartHandler(function(event as FactoryRecipeStartEvent) {
        val ctrl = event.controller;
        var data = ctrl.customData;
        if (isNull(data)) data = {} as IData;
        val map = data.asMap();
        var current = (isNull(map["parallelUpgrades"]) ? 0 : map["parallelUpgrades"]) as int;
        map["parallelUpgrades"] = current + 1;
        ctrl.customData = data;
    })
    .addRecipeTooltip(
        game.localize("recipetooltip.skt.modularmachinery." + MACHINE + ".parallel_upgrade.1"),
        game.localize("recipetooltip.skt.modularmachinery." + MACHINE + ".parallel_upgrade.2"),
        game.localize("recipetooltip.skt.modularmachinery." + MACHINE + ".parallel_upgrade.3")
    )
    .setThreadName(threadUpgrade)
    .build();
// ===================== 并行升级配方 =====================

// ===================== 并行降级配方 =====================
RecipeBuilder.newBuilder("parallel_downgrade", MACHINE, 1)
    .setParallelized(false)
    .addItemInput(<minecraft:paper> * 1)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
        val ctrl = event.controller;
        var data = ctrl.customData;
        if (isNull(data)) data = {} as IData;
        val map = data.asMap();
        var current = (isNull(map["parallelUpgrades"]) ? 0 : map["parallelUpgrades"]) as int;
        if (current < 1) {
            event.setFailed(game.localize("gui.skt.modularmachinery." + MACHINE + ".error.no_parallel_upgrade"));
        }
    })
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        var current = (isNull(map["parallelUpgrades"]) ? 0 : map["parallelUpgrades"]) as int;
        map["parallelUpgrades"] = current - 1;
        ctrl.customData = data;
    })
    .addItemOutput(<avaritiaitem:cosmic_balance>*1)
    .addRecipeTooltip(
        game.localize("recipetooltip.skt.modularmachinery." + MACHINE + ".parallel_downgrade.1"),
        game.localize("recipetooltip.skt.modularmachinery." + MACHINE + ".parallel_downgrade.2"),
        game.localize("recipetooltip.skt.modularmachinery." + MACHINE + ".parallel_downgrade.3"),
        game.localize("recipetooltip.skt.modularmachinery." + MACHINE + ".parallel_downgrade.4")
    )
    .setThreadName(threadDowngrade)
    .build();
// ===================== 并行降级配方 =====================

// ========================== 继承 ==========================
val Machine_to_be_adpted = [
    "mythic_processor_furnace",
    "mythic_processor_alloy_furnace",
    "mythic_processor_isotope_separator",
    "mythic_processor_rolling_machine",
    "mythic_processor_chemical_reactor",
    "mythic_processor_infuser",
    "mythic_processor_arkencrusher",
    "mythic_processor_compactor",
    "mythic_processor_melter",
    "mythic_processor_rock_crusher",
    "mythic_processor_centrifuge",
    "mythic_processor_blaster",
    "mythic_processor_crystallizer",
    "mythic_processor_fluid_enricher",
    "mythic_processor_grinder",
    "mythic_processor_pulverizer",
    "aluminum_lathe",
    "mythic_processor_drying_rack",
    "mythic_processor_resonator",
    "mythic_processor_electrolyzer",
    "mythic_processor_assembling_machine",
    "mythic_processor_gearworking_die"
];
for i in 0 to Machine_to_be_adpted.length{
    RecipeAdapterBuilder.create("modularmachinery:infinite_recursive_factory", "modularmachinery:"+Machine_to_be_adpted[i])
        .addModifier(RecipeModifierBuilder.create("modularmachinery:duration", "input", 0.5, 1, false).build())
        .addModifier(RecipeModifierBuilder.create("modularmachinery:energy", "input", 8, 1, false).build())
        .addItemInput(getcontroller_as_cata(Machine_to_be_adpted[i])).setChance(0.0).setParallelizeUnaffected(true)
        .addCatalystInput(<contenttweaker:eye_of_harmony_power_unit>*1,
            [game.localize("gui.skt.modularmachinery.infinite_recursive_factory.catalyst.eye_of_harmony")],
            [
                RecipeModifierBuilder.create("modularmachinery:energy", "input", 0.1F, 1, false).build()
            ]
        ).setParallelizeUnaffected(true).setChance(0)
        // ===============================
        // 先addModifier ，再addItemIput
        // 不然强制转为父类，用不了子类方法
        // ===============================
        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            SK_SyncParallelUpgrade(event.controller, event.activeRecipe);
        })
        .setMaxThreads(1)
        .build();
}

// 继承原版熔炉
RecipeAdapterBuilder.create("modularmachinery:infinite_recursive_factory", "minecraft:furnace")
    .addModifier(RecipeModifierBuilder.create("modularmachinery:item", "output", 2.0, 1, false).build())
    .addModifier(RecipeModifierBuilder.create("modularmachinery:item", "input", 2.0, 1, false).build())
    .addModifier(RecipeModifierBuilder.create("modularmachinery:energy", "input", 4096, 1, false).build())
    .addModifier(RecipeModifierBuilder.create("modularmachinery:duration", "input", 0.02, 1, false).build())
    .addItemInput(<minecraft:furnace>).setChance(0.0).setParallelizeUnaffected(true)
        .addCatalystInput(<contenttweaker:flame_of_actualization>,
            [game.localize("gui.skt.modularmachinery.infinite_recursive_factory.catalyst.flame_of_actualization")],
            [
                RecipeModifierBuilder.create("modularmachinery:energy", "input", 10.0F, 1, false).build(),
                RecipeModifierBuilder.create("modularmachinery:duration", "input", 0.2F, 1, false).build()
            ]
        ).setParallelizeUnaffected(true).setChance(0)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
        SK_SyncParallelUpgrade(event.controller, event.activeRecipe);
    })
    .setMaxThreads(1)
    .build();
// ========================== 继承 ==========================
// ===================== GUI显示并行升级 =====================
MMEvents.onControllerGUIRender(MACHINE, function(event as ControllerGUIRenderEvent) {
    val ctrl = event.controller;
    val data = ctrl.customData;
    var upgrades = Get_CustomData_int(data, "parallelUpgrades", 0);
    var maxParallel = 256 + upgrades * 256;
    if (maxParallel > 4194304) {
        maxParallel = 4194304;
    }
    var info as string[] = [];
    val baseKey = "gui.skt.modularmachinery.infinite_recursive_factory.";
    info += game.localize(baseKey + "1");
    info += game.localize(baseKey + "2").replace("%upgrades%", "" + upgrades);
    info += game.localize(baseKey + "3").replace("%max%", "" + maxParallel);
    event.extraInfo = info;
});
// ===================== GUI显示并行升级 =====================