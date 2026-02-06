#############################################################
# R E S E T    F O R   C H E C K I N G
#############################################################
scoreboard players set @s VampireAbility1Enabled 0
scoreboard players set @s VampireAbility2Enabled 0
scoreboard players set @s VampireAbility3Enabled 0
#############################################################
# C H E C K   I F   S H O U L D   B E   E N A B L E D
#############################################################

execute as @s[scores={Blood=100..,VampireAbility1Cooldown=0}] run scoreboard players set @s VampireAbility1Enabled 1
execute as @s[scores={Blood=400..,VampireAbility2Cooldown=0}] run scoreboard players set @s VampireAbility2Enabled 1
execute as @s[scores={Blood=700..,VampireAbility3Cooldown=0}] run scoreboard players set @s VampireAbility3Enabled 1

execute as @s[scores={Blood=0..332},nbt=!{Inventory:[{Slot:2b,id:"minecraft:wooden_sword",tag:{Tags:["vampire"]}}]}] run item replace entity @s hotbar.2 with wooden_sword{Unbreakable:1b,Tags:["vampire"],display:{Name:'[{"text":"Stick","italic":true}]'},HideFlags:4}
execute as @s[scores={Blood=333..665},nbt=!{Inventory:[{Slot:2b,id:"minecraft:stone_sword",tag:{Tags:["vampire"]}}]}] run item replace entity @s hotbar.2 with stone_sword{Unbreakable:1b,Tags:["vampire"],display:{Name:'[{"text":"Stone Stabber","italic":true}]'},HideFlags:4}
execute as @s[scores={Blood=666..},nbt=!{Inventory:[{Slot:2b,id:"minecraft:iron_sword",tag:{Tags:["vampire"]}}]}] run item replace entity @s hotbar.2 with iron_sword{Unbreakable:1b,Tags:["vampire"],display:{Name:'[{"text":"Iron Blade","italic":true}]'},HideFlags:4}

execute as @s[scores={VampireAbility1Enabled=1},nbt=!{Inventory:[{Slot:4b,id:"minecraft:splash_potion",tag:{Tags:["vampire"]}}]}] run item replace entity @s hotbar.4 with splash_potion{Tags:["vampire"],CustomPotionColor:5936905,display:{Name:'["",{"text":"Asymptomatic","italic":false}]',Lore:['["",{"text":"Highlight any Plagued mobs in sight.","italic":false}]']},HideFlags:4}
execute as @s[scores={VampireAbility2Enabled=1},nbt=!{Inventory:[{Slot:5b,id:"minecraft:splash_potion",tag:{Tags:["vampire"]}}]}] run item replace entity @s hotbar.5 with splash_potion{Tags:["vampire"],CustomPotionColor:3895552,display:{Name:'["",{"text":"Contagion","italic":false}]',Lore:['["",{"text":"Increase spread range for several seconds.","italic":false}]']},HideFlags:4}
execute as @s[scores={VampireAbility3Enabled=1},nbt=!{Inventory:[{Slot:6b,id:"minecraft:splash_potion",tag:{Tags:["vampire"]}}]}] run item replace entity @s hotbar.6 with splash_potion{Tags:["vampire"],CustomPotionColor:2180096,display:{Name:'["",{"text":"Burning Fever","italic":false}]',Lore:['["",{"text":"Any mobs with the Plague will begin to feel it\'s effects far more severely and right away.","italic":false}]']},HideFlags:4}
execute as @s[scores={VampireKingdex=1..},nbt=!{Inventory:[{Slot:7b,id:"minecraft:lingering_potion",tag:{Tags:["vampire"]}}]}] unless entity @s[scores={VampireUsedUltimate=1}] run item replace entity @s hotbar.7 with lingering_potion{Tags:["vampire"],CustomPotionColor:1844992,display:{Name:'["",{"text":"New Variant","italic":false}]',Lore:['["",{"text":"Passive now spreads the \\"Black Death\\".","italic":false}]']},HideFlags:4}


#############################################################
# D I S A B L E D
#############################################################

execute as @s[scores={VampireAbility1Enabled=0},nbt=!{Inventory:[{Slot:4b,id:"minecraft:glass_bottle",tag:{Tags:["vampire"]}}]}] run item replace entity @s hotbar.4 with glass_bottle{Tags:["vampire"],CustomPotionColor:5936905,display:{Name:'["",{"text":"Asymptomatic","italic":false}]',Lore:['["",{"text":"Blood level required: 100. Cooldown: 2 minutes.","italic":false}]']},HideFlags:4}
execute as @s[scores={VampireAbility2Enabled=0},nbt=!{Inventory:[{Slot:5b,id:"minecraft:glass_bottle",tag:{Tags:["vampire"]}}]}] run item replace entity @s hotbar.5 with glass_bottle{Tags:["vampire"],CustomPotionColor:3895552,display:{Name:'["",{"text":"Contagion","italic":false}]',Lore:['["",{"text":"Blood level required: 400. Cooldown: 20 minutes.","italic":false}]']},HideFlags:4}
execute as @s[scores={VampireAbility3Enabled=0},nbt=!{Inventory:[{Slot:6b,id:"minecraft:glass_bottle",tag:{Tags:["vampire"]}}]}] run item replace entity @s hotbar.6 with glass_bottle{Tags:["vampire"],CustomPotionColor:2180096,display:{Name:'["",{"text":"Burning Fever","italic":false}]',Lore:['["",{"text":"Blood level required: 700. Cooldown: 30 minutes.","italic":false}]']},HideFlags:4}
execute as @s[scores={VampireKingdex=0},nbt=!{Inventory:[{Slot:7b,id:"minecraft:glass_bottle",tag:{Tags:["vampire"]}}]}] run item replace entity @s hotbar.7 with glass_bottle{Tags:["vampire"],CustomPotionColor:1844992,display:{Name:'["",{"text":"New Variant","italic":false}]',Lore:['["",{"text":"Blood level required: 1,000. One time use.","italic":false}]']},HideFlags:4}
execute as @s[scores={VampireKingdex=1..},nbt=!{Inventory:[{Slot:7b,id:"minecraft:glass_bottle",tag:{Tags:["vampire"]}}]}] unless entity @s[scores={VampireUsedUltimate=0}] run item replace entity @s hotbar.7 with glass_bottle{Tags:["vampire"],CustomPotionColor:1844992,display:{Name:'["",{"text":"New Variant","italic":false}]',Lore:['["",{"text":"Blood level required: 1,000. One time use.","italic":false}]']},HideFlags:4}

