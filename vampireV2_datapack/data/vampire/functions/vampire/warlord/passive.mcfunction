#########################################
# B U R N  I N  S U N L I G H T
#########################################
execute at @s if predicate vampire:sunlight run damage @s 3 on_fire
#########################################


#########################################
# S P E E D   A N D   J U M P
#########################################
execute as @s[scores={Blood=0..99}] run effect give @s slowness 1 1 true
#Normal speed between 100..199
execute as @s[scores={Blood=200..299,VampireToggleSJ=1}] run effect give @s speed 1 0 true
execute as @s[scores={Blood=300..399,VampireToggleSJ=1}] run effect give @s speed 1 1 true
execute as @s[scores={Blood=400..499,VampireToggleSJ=1}] run effect give @s speed 1 2 true
execute as @s[scores={Blood=500..599,VampireToggleSJ=1}] run effect give @s speed 1 3 true
execute as @s[scores={Blood=600..699,VampireToggleSJ=1}] run effect give @s speed 1 4 true
execute as @s[scores={Blood=700..799,VampireToggleSJ=1}] run effect give @s speed 1 5 true
execute as @s[scores={Blood=800..899,VampireToggleSJ=1}] run effect give @s speed 1 6 true
execute as @s[scores={Blood=900..   ,VampireToggleSJ=1}] run effect give @s speed 1 7 true
#Normal jump between 0..199
execute as @s[scores={Blood=200..299,VampireToggleSJ=1}] run effect give @s jump_boost 1 0 true
execute as @s[scores={Blood=300..399,VampireToggleSJ=1}] run effect give @s jump_boost 1 1 true
execute as @s[scores={Blood=400..499,VampireToggleSJ=1}] run effect give @s jump_boost 1 2 true
execute as @s[scores={Blood=500..599,VampireToggleSJ=1}] run effect give @s jump_boost 1 3 true
execute as @s[scores={Blood=600..699,VampireToggleSJ=1}] run effect give @s jump_boost 1 4 true
execute as @s[scores={Blood=700..799,VampireToggleSJ=1}] run effect give @s jump_boost 1 5 true
execute as @s[scores={Blood=800..899,VampireToggleSJ=1}] run effect give @s jump_boost 1 6 true
execute as @s[scores={Blood=900..   ,VampireToggleSJ=1}] run effect give @s jump_boost 1 7 true



##################################################
# I N T I M I D A T I O N   U L T I M A T E
##################################################

execute if score @s VampireUsedUltimate matches 1.. at @s run function vampire:vampire/warlord/intimidation

#########################################
# O N E   M O R E   H I T   L O G I C
#########################################
# Tracks damage amount from last hit taken.

# If health is less than the health tracker, store the difference.
execute if score @s OneMoreHitHealthTracker > @s Health run scoreboard players operation @s OneMoreHit = @s OneMoreHitHealthTracker
execute if score @s OneMoreHitHealthTracker > @s Health run scoreboard players operation @s OneMoreHit -= @s Health

# Update if health changes both increase or decrease.
execute unless score @s OneMoreHitHealthTracker = @s Health run scoreboard players operation @s OneMoreHitHealthTracker = @s Health