scoreboard players set @s VampireAbility1Duration 1

execute at @s run summon armor_stand ^ ^ ^1 {Tags:["NewVesselArmorStand"],Invisible:1b}

#For validating teleport
data merge storage vampire:spirit_temp {HasValidVictim:0b}
#############################################################
# R E S E T I N G   O L D   V I C T I M   ( I F   O N E )
#############################################################

# First this command makes sure that there is a valid option
# that the vampire is selecting, (even if it is the same victim)
# Next it finds the old victim (if any) and clears it's SpiritIndex.
execute at @e[type=armor_stand,tag=NewVesselArmorStand] as @e[team=!Ghost,team=!Vampire,type=#vampire:possessable,distance=..3,limit=1,sort=nearest] run tag @s add NewVessel
tag @e[tag=NewVessel] add SpiritVictim
execute at @e[type=armor_stand,tag=NewVesselArmorStand] if entity @e[tag=NewVessel,distance=..6,sort=nearest] as @e[type=#vampire:possessable,scores={SpiritIndex=0..},tag=SpiritVictim] if score @s SpiritIndex = @a[team=Vampire,scores={VampireClass=3,VampireAbility1Duration=1},limit=1] SpiritIndex run function vampire:vampire/spirit/spirit_modes/relinquish_victim



########################
# N E W   V I C T I M
########################

# Updating victims SpiritIndex
scoreboard players operation @e[tag=NewVessel,sort=nearest,distance=..7,limit=1] SpiritIndex = @s SpiritIndex
# New victim is now on the vampire team so they don't attack the vampire.
team join Vampire @e[tag=NewVessel,sort=nearest,distance=..7,limit=1]
# Victim is now persistant.
data merge entity @e[tag=NewVessel,sort=nearest,distance=..7,limit=1] {PersistenceRequired:1b}


# Updating victim Pos becasue vampire is about to teleport to them.
execute as @e[tag=NewVessel,distance=..7,sort=nearest,limit=1] run function vampire:vampire/spirit/spirit_modes/update_spirit_victim_pos
# Teleporting vampire to new victim.
execute if entity @e[tag=NewVessel,distance=..7] run tp @a[team=Vampire,scores={VampireClass=3,VampireAbility1Duration=1},limit=1] @e[type=#vampire:possessable,tag=NewVessel,sort=nearest,limit=1]




# Remove tag and armor stand
tag @e[type=#vampire:possessable,tag=NewVessel,sort=nearest,limit=1] remove NewVessel
kill @e[type=armor_stand,tag=NewVesselArmorStand]

