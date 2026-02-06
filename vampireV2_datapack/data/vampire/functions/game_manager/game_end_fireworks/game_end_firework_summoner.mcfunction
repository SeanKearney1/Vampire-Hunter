# Summon in between 1 - 3 fireworks
summon armor_stand ~ ~ ~ {NoGravity:1b,Invisible:1b,Invulnerable:1b,Tags:["FireworkArmorStand"]}
execute if predicate vampire:50_50 run summon armor_stand ~ ~ ~ {NoGravity:1b,Invisible:1b,Invulnerable:1b,Tags:["FireworkArmorStand"]}
execute if predicate vampire:50_50 run summon armor_stand ~ ~ ~ {NoGravity:1b,Invisible:1b,Invulnerable:1b,Tags:["FireworkArmorStand"]}

#Spread new group of fireworks.
spreadplayers ~ ~ 32 64 false @e[type=armor_stand,tag=FireworkArmorStand]

execute as @e[type=armor_stand,tag=FireworkArmorStand] if data storage vampire:game_stats {GameWinner:0} at @s run function vampire:game_manager/game_end_fireworks/vampire_firework_summoner
execute as @e[type=armor_stand,tag=FireworkArmorStand] if data storage vampire:game_stats {GameWinner:1} at @s run function vampire:game_manager/game_end_fireworks/human_firework_summoner

# kill armor stand.
execute as @e[type=armor_stand,tag=FireworkArmorStand] run kill @s