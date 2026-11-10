#loader crafttweaker reloadable
#priority 1
import mods.modularmachinery.Sync;
import mods.modularmachinery.MMEvents;
import mods.modularmachinery.RecipeBuilder;
import mods.modularmachinery.MachineController;
import mods.modularmachinery.IMachineController;
import mods.modularmachinery.RecipeCheckEvent;
import mods.modularmachinery.IngredientArrayBuilder;
import mods.modularmachinery.ControllerGUIRenderEvent;

import crafttweaker.data.IData;
import crafttweaker.item.IItemStack;

/*
    脚本来源于新星工程DLC：NPE
    作者：梦瑞云/Evelia_Fate
*/
val MACHINE = "me_mythic_assembler";
val RECIPE = "transcriber";

val wordIntegratedCtrl = game.localize("gui.skt.word.integrated_controller"); // 集成控制器
val wordCtrl = game.localize("gui.skt.word.controller");                      // 控制器
val wordTerminal = game.localize("gui.skt.word.terminal");                    // 终端
val wordSuit = game.localize("gui.skt.word.suit");                            // 套装

RecipeBuilder.newBuilder(RECIPE, MACHINE, 5)
    .addInput(<ore:anyBlockController>).setChance(0)
    .setNBTChecker(function(ctrl as IMachineController, item as IItemStack) {
        var displayname = item.displayName;
        if (displayname.endsWith(wordIntegratedCtrl)) {
            displayname = displayname.replace(wordIntegratedCtrl, wordSuit);
        } else if (displayname.endsWith(wordCtrl)) {
            displayname = displayname.replace(wordCtrl, wordSuit);
        } else if (displayname.endsWith(wordTerminal)) {
            displayname = displayname + wordSuit;
        }
        
        var currentData = ctrl.customData;
        if (isNull(currentData)) {
            currentData = {} as IData;
        }
        val newEntry = {displayname: displayname} as IData;
        val newData = currentData + newEntry;
        ctrl.customData = newData;
        return true;
    })
    .addInput(<minecraft:paper>)
    .addOutput(<minecraft:paper>)
    .addItemModifier(function(ctrl as IMachineController, oldItem as IItemStack) as IItemStack {
        val data = ctrl.customData;
        if (isNull(data)) return <minecraft:paper>;
        val map = data.asMap();
        val nameIData = map["displayname"];
        if (isNull(nameIData)) return <minecraft:paper>;
        var displayname = nameIData.asString();
        if (displayname.startsWith("\"") && displayname.endsWith("\"")) {
            displayname = displayname.substring(1, displayname.length - 1);
        }
        return <minecraft:paper>.withTag({display: {Name: displayname}});
    })
    .addRecipeTooltip(
        game.localize("recipetooltip.skt.modularmachinery." + MACHINE + "." + RECIPE + ".1"),
        game.localize("recipetooltip.skt.modularmachinery." + MACHINE + "." + RECIPE + ".2"),
        game.localize("recipetooltip.skt.modularmachinery." + MACHINE + "." + RECIPE + ".3"),
        game.localize("recipetooltip.skt.modularmachinery." + MACHINE + "." + RECIPE + ".4")
    )
    .build();