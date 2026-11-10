import crafttweaker.item.IItemStack;
val Tooltip_List as int[IItemStack]$orderly = {
    // =================================================机器控制器=================================================
    <modularmachinery:alfheim_portal_factory_controller> : 2,
    <modularmachinery:auto_altar_controller> : 1,
    <modularmachinery:auto_thaumatorium_controller>: 1,
    <modularmachinery:blood_abyss_altar_factory_controller>: 4,
    <modularmachinery:carpet_duplicator_1000_factory_controller>: 1,
    <modularmachinery:dimension_drill_factory_controller>: 3,
    <modularmachinery:draconic_mythical_infusion_factory_controller>: 3,
    <modularmachinery:fluix_reactor_factory_controller>: 2,
    <modularmachinery:infinite_recursive_factory_factory_controller>: 5,
    <modularmachinery:large_scale_chicken_farm_factory_controller>: 3,
    <modularmachinery:large_scale_essentia_crystallizer_factory_controller>: 1,
    <modularmachinery:large_scale_hypergrowth_insolator_factory_controller>: 1,
    <modularmachinery:machine_daisy_controller>: 2,
    <modularmachinery:machine_mana_pool_controller>: 1,
    <modularmachinery:magic_vat_factory_controller>: 2,
    <modularmachinery:meatballium_crucible_controller>: 1,
    <modularmachinery:mechanized_essentia_smeltery_controller>: 2,
    <modularmachinery:deep_void_excavator_factory_controller>: 2,
    <modularmachinery:large_fridge_factory_controller>: 1,
    <modularmachinery:numeron_network_factory_controller> : 6,
    <modularmachinery:mythic_fractal_core_1_factory_controller> : 3,
    <modularmachinery:mythic_fractal_core_2_factory_controller> : 3,
    <modularmachinery:mythic_fractal_core_3_factory_controller> : 3,
    <modularmachinery:mythic_fractal_core_4_factory_controller> : 3,
    <modularmachinery:mythic_fractal_core_5_factory_controller> : 3,
    <modularmachinery:quantum_catalytic_reactor_array_factory_controller> : 3,
    <modularmachinery:solar_array_controller> : 6,
    <modularmachinery:dream_energy_core_factory_controller> : 4,
    // =================================================机器控制器=================================================
    <modularmachineryaddons:advancedmachineassembler> : 3,
    <contenttweaker:aerial_automaton> : 1,
    <contenttweaker:triune_homunculus> : 1,
    <aoa3:yellow_shyre_bricks_stairs> : 2,
    <modularmachinery:mechanized_coop_controller> : 3,
    <divinerpg:mortum_log> : 1,
    <botania:bifrostperm> : 1,
    <minecraft:hay_block> : 1,
    <contenttweaker:alchemical_crystal> : 1,
    <minecraft:grass> : 1,
    <modularmachinery:blockparallelcontroller:4> : 1,
    <contenttweaker:dream_energy_link_card> : 2,
    <ae2enhanced:upgrade_card> : 2,
    <ae2enhanced:network_link_credential> : 1,
    <ae2enhanced:hyperdimensional_controller> : 4,
    <ae2enhanced:computation_core> : 5,
    <ae2enhanced:assembly_controller> : 5,
    <botania:pylon> : 1,
    <botania:pylon:1> : 1,
    <ae2enhanced:virtual_parallel_card>.withTag({Tier: 4}) : 1,// 32768x
    <ae2enhanced:virtual_parallel_card>.withTag({Tier: 5}) : 1,// 2097152x
    <ae2enhanced:virtual_parallel_card>.withTag({Tier: 6}) : 1,// 134217728x
    <ae2enhanced:virtual_parallel_card>.withTag({Tier: 7}) : 1,// longmax
    <ae2enhanced:central_me_interface> : 1

};
for machine,lines in Tooltip_List{
    SK_Tooltip_Builder(machine,lines);
}