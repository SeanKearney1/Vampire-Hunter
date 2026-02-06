scoreboard players enable @a StartGame
scoreboard players enable @a StartAsVampire

####################################################
# They gonna fuck around, and they ain't gonna listen.
####################################################
worldborder set 32
effect give @a saturation infinite 10 true
effect give @a regeneration infinite 10 true
gamemode adventure @a
gamerule doDaylightCycle false
####################################################
####################################################

# Put after because the commands above will overide the commands disabling them.
execute as @a if score @s StartGame matches 1.. run function vampire:game_manager/game_begin