####################################
# D I S A B L E   B O S S B A R
####################################
execute if score @s VampireKingdex matches 1 run bossbar set vampire:king1 visible false
execute if score @s VampireKingdex matches 2 run bossbar set vampire:king2 visible false
execute if score @s VampireKingdex matches 3 run bossbar set vampire:king3 visible false
execute if score @s VampireKingdex matches 4 run bossbar set vampire:king4 visible false
execute if score @s VampireKingdex matches 5 run bossbar set vampire:king5 visible false
execute if score @s VampireKingdex matches 6 run bossbar set vampire:king6 visible false
execute if score @s VampireKingdex matches 7 run bossbar set vampire:king7 visible false
execute if score @s VampireKingdex matches 8 run bossbar set vampire:king8 visible false
execute if score @s VampireKingdex matches 9 run bossbar set vampire:king9 visible false
execute if score @s VampireKingdex matches 10 run bossbar set vampire:king10 visible false
execute if score @s VampireKingdex matches 11 run bossbar set vampire:king11 visible false
execute if score @s VampireKingdex matches 12 run bossbar set vampire:king12 visible false
execute if score @s VampireKingdex matches 13 run bossbar set vampire:king13 visible false
execute if score @s VampireKingdex matches 14 run bossbar set vampire:king14 visible false
execute if score @s VampireKingdex matches 15 run bossbar set vampire:king15 visible false
execute if score @s VampireKingdex matches 16 run bossbar set vampire:king16 visible false

# Reset Kingdex
scoreboard players set @s VampireKingdex 0

# Server Announcement
execute as @a at @s run playsound entity.player.levelup master @s ~ ~ ~ 10 1
tellraw @a [{"text":"[Server] "},{"text":"A king vampire has been killed!!!","color":"aqua"}]