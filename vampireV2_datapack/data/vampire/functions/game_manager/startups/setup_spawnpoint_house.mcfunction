tp @a[team=Human] @e[type=armor_stand,tag=HumanHouseSpawn,limit=1,sort=nearest]
execute at @e[type=armor_stand,tag=HumanHouseSpawn,limit=1,sort=nearest] run spawnpoint @a[team=Human] ~ ~ ~
data modify storage vampire:human_house_pos X set from entity @e[type=armor_stand,tag=HumanHouseSpawn,limit=1,sort=nearest] Pos[0]
data modify storage vampire:human_house_pos Y set from entity @e[type=armor_stand,tag=HumanHouseSpawn,limit=1,sort=nearest] Pos[1]
data modify storage vampire:human_house_pos Z set from entity @e[type=armor_stand,tag=HumanHouseSpawn,limit=1,sort=nearest] Pos[2]
execute as @e[type=armor_stand,tag=HumanHouseSpawn,limit=1,sort=nearest] run kill @s