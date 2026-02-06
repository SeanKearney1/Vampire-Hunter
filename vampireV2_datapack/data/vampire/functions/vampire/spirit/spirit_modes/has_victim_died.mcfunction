execute as @e[scores={SpiritIndex=0..}] unless entity @s[scores={VampireClass=-1..}] run return 0

#if it has not returned, it failed to find the vampires victim.

# Set victim X,Y,Z to safe values, (Statue X,Y,Z)
scoreboard players operation @s SpiritVictimX = @s SpiritVampireX
scoreboard players operation @s SpiritVictimY = @s SpiritVampireY
scoreboard players operation @s SpiritVictimZ = @s SpiritVampireZ

execute as @s run function vampire:vampire/spirit/spirit_modes/exit_spirit_mode