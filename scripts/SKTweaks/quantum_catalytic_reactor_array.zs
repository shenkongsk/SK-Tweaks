#loader crafttweaker reloadable
import mods.modularmachinery.FactoryRecipeThread;
import mods.modularmachinery.FactoryRecipeFinishEvent;
import mods.modularmachinery.RecipeCheckEvent;
import mods.modularmachinery.RecipeAdapterBuilder;
import mods.modularmachinery.RecipeModifierBuilder;
import mods.modularmachinery.MachineModifier;
import mods.modularmachinery.RecipeBuilder;
import mods.modularmachinery.MMEvents;
import mods.modularmachinery.ControllerGUIRenderEvent;
import crafttweaker.item.IIngredient;
import crafttweaker.liquid.ILiquidStack;

val MACHINE = "quantum_catalytic_reactor_array";
MachineModifier.setMaxThreads("quantum_catalytic_reactor_array", 5);
MachineModifier.setInternalParallelism("quantum_catalytic_reactor_array", 256);
// 输入
// ============================================
var Recipe_Input_Item = [
    [
        <ore:dustSulfur>*16,
        <ore:sand>*1
    ],
    [],[],
    [
        <nuclearcraft:gem_dust:5>*16,
        <ore:dustSulfur>*16
    ],
    [
        <nuclearcraft:ingot:5>*16
    ],
    [
        <ore:salt>*2317
    ],
    [
        <nuclearcraft:gem_dust:9>*16
    ],
    [
        <thermalfoundation:material:1026>*16
    ],
    [
        <ore:dustPlutonium>*108,
        <ore:salt>*40
    ],
    [
        <thaumcraft:nugget:10>*16
    ],
    [
        <avaritia:resource:2>*2,
        <ore:ingotLithium>*3
    ],
    [
        <ore:blockBoron>*167,
        <ore:dustVilliaumite>*999
    ]
];
var Recipe_Input_Fluid = [
    [
        <liquid:water>*16000
    ],
    [
        <liquid:water>*10000,
        <liquid:fluorine>*9500
    ],
    [
        <liquid:hydrogen>*16000,
        <liquid:fluorine>*16000
    ],
    [
        <liquid:water>*32000,
    ],
    [
        <liquid:water>*96000,
    ],
    [
        <liquid:water>*8700
    ],
    [
        <liquid:water>*16000
    ],
    [
        <liquid:cryotheum>*2000
    ],
    [
        <liquid:plasma>*120
    ],
    [] as ILiquidStack[],
    [] as ILiquidStack[],
    [
        <liquid:water>*9999000
    ]
];
// ============================================
// 输出
// ============================================
var Recipe_Output_Item = [
    [] as IIngredient[],
    [] as IIngredient[],
    [] as IIngredient[],
    [
        <nuclearcraft:compound>*16
    ],
    [] as IIngredient[],
    [] as IIngredient[],
    [] as IIngredient[],
    [] as IIngredient[],
    [
        <nuclearcraft:plutonium:4>*108
    ],
    [] as IIngredient[],
    [
        <nuclearcraft:lithium:2>*8
    ],
    [] as IIngredient[]
];
var Recipe_Output_Fluid = [
    [
        <liquid:sulfuric_acid>*16000,
        <liquid:hydrogen>*15200,
        <liquid:deuterium>*800
    ],
    [
        <liquid:hydrofluoric_acid>*19000,
        <liquid:deuterium>*500,
        <liquid:oxygen>*5000
    ],
    [
        <liquid:hydrofluoric_acid>*32000
    ],
    [
        <liquid:hydrofluoric_acid>*32000,
        <liquid:hydrogen>*15200,
        <liquid:deuterium>*800
    ],
    [
        <liquid:boric_acid>*32000,
        <liquid:hydrogen>*48000
    ],
    [
        <liquid:fluidchlorite>*16720,
        <liquid:hydrochloric_acid>*15700,
        <liquid:sodium>*16780,
        <liquid:francium>*10170,
        <liquid:bromine>*10170,
        <liquid:deuterium>*9600,
        <liquid:oxygen>*8500,
        <liquid:chlorine>*26000
    ],
    [
        <liquid:potassium>*2304,
        <liquid:hydrofluoric_acid>*16000,
        <liquid:oxygen>*8000
    ],
    [
        <liquid:nitrogen>*2800,
        <liquid:oxygen>*800,
        <liquid:argon>*400,
        <liquid:neon>*200,
        <liquid:krypton>*2000,
        <liquid:xenon>*2000
    ],
    [
        <liquid:rutherfordium>*960,
        <liquid:sodium>*120,
        <liquid:francium>*180,
        <liquid:bromine>*180
    ],

    [
        <liquid:yttrium>*1600,
        <liquid:barium>*1152
    ],
    [
        <liquid:decomposed_matter>*100
    ],
    [
        <liquid:borax_solution>*499500,
        <liquid:hydrofluoric_acid>*1500000,
        <liquid:hydrogen>*4500000
    ],
];
for i in 0 to Recipe_Input_Item.length{
    var Time_Consume = 200;
    var Energy_Input = 8192000;
    Recipe_Builder_SK_Chance(
        "quantum_catalytic_reactor_array_recipe_" + i,
        MACHINE,
        Recipe_Input_Item[i],
        [],
        Recipe_Input_Fluid[i],
        [],
        Recipe_Output_Item[i],
        [],
        Recipe_Output_Fluid[i],
        [],
        Time_Consume,
        Energy_Input,
        0
    );
}