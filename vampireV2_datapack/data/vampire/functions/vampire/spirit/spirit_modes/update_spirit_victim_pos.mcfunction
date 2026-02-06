###############################################
# U P D A T E   V I C T I M   L O C A T I O N
###############################################

execute if score @s SpiritIndex = @a[team=Vampire,scores={VampireClass=3},limit=1] SpiritIndex store result score @a[team=Vampire,scores={VampireClass=3},limit=1] SpiritVictimX run data get entity @s Pos[0] 10
execute if score @s SpiritIndex = @a[team=Vampire,scores={VampireClass=3},limit=1] SpiritIndex store result score @a[team=Vampire,scores={VampireClass=3},limit=1] SpiritVictimY run data get entity @s Pos[1] 10
execute if score @s SpiritIndex = @a[team=Vampire,scores={VampireClass=3},limit=1] SpiritIndex store result score @a[team=Vampire,scores={VampireClass=3},limit=1] SpiritVictimZ run data get entity @s Pos[2] 10