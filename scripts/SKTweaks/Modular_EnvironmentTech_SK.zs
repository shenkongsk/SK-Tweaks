#loader crafttweaker reloadable
import mods.modularmachinery.MachineModifier;
import mods.modularmachinery.RecipeAdapterBuilder;
import mods.modularmachinery.RecipeModifierBuilder;
import mods.modularmachinery.RecipeBuilder;
import mods.modularmachinery.MMEvents;
import mods.modularmachinery.ControllerGUIRenderEvent;
import mods.modularmachinery.FactoryRecipeFinishEvent;
import crafttweaker.item.IIngredient;
import crafttweaker.liquid.ILiquidStack;
import crafttweaker.oredict.IOreDictEntry;
import crafttweaker.data.IData;
import mods.ctutils.utils.Math;
import crafttweaker.item.IItemStack;
import mods.modularmachinery.RecipeCheckEvent;
import mods.modularmachinery.FactoryRecipeThread;
import crafttweaker.world.IFacing;
import mods.modularmachinery.RecipeFinishEvent;
import mods.modularmachinery.RecipeStartEvent;
import mods.modularmachinery.FactoryRecipeStartEvent;

val MACHINE = "deep_void_excavator";
val threadUpgradeName = game.localize("gui.skt.modularmachinery." + MACHINE + ".thread.upgrade");
val threadMiningName = game.localize("gui.skt.modularmachinery." + MACHINE + ".thread.deep_mining");

val threadA = FactoryRecipeThread.createCoreThread(threadUpgradeName);
MachineModifier.addCoreThread(MACHINE, threadA);
val threadB = FactoryRecipeThread.createCoreThread(threadMiningName);
MachineModifier.addCoreThread(MACHINE, threadB);

MachineModifier.setMaxThreads(MACHINE, 0);

val oreMinerOutputs as IData[] = [
    {color: 15, weight: 800, id: "OD:oreCoal"},
    {color: 0, weight: 700, id: "OD:oreIron"},
    {color: 0, weight: 500, id: "OD:oreQuartz"},
    {color: 14, weight: 500, id: "OD:oreRedstone"},
    {color: 11, weight: 343, id: "OD:oreLapis"},
    {color: 4, weight: 311, id: "OD:oreGold"},
    {color: 9, weight: 218, id: "OD:oreDiamond"},
    {color: 5, weight: 156, id: "OD:oreEmerald"},
    {color: 4, weight: 234, id: "OD:glowstone"},
    {color: 1, weight: 584, id: "OD:oreCopper"},
    {color: 7, weight: 602, id: "OD:oreTin"},
    {color: 8, weight: 381, id: "OD:oreSilver"},
    {color: 10, weight: 500, id: "OD:oreLead"},
    {color: 0, weight: 422, id: "OD:oreAluminum"},
    {color: 13, weight: 140, id: "OD:oreUranium"},
    {color: 4, weight: 156, id: "OD:oreYellorite"},
    {color: 3, weight: 187, id: "OD:oreCertusQuartz"},
    {color: 3, weight: 109, id: "OD:oreChargedCertusQuartz"},
    {color: 12, weight: 190, id: "OD:oreCinnabar"},
    {color: 1, weight: 184, id: "OD:oreAmber"},
    {color: 7, weight: 232, id: "OD:oreNickel"},
    {color: 3, weight: 150, id: "OD:orePlatinum"},
    {color: 3, weight: 169, id: "OD:oreMithril"},
    {color: 15, weight: 128, id: "OD:oreClathrateOilSand"},
    {color: 15, weight: 120, id: "OD:oreClathrateOilShale"},
    {color: 13, weight: 118, id: "OD:oreClathrateEnder"},
    {color: 4, weight: 145, id: "OD:oreClathrateGlowstone"},
    {color: 14, weight: 137, id: "OD:oreClathrateRedstone"},
    {color: 4, weight: 222, id: "OD:oreSulfur"},
    {color: 0, weight: 244, id: "OD:oreNiter"},
    {color: 14, weight: 113, id: "OD:oreFirestone"},
    {color: 11, weight: 163, id: "OD:oreCobalt"},
    {color: 1, weight: 159, id: "OD:oreArdite"},
    {color: 3, weight: 200, id: "OD:oreApatite"},
    {color: 10, weight: 142, id: "draconicevolution:draconium_ore"},
    {color: 15, weight: 190, id: "OD:oreGraphite"},
    {color: 15, weight: 290, id: "OD:oreQuartzBlack"},
    {color: 0, weight: 233, id: "OD:oreMagnesium"},
    {color: 0, weight: 201, id: "OD:oreLithium"},
    {color: 15, weight: 222, id: "OD:oreThorium"},
    {color: 8, weight: 199, id: "OD:oreBoron"},
    {color: 12, weight: 177, id: "deepresonance:resonating_ore"},
    {color: 6, weight: 186, id: "OD:oreZinc"},
    {color: 15, weight: 192, id: "OD:oreTungsten"},
    {color: 3, weight: 251, id: "OD:oreOsmium"},
    {color: 0, weight: 160, id: "OD:oreSalt"},
    {color: 0, weight: 127, id: "rftools:dimensional_shard_ore"},
    {color: 13, weight: 190, id: "OD:oreInferium"},
    {color: 8, weight: 155, id: "OD:oreProsperity"},
    {color: 11, weight: 414, id: "OD:oreElectrotine"},
    {color: 5, weight: 223, id: "OD:oreBrainstone"},
    {color: 0, weight: 111, id: "thaumcraft:crystal_ordo"},
    {color: 4, weight: 111, id: "thaumcraft:crystal_aer"},
    {color: 1, weight: 111, id: "thaumcraft:crystal_ignis"},
    {color: 15, weight: 111, id: "thaumcraft:crystal_perditio"},
    {color: 10, weight: 111, id: "thaumcraft:crystal_vitium"},
    {color: 11, weight: 111, id: "thaumcraft:crystal_aqua"},
    {color: 13, weight: 111, id: "thaumcraft:crystal_terra"},
    {color: 5, weight: 223, id: "OD:oreBrainstone"},
    {color: 0, weight: 223, id: "OD:oreTitaniumIron"},
    {color: 10, weight: 333, id: "OD:oreSilicon"},
    {color: 0, weight: 95, id: "astralsorcery:blockcustomore:0"},
    {color: 14, weight: 200, id: "OD:oreRuby"},
    {color: 13, weight: 200, id: "OD:orePeridot"},
    {color: 1, weight: 200, id: "OD:oreTopaz"},
    {color: 10, weight: 200, id: "OD:oreTanzanite"},
    {color: 9, weight: 200, id: "OD:oreMalachite"},
    {color: 11, weight: 200, id: "OD:oreSapphire"},
    {color: 1, weight: 200, id: "OD:oreGarnet"},
    {color: 4, weight: 200, id: "OD:oreHeliodore"},
    {color: 13, weight: 200, id: "OD:oreBeryl"},
    {color: 13, weight: 200, id: "OD:oreIndicolite"},
    {color: 11, weight: 200, id: "OD:oreAquamarine"},
    {color: 10, weight: 200, id: "OD:oreIolite"},
    {color: 10, weight: 200, id: "OD:oreAmethyst"},
    {color: 6, weight: 200, id: "OD:oreAgate"},
    {color: 6, weight: 200, id: "OD:oreMorganite"},
    {color: 15, weight: 200, id: "OD:oreOnyx"},
    {color: 0, weight: 200, id: "OD:oreOpal"},
    {color: 14, weight: 200, id: "OD:oreCarnelian"},
    {color: 12, weight: 200, id: "OD:oreSpinel"},
    {color: 12, weight: 200, id: "OD:oreCitrine"},
    {color: 4, weight: 200, id: "OD:oreJasper"},
    {color: 4, weight: 200, id: "OD:oreGoldenBeryl"},
    {color: 13, weight: 200, id: "OD:oreMoldavite"},
    {color: 9, weight: 200, id: "OD:oreTurquoise"},
    {color: 9, weight: 200, id: "OD:oreMoonstone"},
    {color: 11, weight: 200, id: "OD:oreBlueTopaz"},
    {color: 10, weight: 200, id: "OD:oreVioletSapphire"},
    {color: 10, weight: 200, id: "OD:oreLepidolite"},
    {color: 10, weight: 200, id: "OD:oreAmetrine"},
    {color: 15, weight: 200, id: "OD:oreBlackDiamond"},
    {color: 0, weight: 200, id: "OD:oreAlexandrite"},
    {color: 0, weight: 200, id: "OD:oreChaos"},
    {color: 13, weight: 200, id: "OD:oreEnderEssence"},
    {color: 16, weight: 400, id: "environmentaltech:litherite_crystal"},
    {color: 16, weight: 400, id: "environmentaltech:erodium_crystal"},
    {color: 16, weight: 400, id: "environmentaltech:kyronite_crystal"},
    {color: 16, weight: 300, id: "environmentaltech:pladium_crystal"},
    {color: 16, weight: 200, id: "environmentaltech:ionite_crystal"},
    {color: 16, weight: 200, id: "environmentaltech:aethium_crystal"},
    {color: 15, weight: 200, id: "environmentaltech:lonsdaleite_crystal"},
    {color: 14, weight: 200, id: "OD:oreBopRuby"},
    {color: 11, weight: 200, id: "OD:oreBopSapphire"},
    {color: 13, weight: 200, id: "OD:oreBopPeridot"},
    {color: 10, weight: 200, id: "OD:oreBopAmethyst"}
];

// ========== 植物采集器（Botanic） ==========
val botanicMinerOutputs as IData[] = [
    {color: 17, weight: 24, id: "OD:logWood"},
    {color: 18, weight: 4, id: "OD:treeSapling"},
    {color: 18, weight: 4, id: "ic2:sapling"},
    {color: 19, weight: 48, id: "OD:treeLeaves"},
    {color: 20, weight: 8, id: "minecraft:yellow_flower:0"},
    {color: 20, weight: 8, id: "minecraft:red_flower:0"},
    {color: 20, weight: 8, id: "minecraft:red_flower:1"},
    {color: 20, weight: 8, id: "minecraft:red_flower:2"},
    {color: 20, weight: 8, id: "minecraft:red_flower:3"},
    {color: 20, weight: 8, id: "minecraft:red_flower:4"},
    {color: 20, weight: 8, id: "minecraft:red_flower:5"},
    {color: 20, weight: 8, id: "minecraft:red_flower:6"},
    {color: 20, weight: 8, id: "minecraft:red_flower:7"},
    {color: 20, weight: 8, id: "minecraft:red_flower:8"},
    {color: 20, weight: 8, id: "minecraft:double_plant:0"},
    {color: 20, weight: 8, id: "minecraft:double_plant:1"},
    {color: 20, weight: 8, id: "minecraft:double_plant:4"},
    {color: 20, weight: 8, id: "minecraft:double_plant:5"},
    {color: 21, weight: 6, id: "minecraft:carrot:0"},
    {color: 21, weight: 6, id: "minecraft:potato:0"},
    {color: 21, weight: 2, id: "minecraft:poisonous_potato:0"},
    {color: 21, weight: 6, id: "minecraft:beetroot:0"},
    {color: 21, weight: 3, id: "minecraft:pumpkin:0"},
    {color: 21, weight: 1, id: "minecraft:lit_pumpkin:0"},
    {color: 21, weight: 2, id: "minecraft:melon_block:0"},
    {color: 21, weight: 4, id: "minecraft:melon:0"},
    {color: 21, weight: 3, id: "minecraft:chorus_fruit:0"},
    {color: 21, weight: 6, id: "minecraft:apple:0"},
    {color: 21, weight: 7, id: "minecraft:wheat:0"},
    {color: 21, weight: 6, id: "minecraft:reeds:0"},
    {color: 22, weight: 4, id: "minecraft:red_mushroom:0"},
    {color: 22, weight: 4, id: "minecraft:brown_mushroom:0"},
    {color: 23, weight: 1, id: "minecraft:chorus_flower:0"},
    {color: 23, weight: 3, id: "minecraft:wheat_seeds:0"},
    {color: 23, weight: 2, id: "minecraft:pumpkin_seeds:0"},
    {color: 23, weight: 3, id: "minecraft:melon_seeds:0"},
    {color: 23, weight: 6, id: "minecraft:cactus:0"},
    {color: 23, weight: 3, id: "minecraft:beetroot_seeds:0"},
    {color: 23, weight: 3, id: "minecraft:nether_wart:0"},
    {color: 13, weight: 3, id: "minecraft:tallgrass:1"},
    {color: 13, weight: 3, id: "minecraft:tallgrass:2"},
    {color: 12, weight: 3, id: "minecraft:deadbush:0"},
    {color: 13, weight: 3, id: "minecraft:vine:0"},
    {color: 13, weight: 3, id: "minecraft:waterlily:0"},
    {color: 13, weight: 8, id: "minecraft:double_plant:2"},
    {color: 13, weight: 8, id: "minecraft:double_plant:3"},
    {color: 20, weight: 8, id: "OD:mysticFlower"}
];

// ========== 资源采集器（Resource） ==========
val resourceMinerOutputs as IData[] = [
    {color: 7, weight: 32, id: "minecraft:stone:0"},
    {color: 6, weight: 30, id: "minecraft:stone:1"},
    {color: 0, weight: 30, id: "minecraft:stone:3"},
    {color: 7, weight: 30, id: "minecraft:stone:5"},
    {color: 8, weight: 30, id: "minecraft:gravel"},
    {color: 13, weight: 10, id: "minecraft:grass"},
    {color: 12, weight: 20, id: "minecraft:dirt:0"},
    {color: 12, weight: 10, id: "minecraft:dirt:2"},
    {color: 4, weight: 30, id: "minecraft:sand:0"},
    {color: 14, weight: 24, id: "minecraft:sand:1"},
    {color: 4, weight: 10, id: "minecraft:sandstone:0"},
    {color: 14, weight: 10, id: "minecraft:red_sandstone:0"},
    {color: 7, weight: 28, id: "minecraft:cobblestone"},
    {color: 13, weight: 10, id: "minecraft:mossy_cobblestone"},
    {color: 10, weight: 9, id: "minecraft:obsidian"},
    {color: 8, weight: 12, id: "minecraft:clay"},
    {color: 14, weight: 28, id: "minecraft:netherrack"},
    {color: 12, weight: 16, id: "minecraft:soul_sand"},
    {color: 10, weight: 8, id: "minecraft:mycelium"},
    {color: 4, weight: 13, id: "minecraft:end_stone:0"},
    {color: 1, weight: 12, id: "minecraft:hardened_clay"},
    {color: 0, weight: 2, id: "minecraft:stained_hardened_clay:0"},
    {color: 1, weight: 2, id: "minecraft:stained_hardened_clay:1"},
    {color: 2, weight: 2, id: "minecraft:stained_hardened_clay:2"},
    {color: 3, weight: 2, id: "minecraft:stained_hardened_clay:3"},
    {color: 4, weight: 2, id: "minecraft:stained_hardened_clay:4"},
    {color: 5, weight: 2, id: "minecraft:stained_hardened_clay:5"},
    {color: 6, weight: 2, id: "minecraft:stained_hardened_clay:6"},
    {color: 7, weight: 2, id: "minecraft:stained_hardened_clay:7"},
    {color: 8, weight: 2, id: "minecraft:stained_hardened_clay:8"},
    {color: 9, weight: 2, id: "minecraft:stained_hardened_clay:9"},
    {color: 10, weight: 2, id: "minecraft:stained_hardened_clay:10"},
    {color: 11, weight: 2, id: "minecraft:stained_hardened_clay:11"},
    {color: 12, weight: 2, id: "minecraft:stained_hardened_clay:12"},
    {color: 13, weight: 2, id: "minecraft:stained_hardened_clay:13"},
    {color: 14, weight: 2, id: "minecraft:stained_hardened_clay:14"},
    {color: 15, weight: 2, id: "minecraft:stained_hardened_clay:15"},
    {color: 4, weight: 28, id: "minecraft:sponge"},
    {color: 0, weight: 12, id: "environmentalmaterials:alabaster:0"},
    {color: 1, weight: 6, id: "environmentalmaterials:alabaster:1"},
    {color: 2, weight: 6, id: "environmentalmaterials:alabaster:2"},
    {color: 3, weight: 6, id: "environmentalmaterials:alabaster:3"},
    {color: 4, weight: 6, id: "environmentalmaterials:alabaster:4"},
    {color: 5, weight: 6, id: "environmentalmaterials:alabaster:5"},
    {color: 6, weight: 6, id: "environmentalmaterials:alabaster:6"},
    {color: 7, weight: 6, id: "environmentalmaterials:alabaster:7"},
    {color: 8, weight: 6, id: "environmentalmaterials:alabaster:8"},
    {color: 9, weight: 6, id: "environmentalmaterials:alabaster:9"},
    {color: 10, weight: 6, id: "environmentalmaterials:alabaster:10"},
    {color: 11, weight: 6, id: "environmentalmaterials:alabaster:11"},
    {color: 12, weight: 6, id: "environmentalmaterials:alabaster:12"},
    {color: 13, weight: 6, id: "environmentalmaterials:alabaster:13"},
    {color: 14, weight: 6, id: "environmentalmaterials:alabaster:14"},
    {color: 15, weight: 6, id: "environmentalmaterials:alabaster:15"},
    {color: 0, weight: 4, id: "quark:crystal:0"},
    {color: 14, weight: 4, id: "quark:crystal:1"},
    {color: 1, weight: 4, id: "quark:crystal:2"},
    {color: 4, weight: 4, id: "quark:crystal:3"},
    {color: 5, weight: 4, id: "quark:crystal:4"},
    {color: 9, weight: 4, id: "quark:crystal:5"},
    {color: 11, weight: 4, id: "quark:crystal:6"},
    {color: 10, weight: 4, id: "quark:crystal:7"},
    {color: 15, weight: 30, id: "environmentalmaterials:basalt"},
    {color: 7, weight: 20, id: "environmentalmaterials:hardened_stone"},
    {color: 4, weight: 30, id: "OD:stoneLimestone"},
    {color: 0, weight: 30, id: "OD:stoneMarble"},
    {color: 12, weight: 20, id: "chisel:brownstone"},
    {color: 3, weight: 8, id: "minecraft:ice"},
    {color: 3, weight: 8, id: "minecraft:packed_ice"},
    {color: 3, weight: 8, id: "immersivehempcraft:hemcraft_hardened"},
    {color: 12, weight: 15, id: "biomesoplenty:dirt"},
    {color: 13, weight: 20, id: "thebetweenlands:betweenstone"},
    {color: 13, weight: 5, id: "thebetweenlands:generic_stone"},
    {color: 13, weight: 15, id: "thebetweenlands:pitstone"},
    {color: 8, weight: 15, id: "thebetweenlands:limestone"},
    {color: 12, weight: 7, id: "thebetweenlands:mud"},
    {color: 12, weight: 7, id: "thebetweenlands:swamp_dirt"},
    {color: 13, weight: 7, id: "thebetweenlands:swamp_grass"},
    {color: 13, weight: 7, id: "thebetweenlands:slimy_dirt"},
    {color: 13, weight: 7, id: "thebetweenlands:slimy_grass"},
    {color: 0, weight: 7, id: "environmentaltech:mica"},
    {color: 13, weight: 15, id: "abyssalcraft:abyssalsand"},
    {color: 14, weight: 15, id: "abyssalcraft:dreadlandsdirt"}
];




val coalOres = oreDict["oreCoal"];
function idToStack(id as string) as IItemStack {
    if (id.startsWith("OD:")) {
        val oreName = id.substring(3);
        val entry = oreDict[oreName];
        if (!isNull(entry) && !entry.empty) {
            val items = entry.items; // 获取所有物品列表
            // 使用 Math.random() 随机选择一个索引
            var index = (Math.random() * items.length) as int;
            // return items[index];
            var stack = items[index];
            // 如果是通配符 32767，修正为 0（默认子类型）
            if (stack.damage == 32767) {
                stack = stack.withDamage(0);
            }
            return stack;
            //
        }
        return null;
    } else {
        return itemUtils.getItem(id);
    }
}
function buildMinerRecipe(
    recipeName as string,
    machineName as string,
    outputList as IData[],
    iteminput as IIngredient,
    processTime as int,
    energyPerTick as int
) {
    val previewLore = game.localize("gui.skt.modularmachinery." + machineName + ".preview.lore");
    val previewName = game.localize("gui.skt.modularmachinery." + machineName + ".preview.name");
    
    val placeholder = <minecraft:stone>.withTag({ench: [{lvl: 1 as short, id: 51 as short}], HideFlags: 1, display: {Lore: [previewLore], Name: previewName}});
    val builder = RecipeBuilder.newBuilder(recipeName, machineName, processTime);
    builder.addEnergyPerTickInput(energyPerTick);
    builder.addItemInput(iteminput).setChance(0.0);
    builder.addItemOutput(<minecraft:stone>);
    
    // 预检查：加权随机选择，只存储 ID 字符串
    builder.addPreCheckHandler(function(event as RecipeCheckEvent) {
        val ctrl = event.controller;
        val world = ctrl.world;
        val pos = ctrl.pos;
        val facing = ctrl.facing;
        val targetPos = getOffsetPos(ctrl, 0, 3, -2);
        val blockState = world.getBlockState(targetPos);
        
        val blockId = blockState.block.definition.id;
        val meta = blockState.meta;
        
        var weightedList as IData[] = [];
        for entry in outputList {
            val color = entry.color as int;
            var weight = entry.weight as int;
            //================透镜判定================
            if (color>=0 && color<=15)&&(meta == color) {
                weight = weight * 50;
            }else if (blockId=="environmentaltech:laser_lens_crystal")&&(color==16){
                weight = weight * 50;
            }else if (blockId=="divinerpg:mortum_log")&&(color==17){
                weight = weight * 50;
            }else if (blockId=="botania:pylon:1")&&(color==18){
                weight = weight * 50;
            }else if(blockId=="botania:pylon")&&(color==19){
                weight = weight * 50;
            }else if(blockId=="botania:bifrostperm")&&(color==20){
                weight = weight * 50;
            }else if(blockId=="minecraft:hay_block")&&(color==21){
                weight = weight * 50;
            }else if(blockId=="contenttweaker:alchemical_crystal")&&(color==22){
                weight = weight * 50;
            }else if(blockId=="minecraft:grass")&&(color==23){
                weight = weight * 50;
            }
            //================透镜判定================
            weightedList += {
                color: color,
                weight: weight,
                id: entry.id
            } as IData;
        }

        // ---- 2. 加权随机选择 ----
        var totalWeight = 0;
        for entry in weightedList {
            totalWeight += entry.weight as int;
        }
        if (totalWeight <= 0) {
            event.setFailed(game.localize("gui.skt.modularmachinery." + machineName + ".error.no_weight"));
            return;
        }
        var rand = Math.random() * totalWeight;
        var selectedId = "";
        for entry in weightedList {
            rand -= entry.weight as int;
            if (rand <= 0) {
                selectedId = entry.id as string;
                break;
            }
        }
        if (selectedId == "") {
            event.setFailed(game.localize("gui.skt.modularmachinery." + machineName + ".error.random_fail"));
            return;
        }
        // ---- 3. 存储字符串 ID（不转换物品） ----
        var data = ctrl.customData;
        if (isNull(data)) data = {} as IData;
        
        var oldmultiplier = Get_CustomData_int(data, "outputMultiplier", 0);
        var oldSpeed = Get_CustomData_int(data, "Upgrade_Speed", 0);
        var oldFortune = Get_CustomData_int(data, "Upgrade_Fortune", 0);
        data = data + {
            "selectedId": selectedId,
            "lensMeta": meta,
            "lensBlock": blockId,
            "outputMultiplier": oldmultiplier,
            "Upgrade_Speed":oldSpeed,
            "Upgrade_Fortune":oldFortune,
        };
        ctrl.customData = data;
    });
    
    // 修饰器
    builder.addItemModifier(function(ctrl, oldItem) as IItemStack {
        val data = ctrl.customData;
        if (isNull(data)) return oldItem;
        val selectedId = data.memberGet("selectedId") as string;
        var outputMultiplier = data.memberGet("outputMultiplier") as int; 
        if (isNull(selectedId)) return oldItem;
        val stack = idToStack(selectedId);
        if (isNull(stack)) {
            return oldItem;
        } else {
            if(outputMultiplier==0){
                outputMultiplier=1;
            }
            return stack*(outputMultiplier); 
        }
    });

    builder.setPreViewNBT({ench: [{lvl: 1 as short, id: 51 as short}], HideFlags: 1, display: {Lore: [previewLore], Name: previewName}} as IData);
    builder.setMaxThreads(1); 
    builder.setThreadName(game.localize("gui.skt.modularmachinery.deep_void_excavator.thread.deep_mining"));
    builder.build();
}

// ===== 调用构建三个配方 =====
buildMinerRecipe("ore_mining", MACHINE, oreMinerOutputs, <environmentaltech:void_ore_miner_cont_6>,75, 10000000);
buildMinerRecipe("botanic_mining", MACHINE, botanicMinerOutputs, <environmentaltech:void_botanic_miner_cont_6>,75, 10000000);
buildMinerRecipe("resource_mining", MACHINE, resourceMinerOutputs, <environmentaltech:void_res_miner_cont_6>,75, 10000000);

// 0白 1橙 2品红 3淡蓝 4黄 5黄绿 6粉 7灰 8淡灰 9青 10紫 11蓝 12棕 13绿 14红 15黑 16水晶
// 17原木 18树苗 19树叶 20花 21食物 22种子 23植物
val colorNames = [
    "白色", "橙色", "品红色", "淡蓝色", "黄色", "黄绿色", "粉色", "灰色",
    "淡灰色", "青色", "紫色", "蓝色", "棕色", "绿色", "红色", "黑色","水晶",
    "原木","树苗","树叶","鲜花","食物","种子","植物"
];
MMEvents.onControllerGUIRender(MACHINE, function(event as ControllerGUIRenderEvent) {
    val ctrl = event.controller;
    if (isNull(ctrl)) return;
    val data = ctrl.customData;
    
    var lensMeta = Get_CustomData_int(data, "lensMeta", -1);
    var lensBlock = Get_CustomData_string(data, "lensBlock", "");
    var outputMultiplier = Get_CustomData_int(data, "outputMultiplier", 0);
    var Upgrade_Fortune_Amount = Get_CustomData_int(data, "Upgrade_Fortune", 0);
    val lensKey = "gui.skt.modularmachinery." + MACHINE + ".lens.";
    val baseKey = "gui.skt.modularmachinery." + MACHINE + ".";
    
    var colorName = game.localize(lensKey + "none");
    var hasLens = false;
    
    if (lensBlock == "environmentaltech:laser_lens_colored") {
        if (lensMeta >= 0 && lensMeta <= 15) {
            colorName = game.localize(lensKey + "colored." + lensMeta);
            hasLens = true;
        } else {
            colorName = game.localize(lensKey + "unknown").replace("%meta%", "" + lensMeta);
        }
    } else if (lensBlock == "environmentaltech:laser_lens_crystal") {
        colorName = game.localize(lensKey + "crystal");
        hasLens = true;
    } else if (lensBlock == "divinerpg:mortum_log") {
        colorName = game.localize(lensKey + "log");
        hasLens = true;
    } else if (lensBlock == "botania:pylon" && lensMeta == 1) {
        colorName = game.localize(lensKey + "sapling");
        hasLens = true;
    } else if (lensBlock == "botania:pylon" && lensMeta == 0) {
        colorName = game.localize(lensKey + "leaves");
        hasLens = true;
    } else if (lensBlock == "botania:bifrostperm") {
        colorName = game.localize(lensKey + "flower");
        hasLens = true;
    } else if (lensBlock == "minecraft:hay_block") {
        colorName = game.localize(lensKey + "food");
        hasLens = true;
    } else if (lensBlock == "contenttweaker:alchemical_crystal") {
        colorName = game.localize(lensKey + "seed");
        hasLens = true;
    } else if (lensBlock == "minecraft:grass") {
        colorName = game.localize(lensKey + "plant");
        hasLens = true;
    } else {
        colorName = game.localize(lensKey + "invalid");
    }
    
    if (outputMultiplier == 0) {
        outputMultiplier = 1;
    }
    
    var info as string[] = [];
    
    info += game.localize(baseKey + "1");
    info += game.localize(baseKey + "2").replace("%lens%", colorName);
    if (hasLens) {
        info += game.localize(baseKey + "3_has_lens");
    } else {
        info += game.localize(baseKey + "3_no_lens");
    }
    info += game.localize(baseKey + "4").replace("%s%", "" + Upgrade_Fortune_Amount);
    info += game.localize(baseKey + "5").replace("%multiplier%", "" + outputMultiplier);
    
    event.extraInfo = info;
});

val fortuneUpgradeRecipe = RecipeBuilder.newBuilder("upgrade_for_deep_miner_fortune", MACHINE, 1);
fortuneUpgradeRecipe
    .addItemInput(<environmentaltech:modifier_luck>)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
        val fortune = Get_CustomData_int(event.controller.customData, "Upgrade_Fortune", 0);
        if (fortune >= 16) {
            event.setFailed(game.localize("gui.skt.modularmachinery." + MACHINE + ".error.fortune_max"));
        }
    })
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        var data = ctrl.customData;
        if (isNull(data)) data = {} as IData;

        val currentFortune = Get_CustomData_int(data, "Upgrade_Fortune", 0);
        val currentMultiplier = Get_CustomData_int(data, "outputMultiplier", 0);

        val newFortune = currentFortune + 1;
        val newMultiplier = currentMultiplier + 2;

        data = data + {
            "Upgrade_Fortune": newFortune,
            "outputMultiplier": newMultiplier
        } as IData;
        ctrl.customData = data;
    })
    .addRecipeTooltip(
        game.localize("recipetooltip.skt.modularmachinery." + MACHINE + ".upgrade_for_deep_miner_fortune.1"),
        game.localize("recipetooltip.skt.modularmachinery." + MACHINE + ".upgrade_for_deep_miner_fortune.2"),
        game.localize("recipetooltip.skt.modularmachinery." + MACHINE + ".upgrade_for_deep_miner_fortune.3")
    )
    .setThreadName(threadUpgradeName)
    .build();