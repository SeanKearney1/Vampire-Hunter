##################################################################
# B L A C K   D E A T H   S Y M P T O M S
##################################################################

effect give @s[team=!Vampire,team=!Ghost] slowness 5 2
effect give @s[team=!Vampire,team=!Ghost] weakness 5 2
effect give @s[team=!Vampire,team=!Ghost] mining_fatigue 5 3
effect give @s[nbt=!{active_effects:[{id:"minecraft:poison"}]},team=!Vampire,team=!Ghost] poison 5 2

#################################
# I N S T A N T   D A M A G E
#################################
effect give @s[team=!Vampire,team=!Ghost,scores={BlackDeathDamageCooldown=1..10}] instant_damage 1


# Bring them past the cooldown phase
scoreboard players set @s[scores={BlackDeath=..1199}] BlackDeath 1200