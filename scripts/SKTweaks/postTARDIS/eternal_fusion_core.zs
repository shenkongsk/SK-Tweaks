#loader crafttweaker reloadable
import mods.ctutils.utils.Math;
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
import crafttweaker.event.IBlockEvent;
import crafttweaker.world.IWorld;
import mods.modularmachinery.RecipeAdapterBuilder;
import mods.modularmachinery.RecipeModifierBuilder;
import crafttweaker.item.IItemStack;
import crafttweaker.item.IIngredient;
import crafttweaker.liquid.ILiquidStack;
import crafttweaker.world.IExplosion;
import crafttweaker.data.IData;
import crafttweaker.world.IFacing;
import mods.modularmachinery.MachineTickEvent;
/*
/setblock ~ ~-1 ~ draconicevolution:reactor_core 0 replace 
    {BCManagedData:
        {reactorState:0,reactableFuel:136052.7353,explosionCountdown:1,temperature:100000.0,maxSaturation:0,maxShieldCharge:1000000,shieldCharge:100000000}
    }
半径15
world.setBlockState(<blockstate:draconicevolution:reactor_core>,
{BCManagedData: {reactorState: 2 as byte, reactableFuel: 10000.0,temperature:100000.0,shieldCharge: 100000000,maxShieldCharge: 100000000}},pos1);
中心在控制器x=0 y=0 z=27位置

直径计算公式：
    D = max(0.5,2*((F/1296pi)*(1+T/1000))^(1/3))
其中：
    D为直径（格）
    F为总燃料数（在这里就是reactableFuel）
    T为温度
    （都是双浮点）
温度视觉效果：
        20          深蓝 / 近黑（极冷）
        500         暗紫色（冷）
        1000		紫红（低温）
        2000		红橙（预热）
        3000	    橙黄（中温）
        5000		亮黄（高温）
        7000		白（极高）
        9000		白炽（过曝）
        >10000		纯白闪烁（熔毁）
*/
val MACHINE = "eternal_fusion_core";
MachineModifier.setMaxThreads(MACHINE,0);
MachineModifier.addCoreThread(MACHINE, FactoryRecipeThread.createCoreThread("能量核心控制"));

var EternalFusion_CoreStart = RecipeBuilder.newBuilder("core_activation",MACHINE,1600);
EternalFusion_CoreStart
    .addItemInput(<contenttweaker:eye_of_harmony_power_unit_hypercharged>)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
        //检测是否已经展开
        val ctrl = event.controller;
        val world = ctrl.world;
        val targetPos = ctrl.pos.getOffset(ctrl.facing.opposite, 27); //控制器x=0 y=0 z=27位置
        val blockState = world.getBlockState(targetPos);
        val blockId = blockState.block.definition.id;
        if(blockId == "draconicevolution:reactor_core"){
            event.setFailed("能量核心已经展开！");
            return;
        }
    })
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        // 展开能量核心
        val ctrl = event.controller;
        val world = ctrl.world;
        val targetPos = ctrl.pos.getOffset(ctrl.facing.opposite, 27); //控制器x=0 y=0 z=27位置
        world.setBlockState(<blockstate:minecraft:air>, targetPos);
        world.setBlockState(
            <blockstate:draconicevolution:reactor_core>,
            {BCManagedData:
                {
                    reactorState:0,
                    reactableFuel:136052.7353,
                    explosionCountdown:1,
                    temperature:100000.0,
                    maxSaturation:0,
                    maxShieldCharge:1000000,
                    shieldCharge:100000000
                }
            },
            targetPos
        );
        var data = ctrl.customData;
        // var CoreState = (isNull(data.memberGet("CoreState")) ? "§4关闭" : data.memberGet("CoreState")) as string;
        var CoreState = Get_CustomData_string(data,"CoreState","§4○ 关闭");
        CoreState = "§a● 激活";
        data = data + {
            "CoreState" : CoreState,
            "CoreStablility" : 100
        };
        ctrl.customData = data;
    })
    .setThreadName("能量核心控制")
    .addRecipeTooltip("§b输入§e和谐之眼能量单元§7-§6§l超充能","§b展开§e能量核心§r")
    .addItemOutput(<contenttweaker:eye_of_harmony_power_unit>)
    .setParallelized(false)
    .build();

//========================================GUI=========================================
MMEvents.onControllerGUIRender(MACHINE, function(event as ControllerGUIRenderEvent) {
    val ctrl = event.controller;
    if (isNull(ctrl)) return;
    val data = ctrl.customData;

    var CoreState = Get_CustomData_string(data,"CoreState","§4○ 关闭");
    var CoreStablility = Get_CustomData_int(data,"CoreStablility",100);
    if (CoreStablility > 100) CoreStablility = 100;
    if (CoreStablility < 0) CoreStablility = 0;
    var extra = event.extraInfo;
    if (isNull(extra)) extra = [] as string[];

    extra += "§3║§6✦§b §6永恒聚合核心";
    extra += "§3║§b▸ 能量核心：" + CoreState;
    if CoreState == "§a● 激活" {
        extra += "§3║§b▸ 能量核心状态："+Get_Core_State(CoreStablility);
    }

    event.extraInfo = extra;
});
// 小幅提升稳定性
var EternalFusion_CoreStablizer_1 = RecipeBuilder.newBuilder("core_stabilizer_1",MACHINE,100);
EternalFusion_CoreStablizer_1
    .addItemInput(<ae2enhanced:conformal_invariant_charge>).setChance(0.0)
    .addItemInput(<contenttweaker:plate_clump_fractal>*1).setChance(0.1)
    .addRecipeTooltip("§e稳定能量核心","小幅提升能量核心的稳定性")
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        if(Get_CustomData_string(data,"CoreState","§4○ 关闭") != "§a● 激活"){
            event.setFailed("能量核心未激活！");
            return;
        }
        var CoreStablility = Get_CustomData_int(data,"CoreStablility",100);
        if ((CoreStablility+1) > 100) {
            event.setFailed("能量核心已经达到最大稳定性！");
        }
    })
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        var data = ctrl.customData;
        var CoreStablility = Get_CustomData_int(data,"CoreStablility",100);
        data = data + {
            "CoreStablility" : CoreStablility + 1
        };
        ctrl.customData = data;
    })
    .setParallelized(false)
    .setThreadName("能量核心控制")
    .build();
//========================================GUI=========================================
function Get_Core_State(CoreStablility as int) as string{
    if(CoreStablility > 90){
        return "§a稳定";
    }else if(CoreStablility > 60){
        return "§b良好";
    }else if(CoreStablility > 30){
        return "§6不稳定";
    }else if(CoreStablility > 10){
        return "§c危险";
    }else if (CoreStablility > 1){
        return "§c§l极限";
    }else{
        return "§4§l崩溃";
    }
}
// 处理爆炸
MMEvents.onMachinePostTick(MACHINE, function(event as MachineTickEvent) {
    val ctrl = event.controller;
    if (isNull(ctrl)) return;
    val data = ctrl.customData;
    if (isNull(data)) return;

    val CoreState = Get_CustomData_string(data, "CoreState", "§4○ 关闭");
    if (CoreState != "§a● 激活") return;

    val world = ctrl.world;
    if (world.remote) return;

    var CoreStablility = Get_CustomData_int(data, "CoreStablility", 100);
    if (CoreStablility > 100) CoreStablility = 100;
    if (CoreStablility < 0) CoreStablility = 0;

    // ============ 崩溃处理 ============
    if (CoreStablility < 1) {
        val targetPos = ctrl.pos.getOffset(ctrl.facing.opposite, 27);
        world.setBlockState(
            <blockstate:draconicevolution:reactor_core>,
            {BCManagedData:
                {
                    reactorState: 6,
                    reactableFuel: 10000,
                    explosionCountdown: 1,                 // 会被游戏覆盖为约 2400
                    temperature: 10000.0,
                    maxSaturation: 0,
                    maxShieldCharge: 1000000,
                    shieldCharge: 0.0
                }
            },
            targetPos
        );
        // world.setBlockState(<blockstate:minecraft:air>, targetPos);
        world.performExplosion(null, targetPos.x, targetPos.y, targetPos.z, 128.0, true, true);
        world.performExplosion(null, targetPos.x, targetPos.y, targetPos.z, 64.0, true, true);
        world.performExplosion(null, targetPos.x, targetPos.y, targetPos.z, 32.0, true, true);
        world.performExplosion(null, targetPos.x, targetPos.y, targetPos.z, 16.0, true, true);
        data.memberSet("CoreState", "§4○ 关闭" as IData);
        ctrl.customData = data;
        return;
    }else{
        // ============ 稳定性衰减：每 200 tick 判定一次 ============
        if ((ctrl.ticksExisted + 1) % 200 == 0) {
            if (Math.random() < 0.1) {
                if (Math.random() < 0.6){
                    CoreStablility -= 1;
                }else{
                    CoreStablility -= 3;
                }
                data.memberSet("CoreStablility", CoreStablility as IData);
                ctrl.customData = data;
            }
        }
    }
});