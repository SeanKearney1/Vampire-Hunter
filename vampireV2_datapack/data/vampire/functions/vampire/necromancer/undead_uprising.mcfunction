#  Summons a group of phantoms at the location of the vampire.
#  As the vampire's blood level increases, the size of each phantom decreases,
#  but the number in the pack increases.

# Cooldown: 20 Minutes
scoreboard players set @s[scores={VampireAbility3Cooldown=0}] VampireAbility3Cooldown 24000
scoreboard players set @s[scores={VampireAbility3Duration=0}] VampireAbility3Duration 60

execute as @e[type=#vampire:undead] run function vampire:vampire/necromancer/uprise_undead
#                                 ,nbt={PersistenceRequired:0b}
