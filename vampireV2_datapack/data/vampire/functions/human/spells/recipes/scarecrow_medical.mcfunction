#####################################################
# M E D I C A L  S C A R E C R O W   R E C I P E
#####################################################
# 1 Bat Blood
# 1 Potion of Vampiric Strength
# 1 Milk Bucket
# 1 Leather
# 1 Bone Meal
#####################################################

execute if block ~ ~ ~ minecraft:water_cauldron if entity @e[type=item,nbt={Item:{id:"minecraft:potion",tag:{Tags:["vampiricPotionStrength"]}}},distance=..1] if entity @e[type=item,nbt={Item:{id:"minecraft:milk_bucket"}},distance=..1] if entity @e[type=item,nbt={Item:{id:"minecraft:leather"}},distance=..1] if entity @e[type=item,nbt={Item:{id:"minecraft:bone_meal"}},distance=..1] as @s at @s run function vampire:human/scarecrows/medical_scarecrow/give_scarecrow