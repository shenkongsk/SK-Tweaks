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
val MACHINE = "recursive_fusion_core";
MachineModifier.setMaxThreads(MACHINE, 4);
<modularmachinery:recursive_fusion_core_factory_controller>.addTooltip(format.gold("内置最大4线程！"));
// ==================== 普通配方（核心配方） ====================
val normalInputs = [
    // 黑洞核心
    [
        <contenttweaker:tardis_polyp>*1, <contenttweaker:black_hole_alloy_ingot>*16, <contenttweaker:black_hole_core>*1, <openblocks:tank>.withTag({tank: {FluidName: "high_entropy_hyperdense_plasma", Amount: 16000}})*16,
        <contenttweaker:neutronium_pearl>*16, <minecraft:bedrock>*256, <extendedcrafting:singularity_custom:654>*64, <contenttweaker:deep_dark_matter>*64,
        <avaritia:endest_pearl>*64, <glassential:glass_redstone>*32, <contenttweaker:neutronium_casing>*32, <contenttweaker:dark_matter_scattering_element>*16,
        <contenttweaker:draconic_machine_frame>*256, <contenttweaker:nightmare_block>*32, <contenttweaker:horizon_sustainer>*8, <contenttweaker:chaotic_bricks>*1024
    ],
    // 寰宇核心
    [
        <contenttweaker:tardis_polyp>*1, <contenttweaker:key_of_restored_balance>*1, <contenttweaker:catalyst_of_universal_balance>*1, <avaritiaitem:cosmic_balance>*64,
        <contenttweaker:essence_of_the_balanced_warrior>*32, <contenttweaker:catalyst_of_balance>*4, <gendustry:honey_comb:13349>*20480, <contenttweaker:stone_of_universal_balance>*2048,
        <contenttweaker:hungering_flesh_ingot>*2048, <contenttweaker:ascended_fluix_crystal>*2048, <contenttweaker:dyson_shell>*256, <contenttweaker:fractallite_furnace_bricks>*256,
        <contenttweaker:definer_casing>*64, <contenttweaker:cuendillar_catalyst_1>*64, <contenttweaker:cuendillar_catalyst_2>*64, <contenttweaker:cuendillar_catalyst_3>*64
    ],
    // 星辉核心
    [
        <contenttweaker:tardis_polyp>*1, <astralsorcery:itemcraftingcomponent:4>*1024, <ebwizardry:astral_diamond>*256, <contenttweaker:brightseel_alloy_gear>*256,
        <contenttweaker:brightsteel_alloy_plate_of_the_one_power>*32, <contenttweaker:meatball_attuned_crystal>*1024, <astralsorcery:itemusabledust:1>*4096, <astralsorcery:itemusabledust>*4096,
        <contenttweaker:crepuscular_gem>*1024, <contenttweaker:nightly_gem>*1024, <contenttweaker:sunstruck_gem>*1024, <contenttweaker:quasar_charged_dust>*4096,
        <contenttweaker:brightsteel_alloy_framing>*4096, <projectex:final_star_shard>*256, <contenttweaker:astral_insight_10>*32, <projectex:colossal_star_omega>*1
    ],
    // 永恒核心
    [
        <contenttweaker:tardis_polyp>*1, <contenttweaker:shard_of_nothingness>*64, <contenttweaker:self_actualizing_warren_rift>*16, <contenttweaker:warren_shard>*256,
        <contenttweaker:recursion_of_history>*32, <contenttweaker:construct_of_creative_freedom>*32, <contenttweaker:construct_of_the_time_lords>*32, <contenttweaker:singular_fractal>*32,
        <contenttweaker:fiery_eleint_ingot>*64, <contenttweaker:scattering_alloy_ingot>*64, <contenttweaker:infinite_recursive_plate>*64, <openblocks:tank>.withTag({tank: {FluidName: "void_given_focus", Amount: 16000}})*16,
        <contenttweaker:adamantium_reinforced_petrified_wood>*64, <contenttweaker:eye_of_gallifrey>*64, <contenttweaker:dodecuple_compressed_alchemical_fractal>*64, <contenttweaker:catalyst_of_universal_balance>*16
    ],
    // 黑暗核心
    [
        <contenttweaker:tardis_polyp>*1, <contenttweaker:sashimi_of_the_gate_of_darkness>*114514, <contenttweaker:flame_of_actualization>*32, <contenttweaker:hyperuranion_casing>*64,
        <contenttweaker:hyperuranon_actualizing_fabrial>*64, <contenttweaker:recursive_brain>*64, <contenttweaker:roaring_warren_alloy>*64, <contenttweaker:hyperuranion_conduit>*64,
        <contenttweaker:shadow_steel>*10240, <contenttweaker:alchemical_particle>*64, <divinerpg:mortum_block>*32, <divinerpg:shadow_stone>*10240,
        <extendedcrafting:singularity_custom:2038>*64, <extendedcrafting:singularity_custom:2039>*64, <extrabotany:material:5>*64, <contenttweaker:actualized_warren_alloy>*32
    ],
    // 纯净核心
    [
        <contenttweaker:tardis_polyp>*1, <contenttweaker:cleansed_cinnamon_apple>*1024, <glassential:glass_ethereal_reverse>*64, <contenttweaker:collapser_casing>*64,
        <contenttweaker:brightsteel_alloy_plate_of_the_one_power>*64, <contenttweaker:firey_furnace_glass>*64, <contenttweaker:rainbow_gemstones>*512, <openblocks:tank>.withTag({tank: {FluidName: "liquidantimatter", Amount: 16000}})*64,
        <divinerpg:arcanium>*40960, <contenttweaker:dynatos_crystal>*512, <contenttweaker:alchemical_crystal>*51200, <botania:bifrostperm>*10240,
        <extendedcrafting:singularity_custom:630>*64, <contenttweaker:inert_crystal>*64, <contenttweaker:alchemically_hyperactive_crystal>*64, <contenttweaker:madness_gem>*64
    ],
    // 贪婪核心
    [
        <contenttweaker:tardis_polyp>*1, <contenttweaker:recursion_infinity>*8, <contenttweaker:galaxy_superconductor>*512, <extendedcrafting:singularity_custom:2044>*64,
        <contenttweaker:covetous_cocoon>*512, <avaritiaitem:cosmic_fractal_harmonizer>*64, <contenttweaker:perfected_gem_of_the_cosmos>*512, <avaritia:resource:5>*10240,
        <contenttweaker:dust_of_infinite_wishes>*10240, <avaritia:endest_pearl>*10240, <contenttweaker:reprocessed_cosmic_meatball>*10240, <avaritia:ultimate_stew>*640,
        <contenttweaker:infinity_core>*640, <contenttweaker:infinity_egg>*2048, <contenttweaker:infinite_processor>*16, <avaritia:matter_cluster>.withTag({clusteritems: {items: [{item: {id: "contenttweaker:modular_neutronium_casing", Count: 1, Damage: 0 as short}, count: 4096}], total: 4096}})*1
    ],
    // 256x并行控制器
    [
        <appliedenergistics2:crafting_accelerator>,<vajra:magnetron>*32,<appliedenergistics2:quartz_vibrant_glass>*64,<nae2:material>*4,
        <modularmachinery:blockparallelcontroller>*512,<cells:singularity_processor>*64,<cells:hyper_density_component:10>,<contenttweaker:unleashed_star_ingot>*8,
        <modularmachinery:blockparallelcontroller:1>*256,<cells:singularity_processor:1>*64,<cells:hyper_density_compacting_component:10>*1,<contenttweaker:tardis_casing>*1,
        <modularmachinery:blockparallelcontroller:2>*128,<cells:singularity_processor:2>*64,<cells:hyper_density_fluid_component:10>*1,<avaritia:infinity_sword>*1
    ],
    // 七星圣坛控制器
    [
        <contenttweaker:tardis_polyp>*8,<contenttweaker:infinity_furnace_bricks>*64000,<contenttweaker:hyperuranion_conduit>*640,<contenttweaker:etherium_plate>*1024,
        <contenttweaker:miniature_black_hole>*64,<contenttweaker:miniature_pulsar>*64,<contenttweaker:miniature_star>*64,<contenttweaker:miniature_white_hole>*64,
        <ae2enhanced:stable_spacetime_manifold>*1024,<ae2enhanced:differential_form_stabilizer>*1024,<contenttweaker:pure_void>*6400,<contenttweaker:essence_of_the_mythic_shells>*1024,
        <contenttweaker:defined_egg>*64000,<contenttweaker:catalyst_of_universal_balance>*32,<contenttweaker:black_hole_juice>*4,<avaritia:matter_cluster>.withTag({clusteritems: {total: 4096, items: [{item: {id: "avaritia:block_resource", Count: 1, Damage: 1 as short}, count: 4096}]}})*1
    ],
    // 伊甸块
    [
        <contenttweaker:jeweled_runium>*512,<contenttweaker:material_part:82>*512,<openblocks:tank>.withTag({tank: {FluidName: "borax_solution", Amount: 16000}})*128,<divinerpg:eden_heart>*256,
        <divinerpg:eden_chunk>*512,<contenttweaker:lanthanum_salt>*256,<divinerpg:divine_stone>*256,<contenttweaker:material_part:69>*512,
        <extendedcrafting:singularity:5>*512,<contenttweaker:eden_core>*512,<abyssalcraft:essence:2>*128,<divinerpg:divine_rock>*96,
        <contenttweaker:bionic_eden_star>*1,<contenttweaker:bionic_eden_star>*1,<contenttweaker:bionic_eden_star>*1,<contenttweaker:bionic_eden_star>*1
    ],
    // 原始森林块
    [
        <divinerpg:wildwood_chunk>*512,<contenttweaker:projector_gem_relativistic_condensate>*8,<botania:storage:3>*256,<contenttweaker:spinel_ring>*256,
        <divinerpg:wildwood_heart>*256,<contenttweaker:cerium_ingot>*256,<contenttweaker:wildwood_core>*256,<thaumadditions:mithrillium_ingot>*256,
        <contenttweaker:starmetal_alloy_ingot>*256,<contenttweaker:mythic_machine_case>*512,<nuclearcraft:fusion_electromagnet_idle>*384,<divinerpg:eden_block>*96,
        <contenttweaker:bionic_wildwood_star>*1,<contenttweaker:bionic_wildwood_star>*1,<contenttweaker:bionic_wildwood_star>*1,<contenttweaker:bionic_wildwood_star>*1
    ],
    // 附魔山脉块
    [
        <contenttweaker:material_part:144>*768,<extrabotany:material:1>*256,<contenttweaker:brightsteel_alloy_ingot>*768,<contenttweaker:rhodium_mixture>*128,
        <divinerpg:apalachia_heart>*512,<contenttweaker:material_part:137>*768,<contenttweaker:apalachia_core>*256,<contenttweaker:refraction_focus_key>*256,
        <contenttweaker:instant_power_junction>*256,<contenttweaker:void_calling_fabrial>*256,<contenttweaker:muon_crystal>*128,<divinerpg:wildwood_block>*96,
        <contenttweaker:bionic_apalachia_star>*1,<contenttweaker:bionic_apalachia_star>*1,<contenttweaker:bionic_apalachia_star>*1,<contenttweaker:bionic_apalachia_star>*1
    ],
    // 死域块
    [
        <contenttweaker:skythern_core>*256,<draconicevolution:chaos_shard>*32,<ebwizardry:grand_crystal>*768,<contenttweaker:doge_coin>*256,
        <avaritia:resource>*512,<divinerpg:skythern_heart>*256,<contenttweaker:arc_residue>*256,<avaritia:resource:4>*512,
        <contenttweaker:aethite_chunk>*256,<contenttweaker:dream_cluster>*512,<contenttweaker:recursion_of_war>*64,<divinerpg:apalachia_block>*96,
        <contenttweaker:bionic_mortum_star>*1,<contenttweaker:bionic_mortum_star>*1,<contenttweaker:bionic_mortum_star>*1,<contenttweaker:bionic_mortum_star>*1
    ],
    // 空境块
    [
        <contenttweaker:wildwood_refined_gem>*256,<contenttweaker:eden_refined_gem>*256,<contenttweaker:skythern_refined_gem>*256,<contenttweaker:apalachia_refined_gem>*256,
        <contenttweaker:fragment_madness>*512,<divinerpg:snowflake>*512,<draconicevolution:wyvern_core>*256,<contenttweaker:nightmare_machine_case>*256,
        <contenttweaker:material_part:174>*1024,<contenttweaker:high_refraction_alloy_ingot>*256,<contenttweaker:infinity_fragment>*512,<divinerpg:mortum_block>*384,
        <contenttweaker:bionic_skythern_star>*1,<contenttweaker:bionic_skythern_star>*1,<contenttweaker:bionic_skythern_star>*1,<contenttweaker:bionic_skythern_star>*1
    ]
];

val normalFluidInputs = [
    // 黑洞核心
    [<liquid:ultimate_fractallite_essence>*10000000, <liquid:black_hole_juice>*1000, <liquid:nothing>*10000, <liquid:neutron>*5000000],
    // 寰宇核心
    [<liquid:actualization_balance>*1024000, <liquid:whisper_of_right_and_just_creation>*1024000, <liquid:ascended_fluix_essence>*4096000, <liquid:hungering_flesh_essence>*4096000],
    // 星辉核心
    [<liquid:whispering_starlight_of_redemption>*32000, <liquid:starmetal_alloy>*1024000, <liquid:meteoric_draconic_matter>*102400, <liquid:cloud_seed_concentrated>*676767],
    // 永恒核心
    [<liquid:essence_of_temporal_synthesis>*1280000, <liquid:whisper_of_right_and_just_creation>*1024000, <liquid:high_grade_space_time_fuel>*102400, <liquid:galactic_plasma>*81920000],
    // 黑暗核心
    [<liquid:nothing>*10000, <liquid:whisper_of_starvald_demelain>*16000, <liquid:molten_echo_warren>*16000, <liquid:nidhogg_dragonfire>*64000],
    // 纯净核心
    [<liquid:purifying_fluid>*640000, <liquid:glass>*640000, <liquid:evanescent_bifrost>*102400, <liquid:messy_rainbow_fluid>*25600],
    // 贪婪核心
    [<liquid:infinite_insane_wish>*6400000, <liquid:infinite_divine_wish>*6400000, <liquid:infinity>*144000, <liquid:high_entropy_hyperdense_plasma>*3276800],
    // 256x并行控制器
    [<liquid:trinity_ingot>*14400,<liquid:infinity>*14400,<liquid:strings>*30000,<liquid:naquadah_alloy>*14400],
    // 七星圣坛控制器
    [<liquid:everloving_abyssite>*50000000,<liquid:warping_recursive_essence>*500000,<liquid:harmonic_divine_lattice>*666666,<liquid:fractallite_taint>*666666],
    [],
    [],
    [],
    [],
    []
];

val normalOutputs = [
    [<contenttweaker:core_blackhole>],
    [<contenttweaker:core_cosmos>],
    [<contenttweaker:core_astral>],
    [<contenttweaker:core_eternal>],
    [<contenttweaker:core_dark>],
    [<contenttweaker:core_pure>],
    [<contenttweaker:core_avartia>],
    [<modularmachinery:blockparallelcontroller:3>*64],
    [<modularmachinery:the_sevens_factory_controller>],
    [<divinerpg:eden_block>*96],
    [<divinerpg:wildwood_block>*96],
    [<divinerpg:apalachia_block>*96],
    [<divinerpg:mortum_block>*96],
    [<divinerpg:skythern_block>*384]
];

val normalTimes = [
    18000, 
    18000, 
    18000, 
    18000, 
    18000, 
    18000, 
    18000,
    600,
    6000,
    60,
    60,
    60,
    60,
    120
];
val normalEnergies = [
    2147483647, 
    2147483647, 
    2147483647, 
    2147483647, 
    2147483647, 
    2147483647, 
    2147483647,
    2147483647,
    2147483647,
    2147483647,
    2147483647,
    2147483647,
    2147483647,
    2147483647
];

// ==================== 增产配方 ====================
val bonusInputs = [
    // 基础机械框架
    [<contenttweaker:hypercharged_runium_chunk>*16, <draconicevolution:dragon_heart>*4, <aoa3:limonite_ingot>*32, <extendedcrafting:material:33>*64],
    // 进阶机械框架
    [<contenttweaker:lyonite_framing>*64, <contenttweaker:matter_digitalization_fabrial>*4, <techreborn:machine_frame>*128, <extendedcrafting:material:32>*64],
    // 高级机械框架
    [<contenttweaker:starmetal_alloy_ingot>*64, <contenttweaker:brightsteel_alloy_framing>*64, <techreborn:machine_frame:1>*128, <extendedcrafting:storage:4>*64],
    // 超级机械外壳
    [<draconicevolution:reactor_part:3>*256, <contenttweaker:draconium_electromagnet>*16, <extendedcrafting:storage:4>*64, <contenttweaker:restless_steel_ingot>*16]
];

val bonusFluidInputs = [
    [<liquid:galactic_plasma>*1],
    [<liquid:galactic_plasma>*1],
    [<liquid:galactic_plasma>*1],
    [<liquid:galactic_plasma>*1]
];

val bonusOutputs = [
    [<techreborn:machine_frame>*2048],
    [<techreborn:machine_frame:1>*512],
    [<techreborn:machine_frame:2>*512],
    [<contenttweaker:highly_advanced_machine_casing>*128]
];

val bonusTimes = [
    800, 
    800, 
    800, 
    800];
val bonusEnergies = [
    80000000,
    80000000,
    80000000, 
    80000000
];

// ==================== 注册普通配方 ====================
for i in 0 to normalInputs.length {
    Sequenced_Assembler_Recipe_Builder(
        "recursive_fusion_core_recipe_" + i,
        MACHINE,
        "", // ItemTagName
        "", // FluidTagName
        normalInputs[i],
        normalFluidInputs[i],
        normalOutputs[i],
        [],
        normalTimes[i],
        normalEnergies[i]
    );
}

// ==================== 注册增产配方 ====================
for i in 0 to bonusInputs.length {
    Recipe_Builder_SK(
        "recursive_fusion_core_recipe_bonus_" + i,
        MACHINE,
        bonusInputs[i],
        bonusFluidInputs[i],
        bonusOutputs[i],
        [],
        bonusTimes[i],
        bonusEnergies[i],
        0
    );
}