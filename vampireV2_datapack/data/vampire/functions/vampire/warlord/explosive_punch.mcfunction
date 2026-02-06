#######################
# C O O L D O W N
#######################
# Cooldown: 15 minutes
# Duration: <1 second

scoreboard players set @s VampireAbility3Cooldown 18000
scoreboard players set @s[scores={VampireAbility3Duration=0}] ExplosivePunchStatus 0
scoreboard players set @s[scores={VampireAbility3Duration=0}] VampireAbility3Duration 14

#############################################
# P A R T I C L E S   A N D   S O U N D
#############################################
execute as @s[scores={VampireAbility3Duration=14}] at @s run particle explosion_emitter ~ ~ ~
execute as @s[scores={VampireAbility3Duration=14}] at @s run playsound entity.generic.explode block @a ~ ~ ~ 100 0.5

##############################
# F I N D   V I C T I M S
##############################
# Tag all valid victims and
# summon armor stands on them.
execute as @s[scores={VampireAbility3Duration=14}] at @s as @e[team=!Vampire,team=!Ghost,type=#vampire:plague,distance=..8] at @s run tag @s add ExplosivePunchVictim
execute as @s[scores={VampireAbility3Duration=14}] at @e[tag=ExplosivePunchVictim] run summon armor_stand ~ ~ ~ {Invisible:1b,Invulnerable:1b,NoGravity:1b,Tags:[ExplosivePunchArmorStand]}

######################################
# D E A L   D A M A G E
######################################
execute at @s[scores={VampireAbility3Duration=14}] as @e[distance=0..0.99,tag=ExplosivePunchVictim] run damage @s 10 minecraft:explosion by @a[team=Vampire,scores={VampireClass=2,VampireAbility3Duration=1..},sort=nearest,limit=1]
execute at @s[scores={VampireAbility3Duration=14}] as @e[distance=1..1.99,tag=ExplosivePunchVictim] run damage @s 8 minecraft:explosion by @a[team=Vampire,scores={VampireClass=2,VampireAbility3Duration=1..},sort=nearest,limit=1]
execute at @s[scores={VampireAbility3Duration=14}] as @e[distance=2..2.99,tag=ExplosivePunchVictim] run damage @s 6 minecraft:explosion by @a[team=Vampire,scores={VampireClass=2,VampireAbility3Duration=1..},sort=nearest,limit=1]
execute at @s[scores={VampireAbility3Duration=14}] as @e[distance=3..3.99,tag=ExplosivePunchVictim] run damage @s 5 minecraft:explosion by @a[team=Vampire,scores={VampireClass=2,VampireAbility3Duration=1..},sort=nearest,limit=1]
execute at @s[scores={VampireAbility3Duration=14}] as @e[distance=4..4.99,tag=ExplosivePunchVictim] run damage @s 4 minecraft:explosion by @a[team=Vampire,scores={VampireClass=2,VampireAbility3Duration=1..},sort=nearest,limit=1]
execute at @s[scores={VampireAbility3Duration=14}] as @e[distance=5..5.99,tag=ExplosivePunchVictim] run damage @s 3 minecraft:explosion by @a[team=Vampire,scores={VampireClass=2,VampireAbility3Duration=1..},sort=nearest,limit=1]
execute at @s[scores={VampireAbility3Duration=14}] as @e[distance=6..6.99,tag=ExplosivePunchVictim] run damage @s 2 minecraft:explosion by @a[team=Vampire,scores={VampireClass=2,VampireAbility3Duration=1..},sort=nearest,limit=1]
execute at @s[scores={VampireAbility3Duration=14}] as @e[distance=7..7.99,tag=ExplosivePunchVictim] run damage @s 1 minecraft:explosion by @a[team=Vampire,scores={VampireClass=2,VampireAbility3Duration=1..},sort=nearest,limit=1]


######################################
# D E A L   "" K N O C K B A C K ""
######################################
# Move armor stand
execute as @e[type=armor_stand,tag=ExplosivePunchArmorStand] at @s run tp @s ^ ^ ^-1.25 facing entity @a[team=Vampire,scores={VampireClass=2,VampireAbility3Duration=1..},sort=nearest,limit=1]
execute as @e[type=armor_stand,tag=ExplosivePunchArmorStand] at @s run tp @s ~ ~0.3 ~
# Move victim to armor stand
execute as @e[tag=ExplosivePunchVictim] at @s run tp @s @e[type=armor_stand,tag=ExplosivePunchArmorStand,sort=nearest,limit=1]

#Break anything around the victims
execute at @e[tag=ExplosivePunchVictim] run fill ~1 ~2 ~1 ~-1 ~ ~-1 air destroy

#########################################
# D I S A B L E   D O U B L E  R U N
#########################################
scoreboard players remove @s[scores={VampireAbility3Duration=14,VampireAbility3Cooldown=1..}] VampireAbility3Cooldown 1
scoreboard players remove @s[scores={VampireAbility3Duration=14,VampireAbility3Duration=1..}] VampireAbility3Duration 1
##################
# F I N I S H
##################
# Kill armor stands
execute as @s[scores={VampireAbility3Duration=1}] run kill @e[type=armor_stand,tag=ExplosivePunchArmorStand]
#Remove tags
execute as @s[scores={VampireAbility3Duration=1}] run tag @e[tag=ExplosivePunchVictim] remove ExplosivePunchVictim