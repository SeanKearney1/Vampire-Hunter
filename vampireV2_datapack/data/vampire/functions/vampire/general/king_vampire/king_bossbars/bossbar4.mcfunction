###################################
# C L A S S   C O L O R
###################################
execute if score @s VampireClass matches 0 run bossbar set vampire:king4 color white
execute if score @s VampireClass matches 1 run bossbar set vampire:king4 color green
execute if score @s VampireClass matches 2 run bossbar set vampire:king4 color red
execute if score @s VampireClass matches 3 run bossbar set vampire:king4 color blue
###################################
# C L A S S   T E X T
###################################
execute if score @s VampireClass matches 0 run bossbar set vampire:king4 name {"color": "#b1b1b1","selector": "@s","extra":[" the Undying"],"italic":true}
execute if score @s VampireClass matches 1 run bossbar set vampire:king4 name {"color": "#5a9709","selector": "@s","extra":[" the Diseased"],"italic":true}
execute if score @s VampireClass matches 2 run bossbar set vampire:king4 name {"color": "#e40808","selector": "@s","extra":[" the Barbarian"],"italic":true}
execute if score @s VampireClass matches 3 run bossbar set vampire:king4 name {"color": "#069bd6","selector": "@s","extra":[" the Stalker"],"italic":true}
#############################
# G E N E R A L
#############################
# Health
execute store result bossbar vampire:king4 max run attribute @s generic.max_health get 1
execute store result bossbar vampire:king4 value run scoreboard players get @s Health
#Visibility
bossbar set vampire:king4 visible true
bossbar set vampire:king4 players @a[distance=..256]
#Style
bossbar set vampire:king4 style notched_20