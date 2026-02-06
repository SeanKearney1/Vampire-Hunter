#############################################################
# E N A B L E D
#############################################################
execute as @a[scores={SpiritMode=0},team=Vampire,nbt=!{Inventory:[{Slot:0b,id:"minecraft:written_book",tag:{Tags:["vampire"]}}]}] run function vampire:game_manager/books/vampire_class_book

execute as @a[scores={SpiritMode=0},team=Vampire,nbt=!{Inventory:[{Slot:1b,id:"minecraft:experience_bottle",tag:{Tags:["vampire"]}}]}] run item replace entity @s hotbar.1 with experience_bottle{Unbreakable:1b,Tags:["vampire"],display:{Name:'[{"text":"Toggle Speed/Jump","italic":true}]'},HideFlags:4}
#execute as @a[team=Vampire,nbt=!{Inventory:[{Slot:1b,id:"minecraft:ghast_tear",tag:{Tags:["vampire"]}}]}] run item replace entity @s hotbar.1 with ghast_tear{Unbreakable:1b,Tags:["vampire"],display:{Name:'[{"text":"Fang","italic":true}]'},HideFlags:4}
# Sword moved to individual classes.
execute as @a[scores={SpiritMode=0},team=Vampire,nbt=!{Inventory:[{Slot:3b,id:"minecraft:shears",tag:{Tags:["vampire"]}}]}] run item replace entity @s hotbar.3 with shears{Unbreakable:1b,Tags:["vampire"],display:{Name:'[{"text":"Claws","italic":true}]'},HideFlags:4}
execute as @a[scores={SpiritMode=0},team=Vampire,nbt=!{Inventory:[{Slot:102b,id:"minecraft:elytra",tag:{Tags:["vampire"]}}]}] unless entity @s[scores={VampireClass=2}] run item replace entity @s armor.chest with elytra{Unbreakable:1b,Tags:["vampire"],display:{Name:'[{"text":"Wings","italic":true}]'},HideFlags:4}


execute as @a[scores={SpiritMode=0},team=Vampire,nbt=!{Inventory:[{Slot:35b,id:"minecraft:potion",tag:{Tags:["vampiricPotion"]}}]}] run item replace entity @s container.35 with potion{custom_potion_effects:[{id:"minecraft:invisibility",amplifier:5b,duration:200,show_particles:0b}],Tags:["vampiricPotion"],CustomPotionColor:16711680,display:{Name:'["",{"text":"Vampiric Potion","italic":true}]',Lore:['["",{"text":"Become a creature of the night.","italic":false}]']},HideFlags:4}


# Empty Slot
execute as @a[scores={SpiritMode=0},team=Vampire] run item replace entity @s hotbar.8 with air

#give @a potion{CustomPotionEffects:[{Id:1,Amplifier:4b,Duration:9600,ShowParticles:1b},{Id:8,Amplifier:4b,Duration:9600,ShowParticles:1b},{Id:5,Amplifier:0b,Duration:9600,ShowParticles:1b},{Id:16,Amplifier:0b,Duration:9600,ShowParticles:1b},{Id:10,Amplifier:1b,Duration:9600,ShowParticles:1b}],CustomPotionColor:0,display:{Name:'["",{"text":"Potion of Vampiric Strength","color":"dark_purple","italic":true}]',Lore:['["",{"text":"Gain the strengths and weaknesses of a vampire.","italic":false}]']}}

execute as @a[scores={SpiritMode=0},team=Vampire] run item replace entity @s armor.head with air
execute as @a[scores={SpiritMode=0},team=Vampire] run item replace entity @s armor.legs with air
execute as @a[scores={SpiritMode=0},team=Vampire] run item replace entity @s armor.feet with air
#############################################################
# D I S A B L E D
#############################################################