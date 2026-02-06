scoreboard players set @s VampireUseXPBottle 0

# If switch is set to 0 set it to a specific value to be detected and changed.
# (this is done instead of having a seperate switcher value to prevent the first
# command from being overided immiediatly by the second.)
# If 0 gets set to 1, next command will just set it back.
execute if score @s VampireToggleSJ matches 0 run scoreboard players set @s VampireToggleSJ 23556
execute if score @s VampireToggleSJ matches 1 run scoreboard players set @s VampireToggleSJ 0
execute if score @s VampireToggleSJ matches 23556 run scoreboard players set @s VampireToggleSJ 1


#stops speed and jump at that tick.
execute if score @s VampireToggleSJ matches 0 run effect clear @s speed
execute if score @s VampireToggleSJ matches 0 run effect clear @s jump_boost