#####################################################
# B U F F   S C A R E C R O W   R E C I P E
#####################################################
# 1 Bat Blood
# 1 Potion of Vampiric Strength
# 1 Diamond
# 1 Dropper
# 1 Shield
#####################################################

execute if block ~ ~ ~ minecraft:water_cauldron if entity @e[type=item,nbt={Item:{id:"minecraft:potion",tag:{Tags:["vampiricPotionStrength"]}}},distance=..1] if entity @e[type=item,nbt={Item:{id:"minecraft:diamond"}},distance=..1] if entity @e[type=item,nbt={Item:{id:"minecraft:dropper"}},distance=..1] if entity @e[type=item,nbt={Item:{id:"minecraft:shield"}},distance=..1] as @s at @s run function vampire:human/scarecrows/buff_scarecrow/give_scarecrow