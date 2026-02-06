#####################################################
# V I S I O N   S C A R E C R O W   R E C I P E
#####################################################
# 1 Bat Blood
# 1 Spider Eye
# 1 Chain
# 1 Ender Pearl
#####################################################

execute if block ~ ~ ~ minecraft:water_cauldron if entity @e[type=item,nbt={Item:{id:"minecraft:spider_eye"}},distance=..1] if entity @e[type=item,nbt={Item:{id:"minecraft:chain"}},distance=..1] if entity @e[type=item,nbt={Item:{id:"minecraft:ender_pearl"}},distance=..1] as @s at @s run function vampire:human/scarecrows/vision_scarecrow/give_scarecrow