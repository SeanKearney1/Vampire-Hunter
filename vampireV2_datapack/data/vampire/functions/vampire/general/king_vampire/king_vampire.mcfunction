###################################
# B O S S B A R S
###################################

bossbar set vampire:king1 visible false
bossbar set vampire:king2 visible false
bossbar set vampire:king3 visible false
bossbar set vampire:king4 visible false
bossbar set vampire:king5 visible false
bossbar set vampire:king6 visible false
bossbar set vampire:king7 visible false
bossbar set vampire:king8 visible false
bossbar set vampire:king9 visible false
bossbar set vampire:king10 visible false
bossbar set vampire:king11 visible false
bossbar set vampire:king12 visible false
bossbar set vampire:king13 visible false
bossbar set vampire:king14 visible false
bossbar set vampire:king15 visible false
bossbar set vampire:king16 visible false

execute if score @s VampireKingdex matches 1 at @s run function vampire:vampire/general/king_vampire/king_bossbars/bossbar1
execute if score @s VampireKingdex matches 2 at @s run function vampire:vampire/general/king_vampire/king_bossbars/bossbar2
execute if score @s VampireKingdex matches 3 at @s run function vampire:vampire/general/king_vampire/king_bossbars/bossbar3
execute if score @s VampireKingdex matches 4 at @s run function vampire:vampire/general/king_vampire/king_bossbars/bossbar4
execute if score @s VampireKingdex matches 5 at @s run function vampire:vampire/general/king_vampire/king_bossbars/bossbar5
execute if score @s VampireKingdex matches 6 at @s run function vampire:vampire/general/king_vampire/king_bossbars/bossbar6
execute if score @s VampireKingdex matches 7 at @s run function vampire:vampire/general/king_vampire/king_bossbars/bossbar7
execute if score @s VampireKingdex matches 8 at @s run function vampire:vampire/general/king_vampire/king_bossbars/bossbar8
execute if score @s VampireKingdex matches 9 at @s run function vampire:vampire/general/king_vampire/king_bossbars/bossbar9
execute if score @s VampireKingdex matches 10 at @s run function vampire:vampire/general/king_vampire/king_bossbars/bossbar10
execute if score @s VampireKingdex matches 11 at @s run function vampire:vampire/general/king_vampire/king_bossbars/bossbar11
execute if score @s VampireKingdex matches 12 at @s run function vampire:vampire/general/king_vampire/king_bossbars/bossbar12
execute if score @s VampireKingdex matches 13 at @s run function vampire:vampire/general/king_vampire/king_bossbars/bossbar13
execute if score @s VampireKingdex matches 14 at @s run function vampire:vampire/general/king_vampire/king_bossbars/bossbar14
execute if score @s VampireKingdex matches 15 at @s run function vampire:vampire/general/king_vampire/king_bossbars/bossbar15
execute if score @s VampireKingdex matches 16 at @s run function vampire:vampire/general/king_vampire/king_bossbars/bossbar16

#####################################
# P A R T I C L E   E F F E C T S
#####################################

execute if score @s VampireClass matches 0 run particle minecraft:smoke ~ ~ ~ 2 0 2 0.01 25 force @a[distance=0.25..]
execute if score @s VampireClass matches 0 run particle minecraft:sculk_soul ~ ~ ~ 2 0 2 0.05 2 force @a[distance=0.25..]

execute if score @s VampireClass matches 1 run particle minecraft:dust_color_transition 0.35 0.59 0.04 1 0 0 0 ~ ~1 ~ 2 2 2 0 20 force @a[distance=0.25..]
execute if score @s VampireClass matches 1 run particle minecraft:damage_indicator ~ ~1 ~ 2 2 2 0 1 force @a[distance=0.25..]

execute if score @s VampireClass matches 2 run particle minecraft:enchanted_hit ~ ~1 ~ 2 2 2 0 2 force @a[distance=0.25..]
execute if score @s VampireClass matches 2 run particle minecraft:crit ~ ~1 ~ 2 2 2 0 2 force @a[distance=0.25..]

execute if score @s VampireClass matches 3 run particle minecraft:sculk_soul ~ ~1 ~ 2 2 2 0 2 force @a[distance=0.25..]
execute if score @s VampireClass matches 3 run particle minecraft:soul_fire_flame ~ ~1 ~ 2 2 2 0.01 2 force @a[distance=0.25..]

####################################
# G L O W I N G   E F F E C T
####################################
execute unless entity @s[scores={SpiritMode=1..}] run effect give @s glowing infinite 0 true