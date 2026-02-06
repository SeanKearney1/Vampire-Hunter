execute as @s[scores={SpiritMode=0}] run function vampire:vampire/spirit/spirit_modes/spirit_statue
scoreboard players set @s[scores={SpiritMode=0}] SpiritMode 1

execute store result storage vampire:spirit_temp X int 0.1 run scoreboard players get @s SpiritVictimX
execute store result storage vampire:spirit_temp Y int 0.1 run scoreboard players get @s SpiritVictimY
execute store result storage vampire:spirit_temp Z int 0.1 run scoreboard players get @s SpiritVictimZ

execute as @s run function vampire:macros/macro_tp_selector_s with storage vampire:spirit_temp

# Remove temporary data storage.
data remove storage vampire:spirit_temp X
data remove storage vampire:spirit_temp Y
data remove storage vampire:spirit_temp Z
