##################################################################
# B L A C K   D E A T H   S Y M P T O M S
##################################################################

effect give @s[team=!Vampire,team=!Ghost,scores={BlackDeath=1200..}] slowness 5 1
effect give @s[team=!Vampire,team=!Ghost,scores={BlackDeath=1200..}] weakness 5 1
effect give @s[team=!Vampire,team=!Ghost,scores={BlackDeath=1200..}] mining_fatigue 5
effect give @s[nbt=!{active_effects:[{id:"minecraft:poison"}]},team=!Vampire,team=!Ghost,scores={BlackDeath=1200..}] poison 5 1

#################################
# I N S T A N T   D A M A G E
#################################
effect give @s[team=!Vampire,team=!Ghost,scores={BlackDeath=1200..,BlackDeathDamageCooldown=1..10}] instant_damage 1