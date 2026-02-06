#####################################################
# B L O O D  S C A R E C R O W   R E C I P E
#####################################################
# 1 Bat Blood
# 1 Iron Hoe 
# 1 Redstone Dust
#####################################################

execute if block ~ ~ ~ minecraft:water_cauldron if entity @e[type=item,nbt={Item:{id:"minecraft:iron_hoe"}},distance=..1] if entity @e[type=item,nbt={Item:{id:"minecraft:redstone"}},distance=..1] as @s at @s run function vampire:human/scarecrows/blood_scarecrow/give_scarecrow



#give @p minecraft:shield[base_color="white",banner_patterns=[{"pattern":"curly_border","color":"light_gray"},{"pattern":"stripe_center","color":"gray"},{"pattern":"flower","color":"black"},{"pattern":"skull","color":"white"}]] 1

