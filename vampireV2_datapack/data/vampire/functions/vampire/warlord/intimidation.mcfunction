# Cooldown: 5 Minutes
scoreboard players set @s VampireAbility1Cooldown 6000

execute at @s run effect give @e[team=!Vampire,team=!Ghost,distance=..16,nbt={effects:[{id:"minecraft:weakness"}]}] weakness 20 0 false
execute at @s run effect give @e[team=!Vampire,team=!Ghost,distance=..16,nbt={effects:[{id:"minecraft:slowness"}]}] slowness 20 0 false