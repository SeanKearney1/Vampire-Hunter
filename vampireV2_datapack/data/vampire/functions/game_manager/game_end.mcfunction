###################################################
# G A M E   E N D ! ! !
###################################################
# GameWinner 0: Vampire win.
# GameWinner 1: Human win.
data merge storage vampire:game_stats {isGameStarted:0b}

scoreboard players set @a GameEndFireworks 0
execute as @a run function vampire:game_manager/game_end_fireworks/random_firework_cooldown

###################
# T I T L E S
###################
title @a times 20 200 100
execute if data storage vampire:game_stats {GameWinner:0} run title @a title {"text":"Vampires Win!!!","color":"#d31212","underlined":true,"italic":true}
execute if data storage vampire:game_stats {GameWinner:1} run title @a title {"text":"Humans Win!!!","color":"#1c98c9","underlined":true}

######################
# S O U N D S
######################
# Vampire
execute if data storage vampire:game_stats {GameWinner:0} as @a at @s run playsound entity.zombie.ambient master @s ~ ~ ~ 10 0.5
execute if data storage vampire:game_stats {GameWinner:0} as @a at @s run playsound music_disc.ward master @s ~ ~ ~ 100 1

# Human
execute if data storage vampire:game_stats {GameWinner:1} as @a at @s run playsound entity.player.levelup master @s ~ ~ ~ 10 1
execute if data storage vampire:game_stats {GameWinner:1} as @a at @s run playsound music_disc.wait master @s ~ ~ ~ 100 1



#################################
# R E V I V E   G H O S T S
#################################

execute as @a[team=Ghost] at @s unless entity @a[team=!Ghost,distance=..128] run tp @s @a[team=!Ghost,sort=nearest,limit=1]
gamemode survival @a[team=Ghost]
team join Vampire @a[team=Ghost,scores={VampireClass=-1..}]
team join Human @a[team=Ghost]

#############################
# E F F E C T S
#############################
effect give @a regeneration infinite 255 true
effect give @a saturation infinite 255 true