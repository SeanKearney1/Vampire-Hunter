#  Summons a group of skeletons at the location of the vampire.
#  As the vampire's blood level increases, the size of the group and the,
#  quality of their armor/weapon increases.

# Cooldown: 6 Minutes
scoreboard players set @s VampireAbility2Cooldown 7200

############################
# L E V E L   1
############################
#  3 Skeletons
#  Rare leather armor, extremely rare iron.
#  Mostly no armor.
execute at @s[scores={Blood=400..599}] run function vampire:vampire/necromancer/skeletons/lvl1_skeleton
execute at @s[scores={Blood=400..599}] run function vampire:vampire/necromancer/skeletons/lvl1_skeleton
execute at @s[scores={Blood=400..599}] run function vampire:vampire/necromancer/skeletons/lvl1_skeleton
############################
# L E V E L   2
############################
#  4 Skeletons
#  Common leather armor, uncommon iron, rare chain, extremely rare enchants.
#  Mostly leather and iron armor.
execute at @s[scores={Blood=600..799}] run function vampire:vampire/necromancer/skeletons/lvl2_skeleton
execute at @s[scores={Blood=600..799}] run function vampire:vampire/necromancer/skeletons/lvl2_skeleton
execute at @s[scores={Blood=600..799}] run function vampire:vampire/necromancer/skeletons/lvl2_skeleton
execute at @s[scores={Blood=600..799}] run function vampire:vampire/necromancer/skeletons/lvl2_skeleton
############################
# L E V E L   3
############################
#  5 Skeletons
#  Common iron, uncommon chain, rare diamand, rare enchants.
#  Mostly iron and chain armor.
execute at @s[scores={Blood=800..}] run function vampire:vampire/necromancer/skeletons/lvl3_skeleton
execute at @s[scores={Blood=800..}] run function vampire:vampire/necromancer/skeletons/lvl3_skeleton
execute at @s[scores={Blood=800..}] run function vampire:vampire/necromancer/skeletons/lvl3_skeleton
execute at @s[scores={Blood=800..}] run function vampire:vampire/necromancer/skeletons/lvl3_skeleton
execute at @s[scores={Blood=800..}] run function vampire:vampire/necromancer/skeletons/lvl3_skeleton