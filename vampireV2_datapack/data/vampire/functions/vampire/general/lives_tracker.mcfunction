#######################################
# L I V E S   T R A C K E R
#######################################
scoreboard players operation @s Blood /= @s BloodDivider
execute as @s[scores={VampireKingdex=1..}] run function vampire:vampire/general/king_vampire/dead_king_vampire
scoreboard players set @s VampireAbility1Cooldown 0
scoreboard players set @s VampireAbility2Cooldown 0
scoreboard players set @s VampireAbility3Cooldown 0
scoreboard players set @s VampireAbility1Duration 0
scoreboard players set @s VampireAbility2Duration 0
scoreboard players set @s VampireAbility3Duration 0
scoreboard players set @s VampireUltimateEnabled 0
scoreboard players set @s VampireUsedUltimate 0
scoreboard players set @s VampireUseLingerPotion 0
scoreboard players set @s VampireClass -1
scoreboard players set @s VampireNULLFadeTitle 0
scoreboard players set @s VampireNULLCrouch 0
scoreboard players set @s OneMoreHit 0
scoreboard players set @s SpiritMode 0
execute if data storage vampire:game_stats {isCoffinAlive:0b} at @s run function vampire:game_manager/convert_ghost
scoreboard players set @s Deaths 0
#######################################