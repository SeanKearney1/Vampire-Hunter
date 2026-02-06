###############################
# G A M E   P A U S E D
###############################
scoreboard players reset @a UnPauseGame

data merge storage vampire:game_stats {isGameResumed:1b}

execute as @e[type=#vampire:plague] run effect clear @s slowness
execute as @e[type=#vampire:plague] run effect clear @s weakness
execute as @e[type=#vampire:plague] run effect clear @s slow_falling
execute as @e[type=#vampire:plague] run effect clear @s blindness

gamerule doDaylightCycle true
gamerule randomTickSpeed 20