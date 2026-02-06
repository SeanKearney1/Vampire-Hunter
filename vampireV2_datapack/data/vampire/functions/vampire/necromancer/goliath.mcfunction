scoreboard players set @s VampireUsedUltimate 1
scoreboard players set @s VampireUseLingerPotion 0

#########################################
# I N I T I A L    C O M M A N D S
#########################################
execute if score @s VampireUltimateDuration matches 0 at @s run summon armor_stand ~ ~ ~ {Tags:["Goliath"],Invulnerable:1b,Invisible:1b}
execute if score @s VampireUltimateDuration matches 0 at @s run playsound entity.zombie.ambient master @a ~ ~ ~ 10 0 0
# Announcement
execute if score @s VampireUltimateDuration matches 0 run tellraw @a [{"text":"[Server] "},{"selector": "@s","color":"red"},{"text":" has used their ultimate!!! \"Goliath\"!!!","color":"red"}]

# Warning lasts 10 seconds
scoreboard players set @s[scores={VampireUltimateDuration=0}] VampireUltimateDuration 200
# Particle effect moved to vampire_logic because it can't base itself off the player location
# so it must run for all. cant have it run for all in a function possibly being called 
# multiple times per second.

execute if score @s VampireUltimateDuration matches ..1 at @e[type=armor_stand,tag=Goliath,limit=1,sort=nearest] as @s run function vampire:vampire/necromancer/the_giant