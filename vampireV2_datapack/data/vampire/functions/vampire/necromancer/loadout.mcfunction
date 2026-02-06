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

execute as @s[nbt=!{Inventory:[{Slot:2b,id:"minecraft:wooden_sword",tag:{Tags:["vampire"]}}]}] run item replace entity @s hotbar.2 with wooden_sword{Unbreakable:1b,Tags:["vampire"],display:{Name:'[{"text":"Stick","italic":true}]'},HideFlags:4}
execute as @s[scores={VampireAbility1Enabled=1},nbt=!{Inventory:[{Slot:4b,id:"minecraft:splash_potion",tag:{Tags:["vampire"]}}]}] run item replace entity @s hotbar.4 with splash_potion{Tags:["vampire"],CustomPotionColor:11645361,display:{Name:'["",{"text":"Phantom Patrol","italic":false}]',Lore:['["",{"text":"Summons a group of large phantoms. Phantom size decreases and group size increases with blood level.","italic":false}]']},HideFlags:4}
execute as @s[scores={VampireAbility2Enabled=1},nbt=!{Inventory:[{Slot:5b,id:"minecraft:splash_potion",tag:{Tags:["vampire"]}}]}] run item replace entity @s hotbar.5 with splash_potion{Tags:["vampire"],CustomPotionColor:9408399,display:{Name:'["",{"text":"Skeleton Patrol","italic":false}]',Lore:['["",{"text":"Summons a group of skeletons with various weapons and armor which improve with blood level.","italic":false}]']},HideFlags:4}
execute as @s[scores={VampireAbility3Enabled=1},nbt=!{Inventory:[{Slot:6b,id:"minecraft:splash_potion",tag:{Tags:["vampire"]}}]}] run item replace entity @s hotbar.6 with splash_potion{Tags:["vampire"],CustomPotionColor:4342338,display:{Name:'["",{"text":"Undead Uprising","italic":false}]',Lore:['["",{"text":"Number of undead mobs will increase and be alerted to any nearby humans.","italic":false}]']},HideFlags:4}
execute as @s[scores={VampireKingdex=1..},nbt=!{Inventory:[{Slot:7b,id:"minecraft:lingering_potion",tag:{Tags:["vampire"]}}]}] unless entity @s[scores={VampireUsedUltimate=1}] run item replace entity @s hotbar.7 with lingering_potion{Tags:["vampire"],CustomPotionColor:1710618,display:{Name:'["",{"text":"Goliath","italic":false}]',Lore:['["",{"text":"Summons a giant zombie with a several second warning.","italic":false}]']},HideFlags:4}


#############################################################
# D I S A B L E D
#############################################################

execute as @s[scores={VampireAbility1Enabled=0},nbt=!{Inventory:[{Slot:4b,id:"minecraft:glass_bottle",tag:{Tags:["vampire"]}}]}] run item replace entity @s hotbar.4 with glass_bottle{Tags:["vampire"],CustomPotionColor:11645361,display:{Name:'["",{"text":"Phantom Patrol","italic":false}]',Lore:['["",{"text":"Blood level required: 100. Cooldown: 3 minutes.","italic":false}]']},HideFlags:4}
execute as @s[scores={VampireAbility2Enabled=0},nbt=!{Inventory:[{Slot:5b,id:"minecraft:glass_bottle",tag:{Tags:["vampire"]}}]}] run item replace entity @s hotbar.5 with glass_bottle{Tags:["vampire"],CustomPotionColor:11645361,display:{Name:'["",{"text":"Skeleton Patrol","italic":false}]',Lore:['["",{"text":"Blood level required: 400.  Cooldown: 6 minutes.","italic":false}]']},HideFlags:4}
execute as @s[scores={VampireAbility3Enabled=0},nbt=!{Inventory:[{Slot:6b,id:"minecraft:glass_bottle",tag:{Tags:["vampire"]}}]}] run item replace entity @s hotbar.6 with glass_bottle{Tags:["vampire"],CustomPotionColor:11645361,display:{Name:'["",{"text":"Undead Uprising","italic":false}]',Lore:['["",{"text":"Blood level required: 700.  Cooldown: 20 minutes.","italic":false}]']},HideFlags:4}
execute as @s[scores={VampireKingdex=0},nbt=!{Inventory:[{Slot:7b,id:"minecraft:glass_bottle",tag:{Tags:["vampire"]}}]}] run item replace entity @s hotbar.7 with glass_bottle{Tags:["vampire"],CustomPotionColor:1710618,display:{Name:'["",{"text":"Goliath","italic":false}]',Lore:['["",{"text":"Blood level required: 1,000. One time use.","italic":false}]']},HideFlags:4}
execute as @s[scores={VampireKingdex=1..},nbt=!{Inventory:[{Slot:7b,id:"minecraft:glass_bottle",tag:{Tags:["vampire"]}}]}] unless entity @s[scores={VampireUsedUltimate=0}] run item replace entity @s hotbar.7 with glass_bottle{Tags:["vampire"],CustomPotionColor:1710618,display:{Name:'["",{"text":"Goliath","italic":false}]',Lore:['["",{"text":"Blood level required: 1,000. One time use.","italic":false}]']},HideFlags:4}

