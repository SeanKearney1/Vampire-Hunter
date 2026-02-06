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

execute as @s[scores={SpiritMode=0,Blood=0..332},nbt=!{Inventory:[{Slot:2b,id:"minecraft:wooden_sword",tag:{Tags:["vampire"]}}]}] run item replace entity @s hotbar.2 with wooden_sword{Unbreakable:1b,Tags:["vampire"],display:{Name:'[{"text":"Stick","italic":true}]'},HideFlags:4}
execute as @s[scores={SpiritMode=0,Blood=333..665},nbt=!{Inventory:[{Slot:2b,id:"minecraft:stone_sword",tag:{Tags:["vampire"]}}]}] run item replace entity @s hotbar.2 with stone_sword{Unbreakable:1b,Tags:["vampire"],display:{Name:'[{"text":"Stone Stabber","italic":true}]'},HideFlags:4}
execute as @s[scores={SpiritMode=0,Blood=666..},nbt=!{Inventory:[{Slot:2b,id:"minecraft:iron_sword",tag:{Tags:["vampire"]}}]}] run item replace entity @s hotbar.2 with iron_sword{Unbreakable:1b,Tags:["vampire"],display:{Name:'[{"text":"Iron Blade","italic":true}]'},HideFlags:4}

execute as @s[scores={SpiritMode=0,VampireAbility1Enabled=1},nbt=!{Inventory:[{Slot:4b,id:"minecraft:splash_potion",tag:{Tags:["vampire"]}}]}] run item replace entity @s hotbar.4 with splash_potion{Tags:["vampire"],CustomPotionColor:433110,display:{Name:'["",{"text":"Possesive","italic":false}]',Lore:['["",{"text":"Take on a new vessel.","italic":false}]']},HideFlags:4}
execute as @s[scores={SpiritMode=0,VampireAbility2Enabled=1},nbt=!{Inventory:[{Slot:5b,id:"minecraft:splash_potion",tag:{Tags:["vampire"]}}]}] run item replace entity @s hotbar.5 with splash_potion{Tags:["vampire"],CustomPotionColor:360109,display:{Name:'["",{"text":"Darkness","italic":false}]',Lore:['["",{"text":"Cover your enemies in darkness.","italic":false}]']},HideFlags:4}
execute as @s[scores={SpiritMode=0,VampireAbility3Enabled=1},nbt=!{Inventory:[{Slot:6b,id:"minecraft:splash_potion",tag:{Tags:["vampire"]}}]}] run item replace entity @s hotbar.6 with splash_potion{Tags:["vampire"],CustomPotionColor:215912,display:{Name:'["",{"text":"Your New Home","italic":false}]',Lore:['["",{"text":"Teleport your \\"vessel\\" to the castle.","italic":false}]']},HideFlags:4}
execute as @s[scores={SpiritMode=0,VampireKingdex=1..},nbt=!{Inventory:[{Slot:7b,id:"minecraft:lingering_potion",tag:{Tags:["vampire"]}}]}] unless entity @s[scores={VampireUsedUltimate=1}] run item replace entity @s hotbar.7 with lingering_potion{Tags:["vampire"],CustomPotionColor:72485,display:{Name:'["",{"text":"Scaredcrow","italic":false}]',Lore:['["",{"text":"All nearby scarecrows are destroyed.","italic":false}]']},HideFlags:4}


#############################################################
# D I S A B L E D
#############################################################

execute as @s[scores={SpiritMode=0,VampireAbility1Enabled=0},nbt=!{Inventory:[{Slot:4b,id:"minecraft:glass_bottle",tag:{Tags:["vampire"]}}]}] run item replace entity @s hotbar.4 with glass_bottle{Tags:["vampire"],CustomPotionColor:433110,display:{Name:'["",{"text":"Possesive","italic":false}]',Lore:['["",{"text":"Blood level required: 100. Cooldown: 1 minute.","italic":false}]']},HideFlags:4}
execute as @s[scores={SpiritMode=0,VampireAbility2Enabled=0},nbt=!{Inventory:[{Slot:5b,id:"minecraft:glass_bottle",tag:{Tags:["vampire"]}}]}] run item replace entity @s hotbar.5 with glass_bottle{Tags:["vampire"],CustomPotionColor:360109,display:{Name:'["",{"text":"Darkness","italic":false}]',Lore:['["",{"text":"Blood level required: 400. Cooldown: 20 minutes.","italic":false}]']},HideFlags:4}
execute as @s[scores={SpiritMode=0,VampireAbility3Enabled=0},nbt=!{Inventory:[{Slot:6b,id:"minecraft:glass_bottle",tag:{Tags:["vampire"]}}]}] run item replace entity @s hotbar.6 with glass_bottle{Tags:["vampire"],CustomPotionColor:215912,display:{Name:'["",{"text":"Your New Home","italic":false}]',Lore:['["",{"text":"Blood level required: 700. Cooldown: 20 minutes.","italic":false}]']},HideFlags:4}
execute as @s[scores={SpiritMode=0,VampireKingdex=0},nbt=!{Inventory:[{Slot:7b,id:"minecraft:glass_bottle",tag:{Tags:["vampire"]}}]}] run item replace entity @s hotbar.7 with glass_bottle{Tags:["vampire"],CustomPotionColor:72485,display:{Name:'["",{"text":"Scaredcrow","italic":false}]',Lore:['["",{"text":"Blood level required: 1,000. One time use.","italic":false}]']},HideFlags:4}
execute as @s[scores={SpiritMode=0,VampireKingdex=1..},nbt=!{Inventory:[{Slot:7b,id:"minecraft:glass_bottle",tag:{Tags:["vampire"]}}]}] unless entity @s[scores={VampireUsedUltimate=0}] run item replace entity @s hotbar.7 with glass_bottle{Tags:["vampire"],CustomPotionColor:72485,display:{Name:'["",{"text":"Scaredcrow","italic":false}]',Lore:['["",{"text":"Blood level required: 1,000. One time use.","italic":false}]']},HideFlags:4}













######################################################################
# S P I R I T    M O D E    L O A D O U T
######################################################################

# Exit
execute as @s[scores={SpiritMode=1..},nbt=!{Inventory:[{Slot:8b,id:"minecraft:prismarine_shard",tag:{Tags:["vampire"]}}]}] run item replace entity @s hotbar.8 with prismarine_shard{Tags:["vampire"],display:{Name:'["",{"text":"Exit","italic":false}]'},HideFlags:4}

execute as @s[scores={SpiritMode=1..}] run item replace entity @s armor.head with air
execute as @s[scores={SpiritMode=1..}] run item replace entity @s armor.chest with air
execute as @s[scores={SpiritMode=1..}] run item replace entity @s armor.legs with air
execute as @s[scores={SpiritMode=1..}] run item replace entity @s armor.feet with air

#############################################################
# E N A B L E D
#############################################################

# Toggle speed / jump
execute as @s[scores={VampireSpiritAbility2Duration=0,SpiritMode=5..},nbt=!{Inventory:[{Slot:0b,id:"minecraft:prismarine_shard",tag:{Tags:["vampire"]}}]}] run item replace entity @s hotbar.0 with prismarine_shard{Unbreakable:1b,Tags:["vampire"],display:{Name:'[{"text":"Toggle Speed/Jump","italic":true}]'},HideFlags:4}
# Possessive ability
execute as @s[scores={VampireSpiritAbility2Duration=0,SpiritMode=3..,VampireAbility1Enabled=1},nbt=!{Inventory:[{Slot:1b,id:"minecraft:prismarine_shard",tag:{Tags:["vampire"]}}]}] run item replace entity @s hotbar.1 with prismarine_shard{Tags:["vampire"],display:{Name:'["",{"text":"Possesive","italic":false}]',Lore:['["",{"text":"Take on a new vessel.","italic":false}]']},HideFlags:4}
# Darkness ability
execute as @s[scores={VampireSpiritAbility2Duration=0,SpiritMode=6..,VampireAbility2Enabled=1},nbt=!{Inventory:[{Slot:2b,id:"minecraft:prismarine_shard",tag:{Tags:["vampire"]}}]}] run item replace entity @s hotbar.2 with prismarine_shard{Tags:["vampire"],display:{Name:'["",{"text":"Darkness","italic":false}]',Lore:['["",{"text":"Cover your enemies in darkness.","italic":false}]']},HideFlags:4}
# Your New Home ability
execute as @s[scores={VampireSpiritAbility2Duration=0,SpiritMode=7..,VampireAbility3Enabled=1},nbt=!{Inventory:[{Slot:3b,id:"minecraft:prismarine_shard",tag:{Tags:["vampire"]}}]}] run item replace entity @s hotbar.3 with prismarine_shard{Tags:["vampire"],display:{Name:'["",{"text":"Your New Home","italic":false}]',Lore:['["",{"text":"Teleport your \\"vessel\\" to the castle.","italic":false}]']},HideFlags:4}
# Advanced possesion mode
execute as @s[scores={VampireSpiritAbility2Duration=0,SpiritMode=8..},nbt=!{Inventory:[{Slot:4b,id:"minecraft:prismarine_shard",tag:{Tags:["vampire"]}}]}] run item replace entity @s hotbar.4 with prismarine_shard{Tags:["vampire"],display:{Name:'["",{"text":"Advanced Possession Mode","italic":false}]'},HideFlags:4}
# Teleport to victim
execute as @s[scores={VampireSpiritAbility2Duration=0,SpiritMode=9..},nbt=!{Inventory:[{Slot:5b,id:"minecraft:prismarine_shard",tag:{Tags:["vampire"]}}]}] run item replace entity @s hotbar.5 with prismarine_shard{Tags:["vampire"],display:{Name:'["",{"text":"Manifest","italic":false}]'},HideFlags:4}
# Empty Slot
execute as @s[scores={VampireSpiritAbility2Duration=0,SpiritMode=1..},nbt=!{Inventory:[{Slot:6b,id:"minecraft:air"}]}] run item replace entity @s hotbar.6 with air
# Spirit mode changer
execute as @s[scores={VampireSpiritAbility2Duration=0,SpiritMode=2..},nbt=!{Inventory:[{Slot:7b,id:"minecraft:prismarine_shard",tag:{Tags:["vampire"]}}]}] run item replace entity @s hotbar.7 with prismarine_shard{Tags:["vampire"],display:{Name:'["",{"text":"Toggle Control Mode","italic":false}]'},HideFlags:4}




#############################################################
# D I S A B L E D
#############################################################

# Toggle speed / jump
execute as @s[scores={VampireSpiritAbility2Duration=0,SpiritMode=1..4},nbt=!{Inventory:[{Slot:0b,id:"minecraft:air"}]}] run item replace entity @s hotbar.0 with air
# Possessive ability
execute as @s[scores={VampireSpiritAbility2Duration=0,SpiritMode=1..,VampireAbility1Enabled=0},nbt=!{Inventory:[{Slot:1b,id:"minecraft:air"}]}] run item replace entity @s hotbar.1 with air
# Darkness ability
execute as @s[scores={VampireSpiritAbility2Duration=0,SpiritMode=1..,VampireAbility2Enabled=0},nbt=!{Inventory:[{Slot:2b,id:"minecraft:air",}]}] run item replace entity @s hotbar.2 with air
# Your New Home ability
execute as @s[scores={VampireSpiritAbility2Duration=0,SpiritMode=1..,VampireAbility3Enabled=0},nbt=!{Inventory:[{Slot:3b,id:"minecraft:air"}]}] run item replace entity @s hotbar.3 with air
# Advanced possesion mode
execute as @s[scores={VampireSpiritAbility2Duration=0,SpiritMode=1..7},nbt=!{Inventory:[{Slot:4b,id:"minecraft:air"}]}] run item replace entity @s hotbar.4 with air
# Teleport to victim
execute as @s[scores={VampireSpiritAbility2Duration=0,SpiritMode=1..8},nbt=!{Inventory:[{Slot:5b,id:"minecraft:air"}]}] run item replace entity @s hotbar.5 with air







######################################################################
# A D V A N C E D    S P I R I T    M O D E    L O A D O U T
######################################################################
