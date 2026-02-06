######################################################
# C A S T L E B O U N D
######################################################
# Sunlight :      0
# Sunset   : 12,600
execute at @s[scores={SpiritMode=0}] unless score @s DayTime matches 12600..23400 unless entity @e[type=armor_stand,tag=VampireCastleCenter,distance=..36] run damage @s 3 on_fire
execute at @s[scores={SpiritMode=1..}] unless score @s DayTime matches 12600..23400 if entity @s[scores={SpiritStatueInCastle=0}] run damage @s 3 on_fire
execute at @s[scores={SpiritMode=1..}] unless score @s DayTime matches 12600..23400 if entity @s[scores={SpiritStatueInCastle=0}] run title @s title {"text":"Body is not in castle!!!","color":"red"}
######################################################


#########################################
# S P E E D   A N D   J U M P
#########################################
execute as @s[scores={Blood=0..99}] run effect give @s slowness 1 0 true
#Normal speed between 100..199
execute as @s[scores={Blood=200..399,VampireToggleSJ=1}] run effect give @s speed 1 0 true
execute as @s[scores={Blood=400..599,VampireToggleSJ=1}] run effect give @s speed 1 1 true
execute as @s[scores={Blood=600..799,VampireToggleSJ=1}] run effect give @s speed 1 2 true
execute as @s[scores={Blood=800..   ,VampireToggleSJ=1}] run effect give @s speed 1 3 true

#Normal jump between 0..199
execute as @s[scores={Blood=200..399,VampireToggleSJ=1}] run effect give @s jump_boost 1 0 true
execute as @s[scores={Blood=400..599,VampireToggleSJ=1}] run effect give @s jump_boost 1 1 true
execute as @s[scores={Blood=600..799,VampireToggleSJ=1}] run effect give @s jump_boost 1 2 true
execute as @s[scores={Blood=800..   ,VampireToggleSJ=1}] run effect give @s jump_boost 1 3 true



############################
# S P I R I T    M O D E
############################

execute as @s[scores={SpiritMode=1..}] at @s run function vampire:vampire/spirit/spirit_modes/spirit_mode