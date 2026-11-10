#loader crafttweaker reloadable
#loader contenttweaker

import mods.contenttweaker.VanillaFactory;
import mods.contenttweaker.Item;
import mods.contenttweaker.IItemRightClick;
import mods.contenttweaker.Commands;
import mods.contenttweaker.Fluid;
import mods.contenttweaker.Color;
import mods.contenttweaker.Block;
import mods.contenttweaker.MaterialSystem;
import mods.contenttweaker.MaterialBuilder;
import mods.contenttweaker.IItemStackSupplier;
import crafttweaker.item.IItemStack;
import mods.contenttweaker.CreativeTab;
import mods.modularmachinery.StatedMachineComponentBuilder;




// 创造模式标签
// static SKT as CreativeTab = VanillaFactory.createCreativeTab("§dSKTweaks", <minecraft:nether_star>);
// SKT.register();
static SKT as CreativeTab = VanillaFactory.createCreativeTab(
    "SKT",<item:contenttweaker:eternal_glory>
);
SKT.register();
function simple_register_item(
    name as string
) {
    var item = VanillaFactory.createItem(name);
    item.maxStackSize = 64;
    item.beaconPayment = false;
    item.creativeTab = <creativetab:SKT>;
    item.register();
}
function simple_register_item_single(
    name as string
) {
    var item = VanillaFactory.createItem(name);
    item.maxStackSize = 1;      // ← 堆叠 1
    item.beaconPayment = false;
    item.creativeTab = <creativetab:SKT>;
    item.register();
}
val ItemList = [
    "eezo_ore",
    "refined_eezo",
    "eezo_energy_unit",
    "etherium_plate",
    "eternal_glory",
    "unleashed_star_ingot",
    "defined_egg",
    "balanced_ingot",
    "harmonic_crystal",
    "taint_crystal",
    "harmonic_ingot",
    "taint_ingot",
    "binding_taint_ingot",
    "ingot_of_harmony",
    "eye_of_harmony_power_unit_hypercharged",
    "destined_ingot",
    "aerial_automaton",
    "triune_homunculus",
    "paradoxical_star",
    "eternal_piece",// 永恒碎片
    "hyperdense_matter",    // 超致密物质
    "everfree_steel_ingot",       // 永恒自由钢锭
    "fractal_containment_vessel", // 分形束缚容器
    "solid_time",    // 凝固时间
    "negentropy_dimensional_fractal_minus_first_order",// 逆熵维度分形 壹
    "negentropy_dimensional_fractal_minus_second_order",
    "negentropy_dimensional_fractal_minus_third_order",
    "negentropy_dimensional_fractal_minus_fourth_order", 
    "negentropy_dimensional_fractal_minus_fifth_order",
    "zero_point_fractal",    // 零点分形
    "cryotheum_myrmex_coolant_cell", // 极寒恐蚁冷却单元
    "naquadriah_ingot",  //高能硅岩金属
    "exotic_dross",   // 异域残渣
    "alfheim_ingot",   // 亚尔夫海姆锭
    "hyperdimensional_component",   // 超维度组件
    "hyper_dense_dirt",   // 超致密泥土
    "dream_energy_link_card", // 梦之能量连接卡
    "everloving_rune",// 永爱符文
    "all_might_rune",    // 欧尔麦特符文
    "saligia",// 原罪
    "everloving_matirx", // 永爱矩阵
    "shadow_crystal", // 暗影水晶
    "purecrystal",   // 纯净水晶
    "helicopter_alloy_ingot", // 耐摔合金锭
    "cleansed_harmonic_element", // 净化和谐元素
    "harmonic_star", // 和谐之星
    "cursed_taint_element", // 诅咒腐化元素
    "taint_star", // 腐化之星
    "module_dyson_discharge",    // 戴森释能模块
    "seventh_one", // 七皇之剑
    "whisper_tuner", // 低语调谐器
    "alfheim_rift_scanner", // 亚尔夫海姆裂隙扫描器
    "turbid_eezo_dust",   // 混浊零素尘
    "impure_eezo_ash",     // 含杂零素尘
    "eezo_filter_cake",      // 零素滤饼
    "eezo_crystal",         // 零素水晶
    "eezo_cluster",         // 零素簇
    "zero_ash_echo",        // 零烬回响
    "zero_bloom_dust",      // 零华微尘
    "bottled_lightening"    // 瓶装闪电
];
for i in 0 to ItemList.length {
    simple_register_item(ItemList[i]);
}
val ItemList_Single = [
    "shield_breaker"
];
for i in 0 to ItemList_Single.length {
    simple_register_item_single(ItemList_Single[i]);
}
// function simple_register_block(
//     name as string,
//     istransparent as bool,
//     isbeacon as bool,
//     iswitherProof as bool,
//     BlockHardness as float,
//     BlockLayer as string
// ) {
//     var block = VanillaFactory.createBlock(name, <blockmaterial:iron>);
//     block.blockHardness = BlockHardness;
//     block.blockResistance = 5.0;
//     block.beaconBase = isbeacon;
//     block.toolClass = "pickaxe";
//     block.toolLevel = 2;
//     block.blockSoundType = <soundtype:metal>;
//     block.slipperiness = 0.6;
//     block.creativeTab = <creativetab:SKT>;
//     block.translucent = istransparent;
//     block.witherProof = iswitherProof;
//     block.blockLayer = BlockLayer;
//     block.register();
// }
function simple_register_block(
    name as string,
    istransparent as bool,
    isbeacon as bool,
    iswitherProof as bool,
    BlockHardness as float,
    BlockLayer as string
) {
    var block = VanillaFactory.createBlock(name, <blockmaterial:iron>);
    block.blockHardness = BlockHardness;
    block.blockResistance = 5.0;
    block.beaconBase = isbeacon;
    block.toolClass = "pickaxe";
    block.toolLevel = 2;
    block.blockSoundType = <soundtype:metal>;
    block.slipperiness = 0.6;
    block.creativeTab = <creativetab:SKT>;
    block.witherProof = iswitherProof;
    if (!isNull(BlockLayer)){
        if (istransparent) {
            block.blockLayer = "CUTOUT_MIPPED"; 
            block.translucent = true;
            block.fullBlock = false; 
            block.lightOpacity = 0; 
        } else {
            block.blockLayer = "SOLID";
            block.translucent = false;
            block.fullBlock = true;
        }
    }else{
        block.blockLayer = BlockLayer;
    }

    block.register();
}
// 七结局核心
simple_register_block("core_astral",true,true,true,9.0,"CUTOUT_MIPPED");
simple_register_block("core_avartia",false,true,true,9.0,"SOLID");
simple_register_block("core_blackhole",false,true,true,9.0,"SOLID");
simple_register_block("core_cosmos",false,true,true,9.0,"SOLID");
simple_register_block("core_dark",false,true,true,9.0,"SOLID");
simple_register_block("core_pure",true,true,true,9.0,"TRANSLUCENT");
simple_register_block("core_eternal",false,true,true,9.0,"SOLID");
// 零点空间核心
simple_register_block("zero_point_spatial_core",false,false,true,15.0,"SOLID");
// 至上力共鸣核心
simple_register_block("one_power_resonate_core",false,false,true,15.0,"SOLID");
// 束缚共鸣核心
simple_register_block("binding_resonate_core",false,false,true,15.0,"SOLID");
// 束缚恒星外壳
simple_register_block("leashed_star_casing",false,false,true,10.0,"SOLID");
// 束缚恒星导管
simple_register_block("leashed_star_conduit",false,false,true,10.0,"SOLID");
// 暗物质框架
simple_register_block("dark_matter_frame",false,false,true,20.0,"SOLID");
// 平衡机械导管
simple_register_block("balanced_machine_conduit",false,false,true,20.0,"SOLID");
// 平衡机械框架
simple_register_block("balanced_machine_frame",false,false,true,20.0,"SOLID");
// 强化零素外壳
simple_register_block("reinforced_eezo_casing",false,false,true,40.0,"SOLID");
// 超维度机械外壳
simple_register_block("hyperdimensional_casing",false,false,true,40.0,"SOLID");
// 超维度竖梁
simple_register_block("hyperdimensional_beam",false,false,true,40.0,"SOLID");
// 扭曲控制组件
simple_register_block("twisting_control_component",false,false,true,40.0,"SOLID");
// 异域能量组件
simple_register_block("exotic_energy_component",false,false,true,40.0,"SOLID");
// 悖论机械外壳
simple_register_block("paradoxical_machine_casing",false,false,true,30.0,"SOLID");


StatedMachineComponentBuilder.newBuilder("my_machine_casing")
    .build();
function registeGlass(name as string) as void{
    val glass as Block = VanillaFactory.createBlock(name + "_glass", <blockmaterial:iron>);
    glass.fullBlock = false;
    glass.blockLayer="TRANSLUCENT";
    glass.setLightOpacity(0);
    glass.translucent = true;
    glass.setLightValue(15);
    glass.setBlockHardness(7.5);
    glass.setBlockResistance(100.0);
    glass.setToolClass("pickaxe");
    glass.setToolLevel(3);
    glass.setBlockSoundType(<soundtype:metal>);
    glass.register();
}
// 苍穹玻璃
registeGlass("skaia");


