execute store result score @s SpiritVampireX run data get entity @s Pos[0] 10
execute store result score @s SpiritVampireY run data get entity @s Pos[1] 10
execute store result score @s SpiritVampireZ run data get entity @s Pos[2] 10

execute at @s run summon armor_stand ~ ~ ~ {CustomName:'[{"text":"Spirit Gargoyle","color":"#999933"}]',Tags:["VampireSpiritStatue","scarecrowItem"],Pose:{Head:[37f,0f,0f],LeftArm:[354f,0f,350f],RightArm:[6f,0f,12f],LeftLeg:[360f,253f,2f],RightLeg:[6f,336f,0f]},ShowArms:1b,DisabledSlots:4144959,HandItems:[{id:stone_sword,Count:1,tag:{Tags:["scarecrowItem"]}},{}],ArmorItems:[{id:leather_boots,tag:{Tags:["scarecrowItem"],display:{color:10329495}},Count:1},{id:leather_leggings,tag:{Tags:["scarecrowItem"],display:{color:10329495}},Count:1},{id:leather_chestplate,tag:{Tags:["scarecrowItem"],display:{color:10329495}},Count:1},{id:skeleton_skull,tag:{Tags:["scarecrowItem"]},Count:1}]}
execute at @s run scoreboard players operation @e[type=armor_stand,tag=VampireSpiritStatue] SpiritStatueIndex = @s SpiritIndex
scoreboard players set @s SpiritStatueInCastle 1
execute at @s unless entity @e[type=armor_stand,tag=VampireCastleCenter,distance=..36] run scoreboard players set @s SpiritStatueInCastle 0

# Custom player head

execute at @s run summon sniffer ~ -80 ~
loot replace entity @e[type=minecraft:armor_stand,tag=VampireSpiritStatue,sort=nearest,limit=1] armor.head kill @e[type=sniffer,limit=1]
