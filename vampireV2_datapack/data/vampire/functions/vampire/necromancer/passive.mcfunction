#########################################
# B U R N  I N  S U N L I G H T
#########################################
execute at @s if predicate vampire:sunlight run damage @s 3 on_fire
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


#########################################
# P A S S I V E :   A N G R Y   M O B S
#########################################

execute at @s[scores={Blood=100..199}] as @e[type=#vampire:undead,distance=..2 ] run tag @s add AngryMob
execute at @s[scores={Blood=200..299}] as @e[type=#vampire:undead,distance=..4 ] run tag @s add AngryMob
execute at @s[scores={Blood=300..399}] as @e[type=#vampire:undead,distance=..6 ] run tag @s add AngryMob
execute at @s[scores={Blood=400..499}] as @e[type=#vampire:undead,distance=..8 ] run tag @s add AngryMob
execute at @s[scores={Blood=500..599}] as @e[type=#vampire:undead,distance=..10] run tag @s add AngryMob
execute at @s[scores={Blood=600..699}] as @e[type=#vampire:undead,distance=..12] run tag @s add AngryMob
execute at @s[scores={Blood=700..799}] as @e[type=#vampire:undead,distance=..14] run tag @s add AngryMob
execute at @s[scores={Blood=800..899}] as @e[type=#vampire:undead,distance=..16] run tag @s add AngryMob
execute at @s[scores={Blood=900..   }] as @e[type=#vampire:undead,distance=..18] run tag @s add AngryMob

