##############################################################
# D E T E C T   N E A R B Y   H U M A N S
##############################################################

# Counts up the amount of local humans
execute at @s store result score @s ScarecrowPlayerCount if entity @a[team=Human,distance=..128]

execute unless score @s GargoyleVisionAlerted matches 0.. run scoreboard players set @s GargoyleVisionAlerted 0

# If there are people nearby, tell any vampires who have not yet been alerted.
execute at @s if score @s ScarecrowPlayerCount matches 1 run tellraw @s[scores={GargoyleVisionAlerted=0}] [{"text":"[Server] "},{"text":"WARNING: ","color":"red"},{"color":"red","score":{"name":"@s","objective":"ScarecrowPlayerCount"}},{"text":" player nearby!","color":"red"}]
execute at @s if score @s ScarecrowPlayerCount matches 2.. run tellraw @s[scores={GargoyleVisionAlerted=0}] [{"text":"[Server] "},{"text":"WARNING: ","color":"red"},{"color":"red","score":{"name":"@s","objective":"ScarecrowPlayerCount"}},{"text":" players nearby!","color":"red"}]

# Update vampire alerted status so they only get one notification.
execute at @s if score @s ScarecrowPlayerCount matches 1.. run scoreboard players set @s GargoyleVisionAlerted 1

# If there are no humans nearby, clear the alerted status from any
# vampires so they can be alerted again in the future.
execute at @s if score @s ScarecrowPlayerCount matches 0 run scoreboard players set @s GargoyleVisionAlerted 0





#give @p shield{BlockEntityTag:{Base:0,Patterns:[{Pattern:cbo,Color:8},{Pattern:cs,Color:7},{Pattern:flo,Color:15},{Pattern:sku,Color:0}]}}

#give @p minecraft:white_banner{BlockEntityTag:{Patterns:[{Pattern:cbo,Color:8},{Pattern:cs,Color:7},{Pattern:flo,Color:15},{Pattern:sku,Color:0}]}}



#summon armor_stand ~ ~ ~ {Pose:{Head:[46f,0f,0f],LeftArm:[348f,30f,0f],RightArm:[336f,349f,0f]},ShowArms:1b,DisabledSlots:4144959,CustomName:'[{"text":"Gargoyle","color":"black"}]',Tags:["gargoyleVision","scarecrowItem"],HandItems:[{id:stone_sword,tag:{Tags:[scarecrowItem]},Count:1},{id:shield,tag:{Tags:[scarecrowItem],BlockEntityTag:{Base:0,Patterns:[{Pattern:cbo,Color:8},{Pattern:cs,Color:7},{Pattern:flo,Color:15},{Pattern:sku,Color:0}]}},Count:1}],ArmorItems:[{id:iron_boots,tag:{Trim:{pattern:silence,material:quartz},Tags:[scarecrowItem]},Count:1},{id:iron_leggings,tag:{Trim:{pattern:silence,material:quartz},Tags:[scarecrowItem]},Count:1},{id:iron_chestplate,tag:{Trim:{pattern:silence,material:quartz},Tags:[scarecrowItem]},Count:1},{id:skeleton_skull,tag:{Tags:[scarecrowItem]},Count:1}]}



#summon armor_stand ~ ~ ~ {Rotation:[90f,0f],Pose:{Head:[46f,0f,0f],LeftArm:[348f,30f,0f],RightArm:[336f,349f,0f]},ShowArms:1b,DisabledSlots:4144959,CustomName:'[{"text":"Gargoyle","color":"black"}]',Tags:["gargoyleVision","scarecrowItem"],HandItems:[{id:stone_sword,tag:{Tags:[scarecrowItem]},Count:1},{id:shield,tag:{Tags:[scarecrowItem],BlockEntityTag:{Base:0,Patterns:[{Pattern:cbo,Color:8},{Pattern:cs,Color:7},{Pattern:flo,Color:15},{Pattern:sku,Color:0}]}},Count:1}],ArmorItems:[{id:iron_boots,tag:{Trim:{pattern:silence,material:quartz},Tags:[scarecrowItem]},Count:1},{id:iron_leggings,tag:{Trim:{pattern:silence,material:quartz},Tags:[scarecrowItem]},Count:1},{id:iron_chestplate,tag:{Trim:{pattern:silence,material:quartz},Tags:[scarecrowItem]},Count:1},{id:skeleton_skull,tag:{Tags:[scarecrowItem]},Count:1}]}

