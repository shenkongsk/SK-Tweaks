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
import mods.modularmachinery.MachineUpgradeBuilder;
import mods.modularmachinery.RecipeAdapterBuilder;
import mods.modularmachinery.RecipeModifierBuilder;
import crafttweaker.item.IItemStack;
import crafttweaker.data.IData;
import mods.modularmachinery.MachineUpgradeHelper;

val MACHINE = "the_sevens";
val EnergyType_Item = [
    <avaritiaitem:cosmic_balance>,
    <contenttweaker:sashimi_of_the_gate_of_darkness>,
    <contenttweaker:astral_insight_100>,
    <contenttweaker:cleansed_cinnamon_apple>,
    <avaritia:infinity_sword>,
    <contenttweaker:black_hole_juice>,
    <contenttweaker:tardis_polyp>
];
val EnergyType_Str = [
    ["Cosmos","寰宇"],
    ["Dark","黑暗"],
    ["Astral","星辉"],
    ["Pristine","纯净"],
    ["Avaritia","贪婪"],
    ["Blackhole","黑洞"],
    ["Eternal","永恒"]
];
val EnergyType_Int = [
    [1000,20],
    [1000,1],
    [1000,5],
    [1000,2],
    [1000,50],
    [1000,50],
    [1000,500]
];
// MachineModifier.setMaxThreads(MACHINE, 0);
// for i in 0 to EnergyType_Str.length {
//     val thread = FactoryRecipeThread.createCoreThread(EnergyType_Str[i][1]+"能量注入");
//     MachineModifier.addCoreThread(MACHINE, thread);
// }

MachineModifier.setMaxThreads(MACHINE, 0);
for i in 0 to EnergyType_Str.length {
    val threadName = game.localize("gui.skt.modularmachinery.the_sevens.thread." + EnergyType_Str[i][0]);
    val thread = FactoryRecipeThread.createCoreThread(threadName);
    MachineModifier.addCoreThread(MACHINE, thread);
}

val thread = FactoryRecipeThread.createCoreThread("(#$)*@%_??!$@!");
MachineModifier.addCoreThread(MACHINE, thread);
// function thesevens_energy_recipe(
//     EnergyType as string,
//     EnergyItem as IItemStack,
//     EnergyLimit as int,
//     Energy_amount as int,
//     EnergyType_Show as string
// ) as void {
//     val bind_thread = EnergyType_Show+"能量注入";
//     RecipeBuilder.newBuilder(EnergyType+"_energy", "the_sevens", 1)
//         .setParallelized(false)
//         .addItemInput(EnergyItem)
//         .addPreCheckHandler(function(event as RecipeCheckEvent) {
//             val ctrl = event.controller;
//             val data = ctrl.customData;
//             val map = data.asMap();
//             var current = (isNull(map[EnergyType+"_energy"]) ? 0 : map[EnergyType+"_energy"]) as int;
//             if (current >= EnergyLimit) {
//                 event.setFailed("能量已达上限！");
//                 return;
//             }
//             if (current + Energy_amount > EnergyLimit) {
//                 event.setFailed("能量存储空间不足！");
//                 return;
//             }
//         })
//         .addFactoryStartHandler(function(event as FactoryRecipeStartEvent) {
//             val ctrl = event.controller;
//             val data = ctrl.customData;
//             val map = data.asMap();
//             var current = (isNull(map[EnergyType+"_energy"]) ? 0 : map[EnergyType+"_energy"]) as int;
//             map[EnergyType+"_energy"] = current + Energy_amount;
//             ctrl.customData = data;
//         })
//         .addRecipeTooltip("§d[能量注入]","§f消耗一个§6"+EnergyItem.displayName,"§f为机器增加§6"+Energy_amount+"§f点§l§b"+EnergyType_Show+"能量§r")
//         .setThreadName(bind_thread)
//         .build();
// }
function thesevens_energy_recipe(
    EnergyType as string,
    EnergyItem as IItemStack,
    EnergyLimit as int,
    Energy_amount as int,
    EnergyType_Show as string
) as void {
    val bind_thread = game.localize("gui.skt.modularmachinery.the_sevens.thread." + EnergyType);
    val typeDisplay = game.localize("gui.skt.modularmachinery.the_sevens.type." + EnergyType);

    RecipeBuilder.newBuilder(EnergyType+"_energy", "the_sevens", 1)
        .setParallelized(false)
        .addItemInput(EnergyItem)
        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            var current = (isNull(map[EnergyType+"_energy"]) ? 0 : map[EnergyType+"_energy"]) as int;
            if (current >= EnergyLimit) {
                event.setFailed(game.localize("gui.skt.modularmachinery.the_sevens.error.full"));
                return;
            }
            if (current + Energy_amount > EnergyLimit) {
                event.setFailed(game.localize("gui.skt.modularmachinery.the_sevens.error.insufficient_space"));
                return;
            }
        })
        .addFactoryStartHandler(function(event as FactoryRecipeStartEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            var current = (isNull(map[EnergyType+"_energy"]) ? 0 : map[EnergyType+"_energy"]) as int;
            map[EnergyType+"_energy"] = current + Energy_amount;
            ctrl.customData = data;
        })
        .addRecipeTooltip(
            game.localize("recipetooltip.skt.modularmachinery.the_sevens.energy_inject.1"),
            game.localize("recipetooltip.skt.modularmachinery.the_sevens.energy_inject.2")
                .replace("%item%", EnergyItem.displayName),
            game.localize("recipetooltip.skt.modularmachinery.the_sevens.energy_inject.3")
                .replace("%amount%", "" + Energy_amount)
                .replace("%type%", typeDisplay)
        )
        .setThreadName(bind_thread)
        .build();
}
for i in 0 to EnergyType_Item.length{
    thesevens_energy_recipe(EnergyType_Str[i][0], EnergyType_Item[i], EnergyType_Int[i][0], EnergyType_Int[i][1],EnergyType_Str[i][1]);
}

// ===================== GUI显示 =====================
MMEvents.onControllerGUIRender(MACHINE, function(event as ControllerGUIRenderEvent) {
    val ctrl = event.controller;
    var data = ctrl.customData;
    if (isNull(data)) {
        data = {} as IData;
    }
    var info as string[] = [];
    val baseKey = "gui.skt.modularmachinery." + MACHINE + ".";
    info += game.localize(baseKey + "1");
    for i in 0 .. EnergyType_Str.length{
        val energyKey = EnergyType_Str[i][0];
        val limit = EnergyType_Int[i][0];
        val displayName = game.localize(baseKey + "type." + energyKey);
        val dataKey = energyKey + "_energy";
        val valueIData = data.memberGet(dataKey);
        var current = 0;
        if (!isNull(valueIData)) {
            current = valueIData.asInt();
        }
        val lineNum = info.length + 1; 
        var lineText = game.localize(baseKey + lineNum);
        lineText = lineText.replace("%type%", displayName);
        lineText = lineText.replace("%current%", "" + current);
        lineText = lineText.replace("%limit%", "" + limit);
        info += lineText;
    }
    event.extraInfo = info;
});
// ===================== GUI显示 =====================



// ===================== 七星合成配方 =====================
RecipeBuilder.newBuilder("bedrock_from_diamond", MACHINE, 1)
    .setParallelized(false)
    .addItemInput(<tardis:tardis_coral>).setChance(0.0)
    .addItemOutput(PT_Lock)
    .addItemModifier(function(ctrl as IMachineController, oldItem as IItemStack) as IItemStack {
        if (ctrl.hasMachineUpgrade("seventh_one_upgrade")) {
            return <contenttweaker:eternal_glory> * 7;
        }
        return <contenttweaker:eternal_glory>;
    })
    // .addPreCheckHandler(function(event as RecipeCheckEvent) {
    //     val ctrl = event.controller;
    //     var data = ctrl.customData;
    //     if (isNull(data)) {
    //         event.setFailed("§c机器尚未存储任何能量！");
    //         return;
    //     }
    //     for i in 0 to EnergyType_Str.length - 1 {
    //         val key = EnergyType_Str[i][0] + "_energy";
    //         val valueIData = data.memberGet(key);
    //         if (isNull(valueIData) || valueIData.asInt() < 100) {
    //             event.setFailed("§c能量不足！需要所有能量至少100！");
    //             return;
    //         }
    //     }
    // })
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
        val ctrl = event.controller;
        var data = ctrl.customData;
        if (isNull(data)) {
            event.setFailed(game.localize("gui.skt.modularmachinery.the_sevens.error.no_energy"));
            return;
        }
        for i in 0 to EnergyType_Str.length {
            val key = EnergyType_Str[i][0] + "_energy";
            val valueIData = data.memberGet(key);
            if (isNull(valueIData) || valueIData.asInt() < 100) {
                event.setFailed(game.localize("gui.skt.modularmachinery.the_sevens.error.not_enough_energy"));
                return;
            }
        }
    })
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        if (isNull(data)) {
            return;
        }
        val map = data.asMap();
        for i in 0 to EnergyType_Str.length{
            val key = EnergyType_Str[i][0] + "_energy";
            var current = (isNull(map[key]) ? 0 : map[key]) as int;
            map[key] = current - 100;
        }
        ctrl.customData = data;
    })
    // .addRecipeTooltip(
    //     "§6[???]",
    //     "§f需要消耗§e§l七种§f能量各§c§l100§f"
    // )
    .addRecipeTooltip(
        game.localize("recipetooltip.skt.modularmachinery.the_sevens.bedrock_from_diamond.1"),
        game.localize("recipetooltip.skt.modularmachinery.the_sevens.bedrock_from_diamond.2")
    )
    .setThreadName("(#$)*@%_??!$@!")
    .build();

// Register_Machine_Upgrade_SK(
//     "seventh_one_upgrade",
//     <contenttweaker:seventh_one>,
//     ["the_sevens"],
//     "new.upgrade.seventh_one",
//     [
//         "§c仅对七星圣坛生效。",
//         "§e产出 §f× 7"
//     ],
//     1
// );
Register_Machine_Upgrade_SK(
    "seventh_one_upgrade",        // 升级内部 ID
    <contenttweaker:seventh_one>, // 绑定物品
    ["the_sevens"],               // 兼容机器
    2,                            // 描述行数
    1
);