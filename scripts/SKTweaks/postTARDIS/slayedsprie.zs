#loader crafttweaker reloadable
import mods.modularmachinery.RecipeBuilder;
var SlayedSpire_1 = RecipeBuilder.newBuilder("SlayedSpire_1","slayed_spire",100);
SlayedSpire_1
  .addDimensionInput(610)
  // .addBiomeInput("tardis:telos")
  // .addBiomeInput("tardis:mountains")
  // .addBiomeInput("tardis:redlands")
  // .addBiomeInput("tardis:farmlands")
  // .addBiomeInput("tardis:telos")
  //
  .addFluidInput(<liquid:high_entropy_hyperdense_plasma>*20000)
  .addFluidInput(<liquid:inquiring_protodermis>*20000)
  .addFluidInput(<liquid:infinite_divine_wish>*1000)
  .addFluidInput(<liquid:infinite_insane_wish>*1000)
  .addFluidInput(<liquid:molten_defined>*144)
  .addFluidInput(<liquid:fractallite_halite>*144)
  .addFluidInput(<liquid:infinity>*144)
  .addFluidInput(<liquid:whisper_of_starvald_demelain>*1)
  //
  .addItemInput(<contenttweaker:time_beacon>*4)
  .addItemInput(<techreborn:machine_frame>*128)
  .addItemInput(<extendedcrafting:singularity_custom:654>*32)
  //
  .addItemOutput(<contenttweaker:tribody_fabrial>*64)
  .addItemOutput(<contenttweaker:bluefire_divine_ore>*64)
  .addItemOutput(<contenttweaker:unleashed_divine_ore>*64)
  //
  .setMaxThreads(1)
  .build();
//============================================================================================================
var SlayedSpire_2 = RecipeBuilder.newBuilder("SlayedSpire_2","slayed_spire",100);
SlayedSpire_2
  .addDimensionInput(610)
  // .addBiomeInput("tardis:telos")
  // .addBiomeInput("tardis:mountains")
  // .addBiomeInput("tardis:redlands")
  // .addBiomeInput("tardis:farmlands")
  // .addBiomeInput("tardis:telos")
  //
  .addFluidInput(<liquid:high_entropy_hyperdense_plasma>*20000)
  .addFluidInput(<liquid:inquiring_protodermis>*20000)
  .addFluidInput(<liquid:infinite_divine_wish>*1000)
  .addFluidInput(<liquid:infinite_insane_wish>*1000)
  .addFluidInput(<liquid:molten_defined>*144)
  .addFluidInput(<liquid:fractallite_halite>*144)
  .addFluidInput(<liquid:infinity>*144)
  .addFluidInput(<liquid:whisper_of_starvald_demelain>*1)
  //
  .addItemInput(<contenttweaker:time_beacon>*4)
  .addItemInput(<techreborn:creative_solar_panel>*1)
  .addItemInput(<openblocks:tank>.withTag({tank: {FluidName: "liquid_sunshine", Amount: 16000}})*16)
  //
  .addItemOutput(<techreborn:dynamiccell>.withTag({Fluid: {FluidName: "harmonic_fluid_lattice", Amount: 1000}})*64)
  //
  .setMaxThreads(1)
  .build();
//============================================================================================================
var SlayedSpire_3 = RecipeBuilder.newBuilder("SlayedSpire_3","slayed_spire",100);
SlayedSpire_3
  .addDimensionInput(610)
  // .addBiomeInput("tardis:telos")
  // .addBiomeInput("tardis:mountains")
  // .addBiomeInput("tardis:redlands")
  // .addBiomeInput("tardis:farmlands")
  // .addBiomeInput("tardis:telos")
  //
  .addFluidInput(<liquid:high_entropy_hyperdense_plasma>*20000)
  .addFluidInput(<liquid:inquiring_protodermis>*20000)
  .addFluidInput(<liquid:infinite_divine_wish>*1000)
  .addFluidInput(<liquid:infinite_insane_wish>*1000)
  .addFluidInput(<liquid:molten_defined>*144)
  .addFluidInput(<liquid:fractallite_halite>*144)
  .addFluidInput(<liquid:infinity>*144)
  .addFluidInput(<liquid:whisper_of_starvald_demelain>*1)
  //
  .addItemInput(<contenttweaker:time_beacon>*4)
  .addItemInput(<contenttweaker:pulsating_fluix>*128)
  .addItemInput(<contenttweaker:dense_neutronium_essence>*32)
  //
  .addItemOutput(<contenttweaker:temporal_linkage>*64)
  .addItemOutput(<contenttweaker:self_confined_neutrino_plasma>*64)
  //
  .setMaxThreads(1)
  .build();
//============================================================================================================
var SlayedSpire_4 = RecipeBuilder.newBuilder("SlayedSpire_4","slayed_spire",100);
SlayedSpire_4
  .addDimensionInput(610)
  // .addBiomeInput("tardis:telos")
  // .addBiomeInput("tardis:mountains")
  // .addBiomeInput("tardis:redlands")
  // .addBiomeInput("tardis:farmlands")
  // .addBiomeInput("tardis:telos")
  //
  .addFluidInput(<liquid:high_entropy_hyperdense_plasma>*20000)
  .addFluidInput(<liquid:inquiring_protodermis>*20000)
  .addFluidInput(<liquid:infinite_divine_wish>*1000)
  .addFluidInput(<liquid:infinite_insane_wish>*1000)
  .addFluidInput(<liquid:molten_defined>*144)
  .addFluidInput(<liquid:fractallite_halite>*144)
  .addFluidInput(<liquid:infinity>*144)
  .addFluidInput(<liquid:whisper_of_starvald_demelain>*1)
  //
  .addItemInput(<contenttweaker:time_beacon>*4)
  .addItemInput(<contenttweaker:white_hole>*64)
  .addItemInput(<openblocks:tank>.withTag({tank: {FluidName: "liquidantimatter", Amount: 16000}})*16)
  //
  .addItemOutput(<contenttweaker:covetous_incubator>*64)
  //
  .setMaxThreads(1)
  .build();