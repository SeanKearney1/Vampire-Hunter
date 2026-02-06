scoreboard players set @s Blood 0
scoreboard players set @s BloodDivider 4
scoreboard players set @s VampireClass -1
scoreboard players set @s VampireNULLFadeTitle 0
scoreboard players set @s VampireNULLCrouch 0
scoreboard players set @s VampireUsedRocket 0
scoreboard players set @s VampireAbility1Cooldown 0
scoreboard players set @s VampireAbility2Cooldown 0
scoreboard players set @s VampireAbility3Cooldown 0
scoreboard players set @s VampireAbility1Duration 0
scoreboard players set @s VampireAbility2Duration 0
scoreboard players set @s VampireAbility3Duration 0
scoreboard players set @s VampireUltimateDuration 0
scoreboard players set @s VampireUsedUltimate 0
scoreboard players set @s VampireUltimateEnabled 0
scoreboard players set @s VampireToggleSJ 1
scoreboard players set @s FangCooldown 0
scoreboard players set @s VampireFlightDisabled 0
scoreboard players set @s GargoyleVisionAlerted 0
scoreboard players set @s VampireKingdex 0
scoreboard players set @s ExplosivePunchStatus 0
scoreboard players set @s ExplosivePunch 0
scoreboard players set @s SpiritMode 0
scoreboard players set @s SpiritControl 0
scoreboard players set @s SpiritStatueInCastle 1
scoreboard players set @s VampireSpiritAbility1Duration 0
scoreboard players set @s VampireSpiritAbility2Duration 0

#Spirit Possesion Index
execute store result score @s SpiritIndex run data get storage vampire:game_stats SpiritIndex
scoreboard players add @s SpiritIndex 1
execute store result storage vampire:game_stats SpiritIndex int 1 run scoreboard players get @s SpiritIndex