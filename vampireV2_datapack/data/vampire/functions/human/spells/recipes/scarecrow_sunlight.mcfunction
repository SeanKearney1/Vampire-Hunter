#####################################################
# S U N L I G H T   S C A R E C R O W   R E C I P E
#####################################################
# 1 Bat Blood
# 1 Lantern
# 1 Jack o' Lantern
# 1 Torch
#####################################################

execute if block ~ ~ ~ minecraft:water_cauldron if entity @e[type=item,nbt={Item:{id:"minecraft:lantern"}},distance=..1] if entity @e[type=item,nbt={Item:{id:"minecraft:jack_o_lantern"}},distance=..1] if entity @e[type=item,nbt={Item:{id:"minecraft:torch"}},distance=..1] as @s at @s run function vampire:human/scarecrows/sunlight_scarecrow/give_scarecrow