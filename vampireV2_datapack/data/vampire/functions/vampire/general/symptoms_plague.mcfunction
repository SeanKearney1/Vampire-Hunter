##################################################################
# P L A G U E   S Y M P T O M S
##################################################################

effect give @s[team=!Vampire,team=!Ghost,scores={Plague=6000..}] slowness 5
effect give @s[team=!Vampire,team=!Ghost,scores={Plague=6000..}] weakness 5
effect give @s[team=!Vampire,team=!Ghost,scores={Plague=6000..}] mining_fatigue 5

##########################
# B L I N D E S S
##########################
effect give @s[team=!Vampire,team=!Ghost,scores={Plague=6000..,PlagueBlindessCooldown=1..200}] blindness 5
##########################
# P O I S O N
##########################
effect give @s[nbt=!{active_effects:[{id:"minecraft:poison"}]},team=!Vampire,team=!Ghost,scores={Plague=6000..,PlaguePoisonCooldown=1..1100}] poison 5
