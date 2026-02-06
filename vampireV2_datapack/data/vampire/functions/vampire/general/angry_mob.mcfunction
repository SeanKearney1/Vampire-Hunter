execute at @s store result score @s IsAngryMobValid if entity @a[team=Human,distance=..15]

# Mobs facing walls in other directions won't follow.
#tp @s ^ ^ ^ facing entity @a[team=Human,distance=..256,limit=1,sort=nearest] eyes

# Check to make sure mob isn't running through a wall or floating. RIGHT CENTER LEFT FLOATING
execute at @s unless block ^-0.5 ^ ^1 #vampire:walk_trough run scoreboard players add @s IsAngryMobValid 2
execute at @s unless block ^ ^ ^1 #vampire:walk_trough run scoreboard players add @s IsAngryMobValid 4
execute at @s unless block ^0.5 ^ ^1 #vampire:walk_trough run scoreboard players add @s IsAngryMobValid 8
execute at @s if block ~ ~-0.1 ~ #vampire:walk_trough run scoreboard players set @s IsAngryMobValid -1

execute if score @s IsAngryMobValid matches 0 at @s run tp @s ^ ^ ^0.2 facing entity @a[team=Human,distance=..256,limit=1,sort=nearest] eyes
execute if score @s IsAngryMobValid matches 1.. run tag @s remove AngryMob

# Added two checks: not running through a wall, not floating.