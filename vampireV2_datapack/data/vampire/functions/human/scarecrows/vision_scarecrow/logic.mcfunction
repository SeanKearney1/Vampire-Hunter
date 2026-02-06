# Find all nearby vampires
execute at @s store result score @s ScarecrowPlayerCount if entity @a[team=Vampire,scores={SpiritMode=0},distance=..256]

execute at @s as @a[team=Human,distance=..128] unless score @s ScarecrowVisionAlerted matches 0.. run scoreboard players set @s ScarecrowVisionAlerted 0

# Warning for 1 vampire
execute as @s[scores={ScarecrowPlayerCount=1}] at @s if entity @a[team=Vampire,scores={SpiritMode=0},distance=..256] run tellraw @a[team=Human,scores={ScarecrowVisionAlerted=0},distance=..128] [{"text":"[Server] "},{"text":"Beware!!! A vampire is nearby!!","color":"red"}]
# Warning for multiple vampires
execute as @s[scores={ScarecrowPlayerCount=2..}] at @s if entity @a[team=Vampire,scores={SpiritMode=0},distance=..256] run tellraw @a[team=Human,scores={ScarecrowVisionAlerted=0},distance=..128] [{"text":"[Server] "},{"text":"Beware!!! Vampires are nearby!!","color":"red"}]

execute as @s[scores={ScarecrowPlayerCount=1..}] at @s run scoreboard players set @a[team=Human,distance=..128] ScarecrowVisionAlerted 1


execute if score @s ScarecrowPlayerCount matches 0 at @s run scoreboard players set @a[team=Human,distance=..128] ScarecrowVisionAlerted 0
