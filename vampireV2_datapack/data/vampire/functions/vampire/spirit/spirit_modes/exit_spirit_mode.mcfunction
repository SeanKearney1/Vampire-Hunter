scoreboard players set @s SpiritMode 0
scoreboard players set @s SpiritStatueInCastle 1
effect clear @s minecraft:invisibility
execute store result storage vampire:spirit_temp X int 0.1 run scoreboard players get @s SpiritVampireX
execute store result storage vampire:spirit_temp Y int 0.1 run scoreboard players get @s SpiritVampireY
execute store result storage vampire:spirit_temp Z int 0.1 run scoreboard players get @s SpiritVampireZ

execute as @s run function vampire:macros/macro_tp_selector_s with storage vampire:spirit_temp


execute at @s as @e[type=armor_stand,scores={SpiritStatueIndex=0..}] if score @s SpiritStatueIndex = @a[team=Vampire,scores={VampireClass=3,SpiritMode=0},sort=nearest,limit=1] SpiritIndex run kill @s

# Remove temporary data storage.
data remove storage vampire:spirit_temp X
data remove storage vampire:spirit_temp Y
data remove storage vampire:spirit_temp Z