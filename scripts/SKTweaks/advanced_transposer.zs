#loader crafttweaker reloadable
#priority 1
import mods.modularmachinery.RecipeBuilder;
import mods.modularmachinery.IMachineController;
import crafttweaker.item.IItemStack;
import crafttweaker.liquid.ILiquidStack;
import crafttweaker.data.IData;
import native.net.minecraftforge.fluids.FluidRegistry;
import native.net.minecraftforge.fluids.Fluid;
import native.crafttweaker.api.minecraft.CraftTweakerMC;

val MACHINE = "advanced_transposer";
val fluidMap = FluidRegistry.getRegisteredFluids();

for fluidKey, fluid in fluidMap {
    val fluidName = fluid.getName();
    val nativeFS = FluidRegistry.getFluidStack(fluidName, 1000);
    if (isNull(nativeFS)) continue;
    val fluidStack1000 = CraftTweakerMC.getILiquidStack(nativeFS) as ILiquidStack;
    if (isNull(fluidStack1000)) continue;
    
    val nativeFS16 = FluidRegistry.getFluidStack(fluidName, 16000);
    var fluidStack16000 as ILiquidStack = null;
    if (!isNull(nativeFS16)) {
        fluidStack16000 = CraftTweakerMC.getILiquidStack(nativeFS16) as ILiquidStack;
    }

    // ============ 正向：1. 桶装（forge:bucketfilled, 1000 mB） ============
    val bucketStack = <forge:bucketfilled>.withTag({
        "FluidName": fluidName,
        "Amount": 1000
    } as IData);
    if (!isNull(bucketStack)) {
        RecipeBuilder.newBuilder("bucket_fill_" + fluidKey.replace(":", "_"), MACHINE, 2)
            .addItemInput(<minecraft:bucket>)
            .addFluidInput(fluidStack1000)
            .addItemOutput(bucketStack)
            .build();
    }

    // ============ 正向：2. 蓄水槽（openblocks:tank, 16000 mB） ============
    val tankStack = <openblocks:tank>.withTag({
        "tank": {
            "FluidName": fluidName,
            "Amount": 16000
        }
    } as IData);
    if (!isNull(tankStack)) {
        RecipeBuilder.newBuilder("tank_fill_" + fluidKey.replace(":", "_"), MACHINE, 2)
            .addItemInput(<openblocks:tank>)
            .addFluidInput(fluidStack16000)
            .addItemOutput(tankStack)
            .build();
    }
    // ============ 正向：3. 流体单元（techreborn:dynamiccell, 1000 mB） ============
    val cellStack = <techreborn:dynamiccell>.withTag({
        "Fluid": {
            "FluidName": fluidName,
            "Amount": 1000
        }
    } as IData);
    if (!isNull(cellStack)) {
        RecipeBuilder.newBuilder("cell_fill_" + fluidKey.replace(":", "_"), MACHINE, 2)
            .addItemInput(<techreborn:dynamiccell>)
            .addFluidInput(fluidStack1000)
            .addItemOutput(cellStack)
            .build();
    }
    // ============ 反向：1. 桶装倒出（满桶 -> 空桶 + 流体 1000 mB） ============
    if (!isNull(bucketStack)) {
        RecipeBuilder.newBuilder("bucket_empty_" + fluidKey.replace(":", "_"), MACHINE, 2)
            .addItemInput(bucketStack)
            .addItemOutput(<minecraft:bucket>)
            .addFluidOutput(fluidStack1000)
            .build();
    }
    // ============ 反向：2. 蓄水槽倒出 ============
    if (!isNull(tankStack)) {
        RecipeBuilder.newBuilder("tank_empty_" + fluidKey.replace(":", "_"), MACHINE, 2)
            .addItemInput(tankStack)
            .addItemOutput(<openblocks:tank>)
            .addFluidOutput(fluidStack16000)
            .build();
    }
    // ============ 反向：3. 流体单元倒出 ============
    if (!isNull(cellStack)) {
        RecipeBuilder.newBuilder("cell_empty_" + fluidKey.replace(":", "_"), MACHINE, 2)
            .addItemInput(cellStack)
            .addItemOutput(<techreborn:dynamiccell>)
            .addFluidOutput(fluidStack1000)
            .build();
    }
}