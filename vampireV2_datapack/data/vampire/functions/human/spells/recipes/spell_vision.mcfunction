#################################################################
# V I S I O N   P O T I O N   S P E L L   R E C I P E
#################################################################
# 1 Bat Blood
# 1 Bone Meal
# 1 Spider Eye
#################################################################

execute if block ~ ~ ~ minecraft:water_cauldron if entity @e[type=item,nbt={Item:{id:"minecraft:bone_meal"}},distance=..1] if entity @e[type=item,nbt={Item:{id:"minecraft:spider_eye"}},distance=..1] as @s at @s run function vampire:human/spells/logic/spell_vision
