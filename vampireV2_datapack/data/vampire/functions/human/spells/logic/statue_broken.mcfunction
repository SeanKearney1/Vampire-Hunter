
execute store result storage vampire:omnipotent_temp X int 0.1 run scoreboard players get @s OmnipotentSpellX
execute store result storage vampire:omnipotent_temp Y int 0.1 run scoreboard players get @s OmnipotentSpellY
execute store result storage vampire:omnipotent_temp Z int 0.1 run scoreboard players get @s OmnipotentSpellZ

function vampire:macros/macro_summon_armor_stand with storage vampire:omnipotent_temp
function vampire:macros/macro_tp_selector_s with storage vampire:omnipotent_temp

execute if entity @e[type=armor_stand,distance=..1,tag=BrokenSpiritStatue] as @s run scoreboard players set @s OmnipotentSpellDuration 2

kill @e[type=armor_stand,tag=BrokenSpiritStatue]
kill @e[type=item,nbt={Item:{id:"minecraft:player_head"}},sort=nearest,limit=1]
kill @e[type=item,nbt={Item:{tag:{display:{Name:'{"color":"#999933","text":"Omnipotent Statue"}'}}}}]
