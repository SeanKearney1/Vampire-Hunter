###############################
# G A M E   P A U S E D
###############################
title @a times 0 1 20
title @a title {"text":"GAME PAUSED","color":"dark_red","italic":true,"underlined":true}
title @a subtitle {"text":"Use /trigger to unpause once lobby is ready.","color":"red"}

effect give @a blindness 1 0 true
execute as @e[type=#vampire:plague] at @s run effect give @s slowness 10 255 true
execute as @e[type=#vampire:plague] at @s run effect give @s weakness 10 255 true
execute as @e[type=#vampire:plague] at @s run effect give @s slow_falling 10 255 true
execute as @e[type=#vampire:plague] at @s run effect give @s blindness 10 255 true

scoreboard players enable @a UnPauseGame

gamerule doDaylightCycle false
gamerule randomTickSpeed 0