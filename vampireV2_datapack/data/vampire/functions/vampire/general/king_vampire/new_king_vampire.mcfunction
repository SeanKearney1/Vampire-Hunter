#####################################
# S E T T I N G   K I N G D E X
#####################################
execute store result score @s VampireKingdex run data get storage vampire:game_stats Kingdex
scoreboard players add @s VampireKingdex 1
scoreboard players set @s BloodDivider 2
execute store result storage vampire:game_stats Kingdex int 1 run scoreboard players get @s VampireKingdex
execute if data storage vampire:game_stats {Kingdex:17} run data merge storage vampire:game_stats {Kingdex:1}
#####################################

# Server Announcement
execute as @a at @s run playsound entity.zombie.ambient master @s ~ ~ ~ 10 0.5
tellraw @a [{"text":"[Server] "},{"text":"A vampire has reached their maximum power!!!","color":"aqua"}]