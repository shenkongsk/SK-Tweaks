import mods.modularmachinery.RecipeBuilder;
import mods.modularmachinery.MachineModifier;
import mods.modularmachinery.FactoryRecipeThread;
import mods.modularmachinery.MMEvents;
import mods.modularmachinery.ControllerGUIRenderEvent;

MachineModifier.setInternalParallelism("fluix_reactor", 64);
MachineModifier.setMaxThreads("fluix_reactor",3);
val MACHINE = "fluix_reactor";
function fluix_reactor_recipe_builder(
    recipeName as string,
    inputs as crafttweaker.item.IIngredient[],
    outputs as crafttweaker.item.IIngredient[]
)as void
{
    var time = 20;
    var energy = 400000;
    Recipe_Builder_SK(
        recipeName,
        "fluix_reactor",
        inputs,
        [],
        outputs,
        [],
        time,
        energy,
        0
    );


}
//=================================
fluix_reactor_recipe_builder(
    "fluix_crystal_make",
    [
        <minecraft:redstone>*16,
        <minecraft:quartz>*16,
        <appliedenergistics2:material:1>*16
    ],
    [
        <appliedenergistics2:material:7>*16
    ]
);
fluix_reactor_recipe_builder(
    "certus_crystal_charge",
    [
        <appliedenergistics2:material>*16
    ],
    [
        <appliedenergistics2:material:1>*16
    ]
);
fluix_reactor_recipe_builder(
    "certus_crystal_purify",
    [
        <appliedenergistics2:material:1>*16
    ],
    [
        <appliedenergistics2:material:10>*8
    ]
);
fluix_reactor_recipe_builder(
    "fluix_crystal_purify",
    [
        <appliedenergistics2:material:7>*16
    ],
    [
        <appliedenergistics2:material:12>*16
    ]
);