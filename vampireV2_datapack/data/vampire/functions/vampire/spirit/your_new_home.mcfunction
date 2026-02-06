# Cooldown: 20 Minutes
scoreboard players set @s VampireAbility3Cooldown 24000

# Getting coords of victim to forceload chun kin case victim is not loaded.
execute if score @s VampireAbility3Duration matches 5 run execute store result storage vampire:spirit_victim_temp X int 0.1 run scoreboard players get @s SpiritVictimX
execute if score @s VampireAbility3Duration matches 5 run execute store result storage vampire:spirit_victim_temp Z int 0.1 run scoreboard players get @s SpiritVictimZ

# Setting a identifier for this vampire to be found more accurately
scoreboard players set @s[scores={VampireAbility3Duration=0}] VampireAbility3Duration 5
execute if score @s VampireAbility3Duration matches 5 run function vampire:macros/macro_forceload_add with storage vampire:spirit_victim_temp

# Finding and teleporting victim (if one.)
execute as @e[scores={SpiritIndex=0..}] unless entity @s[scores={VampireClass=-1..}] if score @s SpiritIndex = @a[team=Vampire,scores={VampireClass=3,VampireAbility3Duration=1..},limit=1] SpiritIndex as @s run function vampire:macros/macro_tp_selector_s with storage vampire:vampire_castle_pos

# Removing identifier and un-forceloading chunk.
execute if score @s VampireAbility3Duration matches 1 run function vampire:macros/macro_forceload_remove with storage vampire:spirit_victim_temp

# If accessed from a "Spirit Mode", exit Spirit Mode.
execute if score @s SpiritMode matches 1.. run function vampire:vampire/spirit/spirit_modes/exit_spirit_mode

# Removing temporary storage.
execute if score @s VampireAbility3Duration matches 1 run data remove storage vampire:spirit_victim_temp X
execute if score @s VampireAbility3Duration matches 1 run data remove storage vampire:spirit_victim_temp Z
