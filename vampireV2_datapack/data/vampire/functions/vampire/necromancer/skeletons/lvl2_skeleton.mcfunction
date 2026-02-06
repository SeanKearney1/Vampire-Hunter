summon skeleton ~ ~ ~ {Tags:["NewSkeletonPatrol"]}
loot replace entity @e[type=skeleton,tag=NewSkeletonPatrol] armor.chest loot vampire:skeleton_patrol_chest_lvl2
loot replace entity @e[type=skeleton,tag=NewSkeletonPatrol] armor.legs loot vampire:skeleton_patrol_leggings_lvl2
loot replace entity @e[type=skeleton,tag=NewSkeletonPatrol] armor.feet loot vampire:skeleton_patrol_boots_lvl2
loot replace entity @e[type=skeleton,tag=NewSkeletonPatrol] weapon.mainhand loot vampire:skeleton_patrol_weapon_lvl2

loot replace entity @e[type=skeleton,tag=NewSkeletonPatrol] armor.head loot vampire:skeleton_patrol_helmet_lvl2
# Mojang why?
item replace entity @e[type=skeleton,tag=NewSkeletonPatrol] weapon.offhand with air
execute if predicate vampire:3_100 run item replace entity @e[type=skeleton,tag=NewSkeletonPatrol] weapon.offhand with shield{BlockEntityTag:{Base:4,Patterns:[{Pattern:cbo,Color:13},{Pattern:cs,Color:14},{Pattern:flo,Color:15},{Pattern:sku,Color:0}]}}
tag @e[type=skeleton,tag=NewSkeletonPatrol] remove NewSkeletonPatrol