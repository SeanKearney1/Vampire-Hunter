scoreboard players set @s[scores={VampireSpiritAbility1Duration=0}] VampireSpiritAbility1Duration 5

execute if score @s VampireSpiritAbility1Duration matches 5 store result storage vampire:spirit_temp X int 0.1 run scoreboard players get @s SpiritVampireX
execute if score @s VampireSpiritAbility1Duration matches 5 store result storage vampire:spirit_temp Y int 0.1 run scoreboard players get @s SpiritVampireY
execute if score @s VampireSpiritAbility1Duration matches 5 store result storage vampire:spirit_temp Z int 0.1 run scoreboard players get @s SpiritVampireZ

# Updates vampires statue location to where they are so they don't teleport back.
execute as @s[scores={VampireSpiritAbility1Duration=5}] store result score @s SpiritVampireX run data get entity @s Pos[0] 10
execute as @s[scores={VampireSpiritAbility1Duration=5}] store result score @s SpiritVampireY run data get entity @s Pos[1] 10
execute as @s[scores={VampireSpiritAbility1Duration=5}] store result score @s SpiritVampireZ run data get entity @s Pos[2] 10

# Forceload spirit statue chunk to kill the statue.
execute as @s[scores={VampireSpiritAbility1Duration=5}] run function vampire:macros/macro_forceload_add with storage vampire:spirit_temp

# Kill statue
execute as @e[type=armor_stand,scores={SpiritStatueIndex=0..}] if score @s SpiritStatueIndex = @a[team=Vampire,scores={VampireClass=3,VampireSpiritAbility1Duration=1..},limit=1] SpiritIndex run kill @s


# Finds and kills victim
execute as @s[scores={VampireSpiritAbility1Duration=1}] as @e[type=#vampire:possessable,scores={SpiritIndex=0..}] unless entity @s[scores={VampireClass=-1..}] if score @s SpiritIndex = @a[team=Vampire,scores={VampireClass=3,VampireSpiritAbility1Duration=1..},limit=1] SpiritIndex run kill @s


# Un-forceloads chunk
execute as @s[scores={VampireSpiritAbility1Duration=1}] run function vampire:macros/macro_forceload_remove with storage vampire:spirit_temp

# Remove temporary data storage.
execute as @s[scores={VampireSpiritAbility1Duration=1}] run data remove storage vampire:spirit_temp X
execute as @s[scores={VampireSpiritAbility1Duration=1}] run data remove storage vampire:spirit_temp Y
execute as @s[scores={VampireSpiritAbility1Duration=1}] run data remove storage vampire:spirit_temp Z


#Clears Weakness from Toggle Control Mode.
execute if entity @s[scores={SpiritControl=0}] run effect clear @s weakness