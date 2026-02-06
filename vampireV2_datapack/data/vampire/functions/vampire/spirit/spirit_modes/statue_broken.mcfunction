
execute store result storage vampire:spirit_temp X int 0.1 run scoreboard players get @s SpiritVampireX
execute store result storage vampire:spirit_temp Y int 0.1 run scoreboard players get @s SpiritVampireY
execute store result storage vampire:spirit_temp Z int 0.1 run scoreboard players get @s SpiritVampireZ

function vampire:macros/macro_summon_armor_stand with storage vampire:spirit_temp

execute if entity @e[type=armor_stand,distance=..1,tag=BrokenSpiritStatue] as @s run function vampire:vampire/spirit/spirit_modes/exit_spirit_mode

kill @e[type=armor_stand,tag=BrokenSpiritStatue]
kill @e[type=item,nbt={Item:{tag:{display:{Name:'{"color":"#999933","text":"Spirit Gargoyle"}'}}}}]
