##################################################################
# B U R N I N G   F E V E R   S Y M P T O M S
##################################################################

effect give @s[team=!Vampire,team=!Ghost] slowness 5 1
effect give @s[team=!Vampire,team=!Ghost] weakness 5 1
effect give @s[team=!Vampire,team=!Ghost] mining_fatigue 5 1

##########################
# B L I N D E S S
##########################
effect give @s[team=!Vampire,team=!Ghost,scores={PlagueBlindessCooldown=1..200}] blindness 5
##########################
# P O I S O N
##########################
effect give @s[nbt=!{active_effects:[{id:"minecraft:poison"}]},team=!Vampire,team=!Ghost,scores={PlaguePoisonCooldown=1..}] poison 5


# Bring them past the cooldown phase
scoreboard players set @s[scores={BlackDeath=..5999}] BlackDeath 6000
