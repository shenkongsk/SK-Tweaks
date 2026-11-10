#loader crafttweaker
import mods.modularmachinery.MachineModifier;
import mods.modularmachinery.SmartInterfaceType;
import mods.modularmachinery.RecipeBuilder;
import mods.modularmachinery.MMEvents;
import mods.modularmachinery.MachineTickEvent;
import crafttweaker.item.IItemStack;
import mods.modularmachinery.ControllerGUIRenderEvent;
import crafttweaker.data.IData;
import crafttweaker.event.PlayerRightClickItemEvent;
import crafttweaker.block.IBlockState;
import crafttweaker.world.IBlockPos;
import mods.modularmachinery.RecipePrimer;
import mods.modularmachinery.RecipeCheckEvent;
import mods.modularmachinery.FactoryRecipeStartEvent;
import mods.modularmachinery.FactoryRecipeTickEvent;
import mods.modularmachinery.FactoryRecipeFinishEvent;
import mods.modularmachinery.RecipeModifier;
import mods.modularmachinery.RecipeModifierBuilder;
import mods.modularmachinery.IMachineController;
import mods.modularmachinery.SmartInterfaceData;
import mods.modularmachinery.FactoryRecipeThread;


val MACHINE = "carpet_duplicator_1000";

function getcarpetfrommeta(metadata as int) as IItemStack {
    return (metadata >= 0 && metadata <= 15) ? <minecraft:carpet>.withDamage(metadata) : <minecraft:carpet>;
}
val threadMainName = game.localize("gui.skt.modularmachinery." + MACHINE + ".thread.main");
MachineModifier.setMaxThreads(MACHINE, 0);
MachineModifier.addCoreThread(MACHINE, FactoryRecipeThread.createCoreThread(threadMainName));

// ========== 1. 定义智能数据接口 ==========
// 颜色接口（整数 0~15）
MachineModifier.addSmartInterfaceType(MACHINE,
    SmartInterfaceType.create("Color", 0)
        .setHeaderInfo(game.localize("gui.skt.modularmachinery." + MACHINE + ".smart.color.header"))
        .setValueInfo(game.localize("gui.skt.modularmachinery." + MACHINE + ".smart.color.value"))
        .setFooterInfo(game.localize("gui.skt.modularmachinery." + MACHINE + ".smart.color.footer"))
        .setJeiTooltip(game.localize("gui.skt.modularmachinery." + MACHINE + ".smart.color.jei"), 2)
);

// 数量接口（长整数，例如 1~2147483647）
MachineModifier.addSmartInterfaceType(MACHINE,
    SmartInterfaceType.create("Count", 1)
        .setHeaderInfo(game.localize("gui.skt.modularmachinery." + MACHINE + ".smart.count.header"))
        .setValueInfo(game.localize("gui.skt.modularmachinery." + MACHINE + ".smart.count.value"))
        .setFooterInfo(game.localize("gui.skt.modularmachinery." + MACHINE + ".smart.count.footer"))
        .setJeiTooltip(game.localize("gui.skt.modularmachinery." + MACHINE + ".smart.count.jei"), 2)
);

// ========== 2. 可选：将接口值同步到 customData（便于调试） ==========
MMEvents.onMachinePostTick(MACHINE, function(event as MachineTickEvent) {
    val ctrl = event.controller;
    // 颜色同步
    val colorData = ctrl.getSmartInterfaceData("Color");
    if (!isNull(colorData)) {
        var color = colorData.value as int;
        if (color < 0) color = 0;
        if (color > 15) color = 15;
        var data = ctrl.customData;
        if (isNull(data)) data = {} as IData;
        ctrl.customData = data + {color: color} as IData;
    }
    // 数量同步
    val countData = ctrl.getSmartInterfaceData("Count");
    if(!isNull(countData)){
        var count = countData.value as int;
        if (count < 1) count = 1;
        if (count > 2147483647) count = 2147483647;
        var data = ctrl.customData;
        if (isNull(data)) data = {} as IData;
        ctrl.customData = data + {count: count} as IData;
    }
});

// ========== 3. 配方 ==========
RecipeBuilder.newBuilder("wool_duplicator", MACHINE, 20)
    .addOutput(<minecraft:carpet:0>)
    .addItemModifier(function(ctrl as IMachineController, oldItem as IItemStack) as IItemStack {
        // 读取颜色接口值
        val colorData = ctrl.getSmartInterfaceData("Color");
        var color = 0;
        if (!isNull(colorData)) {
            color = colorData.value as int;
            if (color < 0) color = 0;
            if (color > 15) color = 15;
        }
        // 读取数量接口值
        val countData = ctrl.getSmartInterfaceData("Count");
        var count = 1;
        if (!isNull(countData)) {
            count = countData.value as int;
            if (count < 1) count = 1;
            if (count > 2147483647) count = 2147483647;
        }
        return (getcarpetfrommeta(color)*count);
    })
    .addEnergyPerTickInput(100000)
    .addRecipeTooltip(
        game.localize("recipetooltip.skt.modularmachinery." + MACHINE + ".wool_duplicator.1"),
        game.localize("recipetooltip.skt.modularmachinery." + MACHINE + ".wool_duplicator.2")
    )
    .build();

    // ========== 4. GUI 显示当前产出设置 ==========
// 颜色名称映射（0-15）
val colorNames = [
    "白色", "橙色", "品红色", "淡蓝色", "黄色", "黄绿色", "粉色", "灰色",
    "淡灰色", "青色", "紫色", "蓝色", "棕色", "绿色", "红色", "黑色"
];
MMEvents.onControllerGUIRender(MACHINE, function(event as ControllerGUIRenderEvent) {
    val ctrl = event.controller;
    if (isNull(ctrl)) return;
    val data = ctrl.customData;
    var colorIdx = Get_CustomData_int(data, "color", 0);
    var count = Get_CustomData_int(data, "count", 1);
    if (colorIdx < 0) colorIdx = 0;
    if (colorIdx > 15) colorIdx = 15;
    if (count < 1) count = 1;
    val colorName = colorNames[colorIdx];
    var displayText = game.localize("gui.skt.modularmachinery." + MACHINE + ".1");
    displayText = displayText.replace("%color%", colorName);
    displayText = displayText.replace("%count%", "" + count);
    
    var extra = event.extraInfo;
    if (isNull(extra)) extra = [] as string[];
    extra += displayText;
    event.extraInfo = extra;
});