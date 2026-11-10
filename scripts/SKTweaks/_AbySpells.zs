import mods.jei.JEI;
import mods.randomtweaker.jei.IJeiPanel;
import mods.randomtweaker.jei.IJeiUtils;
import crafttweaker.item.IIngredient;

var abyssalJei as IJeiPanel = JEI.createJei("mbc_aby_spells", "Necronomicon Spells");
abyssalJei.setModid("abyssalcraft");
abyssalJei.setIcon(<abyssalcraft:scroll:1>);
abyssalJei.setBackground(IJeiUtils.createBackground(150, 150)); 
abyssalJei.addRecipeCatalyst(<abyssalcraft:necronomicon>);
abyssalJei.addSlot(IJeiUtils.createItemSlot(67, 25, true));     // 槽位 1：上 (Top)
abyssalJei.addSlot(IJeiUtils.createItemSlot(23, 50, true));     // 槽位 2：左 (Left)
abyssalJei.addSlot(IJeiUtils.createItemSlot(111, 50, true));    // 槽位 3：右 (Right)
abyssalJei.addSlot(IJeiUtils.createItemSlot(67, 60, true));     // 槽位 4：中 (Center)
abyssalJei.addSlot(IJeiUtils.createItemSlot(45, 72, true));     // 槽位 5：左下 (Bottom-Left)
abyssalJei.addSlot(IJeiUtils.createItemSlot(89, 72, true));     // 槽位 6：右下 (Bottom-Right)
abyssalJei.addSlot(IJeiUtils.createItemSlot(67, 98, false));    // 槽位 7：输出 (Output)
abyssalJei.register();

var Spell_Inputs as IIngredient[][string] = {
    "ac.spell.entropy": [
        <minecraft:coal>, null, <abyssalcraft:cobblestone>, <abyssalcraft:scroll:1>, null, null
    ],
    "ac.spell.lifedrain": [
        <minecraft:apple>, null, null, <abyssalcraft:scroll:1>, null, null
    ],
    "ac.spell.mining": [
        <minecraft:wooden_pickaxe>, <minecraft:diamond_pickaxe>, <minecraft:stone_pickaxe>, <abyssalcraft:scroll:1>, <minecraft:golden_pickaxe>, <minecraft:iron_pickaxe>
    ],
    "ac.spell.graspofcthulhu": [
        <minecraft:fish>, null, null, <abyssalcraft:scroll:1>, null, null
    ],
    "ac.spell.invisibility": [
        <minecraft:glass_bottle>, null, null, <abyssalcraft:scroll:1>, null, null
    ],
    "ac.spell.detachment": [
        <minecraft:iron_ingot>, null, null, <abyssalcraft:scroll:1>, null, null
    ],
    "ac.spell.stealvigor": [
        <minecraft:beef>, null, null, <abyssalcraft:scroll:1>, null, null
    ],
    "ac.spell.sirenssong": [
        <minecraft:wheat>, null, null, <abyssalcraft:scroll:1>, null, null
    ],
    "ac.spell.undeathtodust": [
        <minecraft:bone>, null, null, <abyssalcraft:scroll:1>, null, null
    ],
    "ac.spell.oozeremoval": [
        <abyssalcraft:cloth>, null, null, <abyssalcraft:scroll:1>, null, null
    ],
    "ac.spell.teleporthostiles": [
        <minecraft:sugar>, null, null, <abyssalcraft:scroll:1>, null, null
    ],
    "ac.spell.floating": [
        <minecraft:feather>, null, <minecraft:feather>, <abyssalcraft:scroll:1>, null, null
    ],
    "ac.spell.teleportHome": [
        <minecraft:bed>, null, null, <abyssalcraft:scroll:1>, null, null
    ]
};
var Spell_Descriptions as string[string] = {
    "ac.spell.entropy": "Drains energy from the ground, reducing it to dust. Used to charge the Necronomicon and Transdimensional Cage.",
    "ac.spell.lifedrain": "Drains the life force of enemies to heal your wounds. Deals 5 damage and heals the caster for 5 health.",
    "ac.spell.mining": "Superheats the ground in a straight line, melting stone but leaving ores intact.",
    "ac.spell.graspofcthulhu": "Holds the target in place and deals continuous damage, but cannot reduce health below 1.",
    "ac.spell.invisibility": "Grants the caster or target invisibility for 5 minutes.",
    "ac.spell.detachment": "Randomly selects one piece of equipment or held item from the target and causes it to drop.",
    "ac.spell.stealvigor": "Steals the target's strength, weakening them while granting buffs to the caster.",
    "ac.spell.sirenssong": "Sings to the soul of a creature, causing it to join your side. (No effect on players)",
    "ac.spell.undeathtodust": "Instantly disintegrates an undead creature, leaving nothing behind.",
    "ac.spell.oozeremoval": "Dispels Shoggoth Ooze within a 3-block radius around the caster.",
    "ac.spell.teleporthostiles": "Sacrifices a baby animal to randomly teleport hostile mobs within 50 blocks away.",
    "ac.spell.floating": "Hold right-click to levitate and walk in the air like a feather.",
    "ac.spell.teleportHome": "Teleports you to your spawn point, regardless of where you are (including other dimensions)."
};
function RegisterAbyssalSpell(spellId as string, inputs as IIngredient[], desc as string) as void {
    val recipe = JEI.createJeiRecipe("mbc_aby_spells");
    for input in inputs {
        recipe.addInput(input);
    }
    recipe.setOutputs([<abyssalcraft:scroll:3>.withTag({Spell: spellId})]);
    recipe.build();
    val rawName = spellId.substring(9); 
    val displayName = rawName.substring(0, 1).toUpperCase() + rawName.substring(1);
    val spellItem = <abyssalcraft:scroll:3>.onlyWithTag({Spell: spellId});
    spellItem.addTooltip(format.gold("Use:"));
    spellItem.addTooltip(format.yellow(displayName));
    spellItem.addTooltip(format.yellow(desc));
}

for spellId, inputs in Spell_Inputs {
    val desc = Spell_Descriptions[spellId];
    RegisterAbyssalSpell(spellId, inputs, desc);
}