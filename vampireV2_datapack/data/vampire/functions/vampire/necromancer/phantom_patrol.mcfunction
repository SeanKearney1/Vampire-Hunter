#  Summons a group of phantoms at the location of the vampire.
#  As the vampire's blood level increases, the size of each phantom decreases,
#  but the number in the pack increases.

# Cooldown: 3 Minutes
scoreboard players set @s VampireAbility1Cooldown 3600


############################
# L E V E L   1
############################
# 1 phantom
execute at @s[scores={Blood=100..199}] run summon phantom ~ ~5 ~ {Size:15,PersistenceRequired:1b}
############################
# L E V E L   2
############################
# 2 phantoms
execute at @s[scores={Blood=200..299}] run summon phantom ~ ~5 ~ {Size:13,PersistenceRequired:1b}
execute at @s[scores={Blood=200..299}] run summon phantom ~ ~5 ~ {Size:13,PersistenceRequired:1b}
############################
# L E V E L   3
############################
# 3 phantoms
execute at @s[scores={Blood=300..399}] run summon phantom ~ ~5 ~ {Size:11,PersistenceRequired:1b}
execute at @s[scores={Blood=300..399}] run summon phantom ~ ~5 ~ {Size:11,PersistenceRequired:1b}
execute at @s[scores={Blood=300..399}] run summon phantom ~ ~5 ~ {Size:11,PersistenceRequired:1b}
############################
# L E V E L   4
############################
# 4 phantoms
execute at @s[scores={Blood=400..499}] run summon phantom ~ ~5 ~ {Size:9,PersistenceRequired:1b}
execute at @s[scores={Blood=400..499}] run summon phantom ~ ~5 ~ {Size:9,PersistenceRequired:1b}
execute at @s[scores={Blood=400..499}] run summon phantom ~ ~5 ~ {Size:9,PersistenceRequired:1b}
execute at @s[scores={Blood=400..499}] run summon phantom ~ ~5 ~ {Size:9,PersistenceRequired:1b}
############################
# L E V E L   5
############################
# 5 phantoms
execute at @s[scores={Blood=500..599}] run summon phantom ~ ~5 ~ {Size:7,PersistenceRequired:1b}
execute at @s[scores={Blood=500..599}] run summon phantom ~ ~5 ~ {Size:7,PersistenceRequired:1b}
execute at @s[scores={Blood=500..599}] run summon phantom ~ ~5 ~ {Size:7,PersistenceRequired:1b}
execute at @s[scores={Blood=500..599}] run summon phantom ~ ~5 ~ {Size:7,PersistenceRequired:1b}
execute at @s[scores={Blood=500..599}] run summon phantom ~ ~5 ~ {Size:7,PersistenceRequired:1b}
execute at @s[scores={Blood=500..599}] run summon phantom ~ ~5 ~ {Size:7,PersistenceRequired:1b}
############################
# L E V E L   6
############################
# 6 phantoms
execute at @s[scores={Blood=600..699}] run summon phantom ~ ~5 ~ {Size:5,PersistenceRequired:1b}
execute at @s[scores={Blood=600..699}] run summon phantom ~ ~5 ~ {Size:5,PersistenceRequired:1b}
execute at @s[scores={Blood=600..699}] run summon phantom ~ ~5 ~ {Size:5,PersistenceRequired:1b}
execute at @s[scores={Blood=600..699}] run summon phantom ~ ~5 ~ {Size:5,PersistenceRequired:1b}
execute at @s[scores={Blood=600..699}] run summon phantom ~ ~5 ~ {Size:5,PersistenceRequired:1b}
execute at @s[scores={Blood=600..699}] run summon phantom ~ ~5 ~ {Size:5,PersistenceRequired:1b}
############################
# L E V E L   7
############################
# 7 phantoms
execute at @s[scores={Blood=700..799}] run summon phantom ~ ~5 ~ {Size:3,PersistenceRequired:1b}
execute at @s[scores={Blood=700..799}] run summon phantom ~ ~5 ~ {Size:3,PersistenceRequired:1b}
execute at @s[scores={Blood=700..799}] run summon phantom ~ ~5 ~ {Size:3,PersistenceRequired:1b}
execute at @s[scores={Blood=700..799}] run summon phantom ~ ~5 ~ {Size:3,PersistenceRequired:1b}
execute at @s[scores={Blood=700..799}] run summon phantom ~ ~5 ~ {Size:3,PersistenceRequired:1b}
execute at @s[scores={Blood=700..799}] run summon phantom ~ ~5 ~ {Size:3,PersistenceRequired:1b}
execute at @s[scores={Blood=700..799}] run summon phantom ~ ~5 ~ {Size:3,PersistenceRequired:1b}
############################
# L E V E L   8
############################
# 8 phantoms
execute at @s[scores={Blood=800..899}] run summon phantom ~ ~5 ~ {Size:2,PersistenceRequired:1b}
execute at @s[scores={Blood=800..899}] run summon phantom ~ ~5 ~ {Size:2,PersistenceRequired:1b}
execute at @s[scores={Blood=800..899}] run summon phantom ~ ~5 ~ {Size:2,PersistenceRequired:1b}
execute at @s[scores={Blood=800..899}] run summon phantom ~ ~5 ~ {Size:2,PersistenceRequired:1b}
execute at @s[scores={Blood=800..899}] run summon phantom ~ ~5 ~ {Size:2,PersistenceRequired:1b}
execute at @s[scores={Blood=800..899}] run summon phantom ~ ~5 ~ {Size:2,PersistenceRequired:1b}
execute at @s[scores={Blood=800..899}] run summon phantom ~ ~5 ~ {Size:2,PersistenceRequired:1b}
execute at @s[scores={Blood=800..899}] run summon phantom ~ ~5 ~ {Size:2,PersistenceRequired:1b}
############################
# L E V E L   9
############################
# 10 phantoms
execute at @s[scores={Blood=900..}] run summon phantom ~ ~5 ~ {Size:1,PersistenceRequired:1b}
execute at @s[scores={Blood=900..}] run summon phantom ~ ~5 ~ {Size:1,PersistenceRequired:1b}
execute at @s[scores={Blood=900..}] run summon phantom ~ ~5 ~ {Size:1,PersistenceRequired:1b}
execute at @s[scores={Blood=900..}] run summon phantom ~ ~5 ~ {Size:1,PersistenceRequired:1b}
execute at @s[scores={Blood=900..}] run summon phantom ~ ~5 ~ {Size:1,PersistenceRequired:1b}
execute at @s[scores={Blood=900..}] run summon phantom ~ ~5 ~ {Size:1,PersistenceRequired:1b}
execute at @s[scores={Blood=900..}] run summon phantom ~ ~5 ~ {Size:1,PersistenceRequired:1b}
execute at @s[scores={Blood=900..}] run summon phantom ~ ~5 ~ {Size:1,PersistenceRequired:1b}
execute at @s[scores={Blood=900..}] run summon phantom ~ ~5 ~ {Size:1,PersistenceRequired:1b}
execute at @s[scores={Blood=900..}] run summon phantom ~ ~5 ~ {Size:1,PersistenceRequired:1b}
############################