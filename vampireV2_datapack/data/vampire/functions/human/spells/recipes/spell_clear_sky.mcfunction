#################################################################
# C L E A R   S K Y   P O T I O N   S P E L L   R E C I P E
#################################################################
# 1 Bat Blood
# 1 Torch
# 1 Lantern
# 1 Wheat Seeds
#################################################################


execute if block ~ ~ ~ minecraft:water_cauldron if entity @e[type=item,nbt={Item:{id:"minecraft:torch"}},distance=..1] if entity @e[type=item,nbt={Item:{id:"minecraft:lantern"}},distance=..1] if entity @e[type=item,nbt={Item:{id:"minecraft:wheat_seeds"}},distance=..1] as @s at @s run function vampire:human/spells/logic/spell_clear_sky
