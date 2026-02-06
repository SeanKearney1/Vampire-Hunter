tp @a[team=Vampire] @e[type=armor_stand,tag=VampireCastleSpawn,limit=1,sort=nearest]
execute at @e[type=armor_stand,tag=VampireCastleCoffin,limit=1,sort=nearest] run spawnpoint @a[team=Vampire] ~2 ~ ~
data modify storage vampire:vampire_castle_pos X set from entity @e[type=armor_stand,tag=VampireCastleSpawn,limit=1,sort=nearest] Pos[0]
data modify storage vampire:vampire_castle_pos Y set from entity @e[type=armor_stand,tag=VampireCastleSpawn,limit=1,sort=nearest] Pos[1]
data modify storage vampire:vampire_castle_pos Z set from entity @e[type=armor_stand,tag=VampireCastleSpawn,limit=1,sort=nearest] Pos[2]
execute as @e[type=armor_stand,tag=VampireCastleSpawn,limit=1,sort=nearest] run kill @s
