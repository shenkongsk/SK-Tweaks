import mods.modularmachinery.RecipeBuilder;

Recipe_Builder_SK(
    "deep_void_excavator_make",
    "creation_altar",
    // inputs
    [
        <environmentaltech:structure_frame_6>*128,
        <ore:oreMica>*640,
        <ore:blockLonsdaleite>*640,
        <environmentaltech:modifier_creative_flight>*1,
        <environmentaltech:laser_core>*32,
        <contenttweaker:stable_fusor>*128

    ],
    // fluid inputs
    [
        <liquid:oganesson>*14400,
        <liquid:einstenium>*20000
    ],
    // outputs
    [<modularmachinery:deep_void_excavator_factory_controller>],
    // fluid outputs
    [],
    // time, energy input, energy output
    1000, // 50 秒
    3200000,
    0
);