#########################################
# E N D   G A M E   F I R E W O R K S
#########################################

scoreboard players remove @a[scores={GameEndFireworks=1..}] GameEndFireworks 1

execute as @a[scores={GameEndFireworks=0}] at @s run function vampire:game_manager/game_end_fireworks/game_end_firework_summoner
execute as @a[scores={GameEndFireworks=0}] run function vampire:game_manager/game_end_fireworks/random_firework_cooldown