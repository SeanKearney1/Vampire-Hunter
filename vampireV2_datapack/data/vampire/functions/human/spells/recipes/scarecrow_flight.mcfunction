#####################################################
# F L I G H T   S C A R E C R O W   R E C I P E
#####################################################
# 1 Bat Blood
# 1 Phantom Membrane
# 1 Shears
# 4 Feathers
# 1 Firework
#####################################################

execute if block ~ ~ ~ minecraft:water_cauldron if entity @e[type=item,nbt={Item:{id:"minecraft:phantom_membrane"}},distance=..1] if entity @e[type=item,nbt={Item:{id:"minecraft:shears"}},distance=..1] if entity @e[type=item,nbt={Item:{id:"minecraft:feather",Count:4b}},distance=..1] if entity @e[type=item,nbt={Item:{id:"minecraft:firework_rocket"}},distance=..1] as @s at @s run function vampire:human/scarecrows/flight_scarecrow/give_scarecrow