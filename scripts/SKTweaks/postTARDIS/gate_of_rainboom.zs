#loader crafttweaker reloadable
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
import crafttweaker.liquid.ILiquidStack;
import crafttweaker.item.IIngredient;
import mods.modularmachinery.MachineModifier;

var MACHINE = "gate_of_rainboom";
MachineModifier.setInternalParallelism(MACHINE, 512);
MachineModifier.setMaxThreads(MACHINE, 4);
// <modularmachinery:gate_of_rainboom_factory_controller>.addTooltip(format.gold("内置额外512并行！"));
// <modularmachinery:gate_of_rainboom_factory_controller>.addTooltip(format.gold("内置额外4线程！"));
val baseKey = "tooltip.skt.modularmachinery.gate_of_rainboom_factory_controller.";
<modularmachinery:gate_of_rainboom_factory_controller>.addTooltip(game.localize(baseKey + "1"));
<modularmachinery:gate_of_rainboom_factory_controller>.addTooltip(game.localize(baseKey + "2"));
function R_Gate_Recipe_Register(
    Recipe_Name as string,
    Dimension_Input as int,
    Item_Inputs as IIngredient[],
    Fluid_Inputs as ILiquidStack[],
    Essentia_Input as string,
    Essentia_Amount as int,
    Item_Outputs as IIngredient[],
    Energy_Input as long,
    time as long
)as void{
    var Machine_Name = "gate_of_rainboom";
    val builder = RecipeBuilder.newBuilder(Recipe_Name, Machine_Name, time);
    builder.setMaxThreads(1);
    // 维度检测
    if(Dimension_Input!=0){
        builder.addDimensionInput(Dimension_Input);
    }
    // 源质输入
    if(Essentia_Input!=""){
        builder.addEssentiaInput(Essentia_Input, Essentia_Amount);
    }
    // 能量输入
    if (Energy_Input > 0) {
        builder.addEnergyPerTickInput(Energy_Input);
    }
    // 物品输入
    for i in 0 to Item_Inputs.length{
        val item = Item_Inputs[i];
        builder.addItemInput(item);
    }
    // 流体输入
    for i in 0 to Fluid_Inputs.length{
        val fluid = Fluid_Inputs[i];
        builder.addFluidInput(fluid);
        
    }
    // 物品输出
    for i in 0 to Item_Outputs.length{
        val item = Item_Outputs[i];
        builder.addItemOutput(item);
    }
    builder.build();
}
var blank = PT_Lock;
var Lblank = <liquid:water>;
//===========================================================
val Recipe_Dimension_Input = [
    0,
    0,
    0,
    0,
    610,
    0,
    0
];
val Recipe_Item_Inputs = [
    [
        <iceandfire:gorgon_head>*1,
        <contenttweaker:essence_of_petrification>*64,
        <contenttweaker:pure_fluix_geode>*1,
        <contenttweaker:defined_ingot>*1
    ],
    [
        <packagedexcrafting:combination_crafter>,
        <extendedcrafting:interface>*4,
        <contenttweaker:refraction_focus_key>*4,
        <contenttweaker:balanced_plating>*1
    ],
    [
        <contenttweaker:sacred_cinders_honey>*16,
        <bewitchment:spanish_moss>*64,
        <contenttweaker:sashimi_of_the_gate_of_darkness>*64,
        <contenttweaker:defined_egg>*1
    ],
    [
        <contenttweaker:sideral_living_gemstone>*1,
        <ebwizardry:magic_crystal>*64,
        <contenttweaker:soul_fragment_of_the_reconciled_aesir>*8,
        <botania:bifrostperm>*4
    ],
    [
        <ore:compressed8xCobblestone>*1
    ],
    [
        <contenttweaker:material_part:19>*64,
        <contenttweaker:material_part:7>*64,
        <contenttweaker:material_part:13>*64,
        <contenttweaker:material_part:1>*64,
        <contenttweaker:material_part:25>*64
    ],
    [
        <contenttweaker:material_part:189>*8,
        <ore:dustGold>*64,
        <divinerpg:collector_fragments>*64,
        <minecraft:ghast_tear>*64, 
        <contenttweaker:experienced_spider_eye>*32
    ]

];
val Recipe_Fluid_Inputs = [
    [<liquid:everloving_abyssite>*4],
    [<liquid:mirion>*1440],
    [<liquid:chaos>*100000],
    [<liquid:messy_rainbow_fluid>*1000],
    [<liquid:whisper_of_right_and_just_creation>*10000],
    [<liquid:sideral_life_essence>*10000],
    [<liquid:parafrosynium>*1]
];
val Recipe_Essentia_Input = [
    "",
    "",
    "",
    "",
    "",
    "",
    ""
];
val Recipe_Essentia_Amount =[
    0,
    0,
    0,
    0,
    0,
    0,
    0
];
val Recipe_Item_Outputs = [
    [<contenttweaker:petrified_fluix>*65536],
    [<contenttweaker:radiation_crafter>*64],
    [<contenttweaker:sacred_cinders_moss>*640],
    [<contenttweaker:rainbow_gemstones>*128],
    [<extrautils2:decorativesolid:8>*32768],
    [<contenttweaker:material_part:31>*1024],
    [<bloodmagic:points_upgrade>*512]
];
val Recipe_Energy_Input = [
    1000000000,
    1000000000,
    1000000000,
    1000000000,
    1000000000,
    1000000000,
    1000000000
];
val Recipe_Time = [
    600,
    600,
    600,
    600,
    600,
    300,
    300
];
//===========================================================
for i in 0 to Recipe_Dimension_Input.length{
    R_Gate_Recipe_Register(
        "gate_of_rainboom_recipe_" + i,
        Recipe_Dimension_Input[i],
        Recipe_Item_Inputs[i],
        Recipe_Fluid_Inputs[i],
        Recipe_Essentia_Input[i],
        Recipe_Essentia_Amount[i],
        Recipe_Item_Outputs[i],
        Recipe_Energy_Input[i],
        Recipe_Time[i]
    );
}