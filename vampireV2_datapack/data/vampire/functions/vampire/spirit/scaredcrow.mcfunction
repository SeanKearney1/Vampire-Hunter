scoreboard players set @s VampireUsedUltimate 1
scoreboard players set @s VampireUseLingerPotion 0

# Announcement
tellraw @a [{"text":"[Server] "},{"selector": "@s","color":"red"},{"text":" has used their ultimate!!! \"Scaredcrow\"!!!","color":"red"}]

#######################
# P A R T I C L E
#######################
# Explosion
execute at @s as @e[type=armor_stand,tag=scarecrowVision,distance=..64] at @s run particle explosion ~ ~ ~ 0 0 0 1 1 force
execute at @s as @e[type=armor_stand,tag=scarecrowBlood,distance=..64] at @s run particle explosion ~ ~ ~ 0 0 0 1 1 force
execute at @s as @e[type=armor_stand,tag=scarecrowMedical,distance=..64] at @s run particle explosion ~ ~ ~ 0 0 0 1 1 force
execute at @s as @e[type=armor_stand,tag=scarecrowFlight,distance=..64] at @s run particle explosion ~ ~ ~ 0 0 0 1 1 force
execute at @s as @e[type=armor_stand,tag=scarecrowSpirit,distance=..64] at @s run particle explosion ~ ~ ~ 0 0 0 1 1 force
execute at @s as @e[type=armor_stand,tag=scarecrowSunlight,distance=..64] at @s run particle explosion ~ ~ ~ 0 0 0 1 1 force
execute at @s as @e[type=armor_stand,tag=scarecrowBuff,distance=..64] at @s run particle explosion ~ ~ ~ 0 0 0 1 1 force
# Breaking
execute at @s as @e[type=armor_stand,tag=scarecrowVision,distance=..64] at @s run particle item armor_stand ~ ~1 ~ 0 0 0 0.2 100 normal
execute at @s as @e[type=armor_stand,tag=scarecrowBlood,distance=..64] at @s run particle item armor_stand ~ ~1 ~ 0 0 0 0.2 100 normal
execute at @s as @e[type=armor_stand,tag=scarecrowMedical,distance=..64] at @s run particle item armor_stand ~ ~1 ~ 0 0 0 0.2 100 normal
execute at @s as @e[type=armor_stand,tag=scarecrowFlight,distance=..64] at @s run particle item armor_stand ~ ~1 ~ 0 0 0 0.2 100 normal
execute at @s as @e[type=armor_stand,tag=scarecrowSpirit,distance=..64] at @s run particle item armor_stand ~ ~1 ~ 0 0 0 0.2 100 normal
execute at @s as @e[type=armor_stand,tag=scarecrowSunlight,distance=..64] at @s run particle item armor_stand ~ ~1 ~ 0 0 0 0.2 100 normal
execute at @s as @e[type=armor_stand,tag=scarecrowBuff,distance=..64] at @s run particle item armor_stand ~ ~1 ~ 0 0 0 0.2 100 normal

#################
# S O U N D
#################
execute at @s as @e[type=armor_stand,tag=scarecrowVision,distance=..64] at @s run playsound entity.generic.explode hostile @a ~ ~ ~ 10 1.5
execute at @s as @e[type=armor_stand,tag=scarecrowBlood,distance=..64] at @s run playsound entity.generic.explode hostile @a ~ ~ ~ 10 1.5
execute at @s as @e[type=armor_stand,tag=scarecrowMedical,distance=..64] at @s run playsound entity.generic.explode hostile @a ~ ~ ~ 10 1.5
execute at @s as @e[type=armor_stand,tag=scarecrowFlight,distance=..64] at @s run playsound entity.generic.explode hostile @a ~ ~ ~ 10 1.5
execute at @s as @e[type=armor_stand,tag=scarecrowSpirit,distance=..64] at @s run playsound entity.generic.explode hostile @a ~ ~ ~ 10 1.5
execute at @s as @e[type=armor_stand,tag=scarecrowSunlight,distance=..64] at @s run playsound entity.generic.explode hostile @a ~ ~ ~ 10 1.5
execute at @s as @e[type=armor_stand,tag=scarecrowBuff,distance=..64] at @s run playsound entity.generic.explode hostile @a ~ ~ ~ 10 1.5

#############
# K I L L
#############
execute at @s as @e[type=armor_stand,tag=scarecrowVision,distance=..64] at @s run damage @s 2000 minecraft:generic_kill
execute at @s as @e[type=armor_stand,tag=scarecrowBlood,distance=..64] at @s run damage @s 2000 minecraft:generic_kill
execute at @s as @e[type=armor_stand,tag=scarecrowMedical,distance=..64] at @s run damage @s 2000 minecraft:generic_kill
execute at @s as @e[type=armor_stand,tag=scarecrowFlight,distance=..64] at @s run damage @s 2000 minecraft:generic_kill
execute at @s as @e[type=armor_stand,tag=scarecrowSpirit,distance=..64] at @s run damage @s 2000 minecraft:generic_kill
execute at @s as @e[type=armor_stand,tag=scarecrowSunlight,distance=..64] at @s run damage @s 2000 minecraft:generic_kill
execute at @s as @e[type=armor_stand,tag=scarecrowBuff,distance=..64] at @s run damage @s 2000 minecraft:generic_kill