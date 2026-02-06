########################################################
# T R I G G E R   S C O R E B O A R D S
########################################################

scoreboard objectives add StartGame trigger
scoreboard objectives add StartAsVampire trigger
scoreboard objectives add UnPauseGame trigger

########################################################
# U T I L I T Y   S C O R E B O A R D S
########################################################

scoreboard objectives add Time dummy
scoreboard objectives add DayTime dummy
scoreboard objectives add StartGameTimeStamp dummy

scoreboard objectives add IsAngryMobValid dummy
scoreboard objectives add DeadGoliath dummy

scoreboard objectives add Deaths deathCount

scoreboard objectives add Health health
scoreboard objectives add MaxHealth dummy

scoreboard objectives add GameEndFireworks dummy

########################################################
# H U M A N   S C O R E B O A R D S
########################################################

scoreboard objectives add HumanLives dummy {"text": " Lives", "color": "#1c98c9"}
scoreboard objectives modify HumanLives rendertype integer
scoreboard objectives setdisplay below_name HumanLives

scoreboard objectives add HumanDrinkPotion minecraft.used:potion

scoreboard objectives add ScarecrowMedicalCooldown dummy
scoreboard objectives add ScarecrowBloodCooldown dummy

scoreboard objectives add ScarecrowVisionAlerted dummy
scoreboard objectives add ScarecrowPlayerCount dummy

scoreboard objectives add OmnipotentSpellDuration dummy

scoreboard objectives add OmnipotentSpellX dummy
scoreboard objectives add OmnipotentSpellY dummy
scoreboard objectives add OmnipotentSpellZ dummy

########################################################
# V A M P I R E   S C O R E B O A R D S
########################################################

scoreboard objectives add VampireClass dummy

scoreboard objectives add VampireKingdex dummy

scoreboard objectives add VampireToggleSJ dummy

scoreboard objectives add VampireNULLFadeTitle dummy
scoreboard objectives add VampireNULLCrouch minecraft.custom:minecraft.sneak_time

scoreboard objectives add VampireUseSplashPotion minecraft.used:minecraft.splash_potion
scoreboard objectives add VampireUseLingerPotion minecraft.used:minecraft.lingering_potion
scoreboard objectives add VampireUseXPBottle minecraft.used:minecraft.experience_bottle

scoreboard objectives add VampireHungerLevel food

scoreboard objectives add FangCooldown dummy

scoreboard objectives add VampireUsedRocket minecraft.used:minecraft.firework_rocket

scoreboard objectives add VampireAbility1Cooldown dummy
scoreboard objectives add VampireAbility2Cooldown dummy
scoreboard objectives add VampireAbility3Cooldown dummy

scoreboard objectives add VampireAbility1Duration dummy
scoreboard objectives add VampireAbility2Duration dummy
scoreboard objectives add VampireAbility3Duration dummy

scoreboard objectives add VampireSpiritAbility1Duration dummy
scoreboard objectives add VampireSpiritAbility2Duration dummy

scoreboard objectives add VampireUltimateDuration dummy

scoreboard objectives add VampireAbility1Enabled dummy
scoreboard objectives add VampireAbility2Enabled dummy
scoreboard objectives add VampireAbility3Enabled dummy

scoreboard objectives add VampireUsedUltimate dummy
scoreboard objectives add VampireUltimateEnabled dummy

scoreboard objectives add VampireFlightDisabled dummy

scoreboard objectives add Blood dummy
scoreboard objectives add BloodDivider dummy

scoreboard objectives add GargoyleVisionAlerted dummy

scoreboard objectives add Plague dummy
scoreboard objectives add PlagueBlindessCooldown dummy
scoreboard objectives add PlaguePoisonCooldown dummy
scoreboard objectives add PlagueImmunityCooldown dummy

scoreboard objectives add BlackDeath dummy
scoreboard objectives add BlackDeathDamageCooldown dummy

scoreboard objectives add OneMoreHit dummy
scoreboard objectives add OneMoreHitHealthTracker dummy
scoreboard objectives add OneMoreHitMaxHealth dummy

scoreboard objectives add ExplosivePunchStatus dummy
scoreboard objectives add ExplosivePunch custom:damage_dealt

scoreboard objectives add SpiritIndex dummy
scoreboard objectives add SpiritStatueIndex dummy
scoreboard objectives add SpiritMode dummy
scoreboard objectives add SpiritStatueInCastle dummy
scoreboard objectives add AdvancedSpiritMode dummy

scoreboard objectives add SpiritCrouch minecraft.custom:minecraft.sneak_time
scoreboard objectives add SpiritCrouchTracker dummy
scoreboard objectives add SpiritControl dummy

scoreboard objectives add SpiritVictimX dummy
scoreboard objectives add SpiritVictimY dummy
scoreboard objectives add SpiritVictimZ dummy

scoreboard objectives add SpiritVampireX dummy
scoreboard objectives add SpiritVampireY dummy
scoreboard objectives add SpiritVampireZ dummy