summon skeleton ~ ~ ~ {Tags:["NewSkeletonPatrol"]}
loot replace entity @e[type=skeleton,tag=NewSkeletonPatrol] armor.chest loot vampire:skeleton_patrol_chest_lvl1
loot replace entity @e[type=skeleton,tag=NewSkeletonPatrol] armor.legs loot vampire:skeleton_patrol_leggings_lvl1
loot replace entity @e[type=skeleton,tag=NewSkeletonPatrol] armor.feet loot vampire:skeleton_patrol_boots_lvl1
loot replace entity @e[type=skeleton,tag=NewSkeletonPatrol] weapon.mainhand loot vampire:skeleton_patrol_weapon_lvl1

loot replace entity @e[type=skeleton,tag=NewSkeletonPatrol] armor.head loot vampire:skeleton_patrol_helmet_lvl1
# Mojang why?
item replace entity @e[type=skeleton,tag=NewSkeletonPatrol] weapon.offhand with air
tag @e[type=skeleton,tag=NewSkeletonPatrol] remove NewSkeletonPatrol