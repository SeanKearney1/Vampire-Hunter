scoreboard players remove @s[scores={ScarecrowMedicalCooldown=1..}] ScarecrowMedicalCooldown 1
execute at @s[scores={ScarecrowMedicalCooldown=0}] run effect give @a[team=Human,distance=..16] regeneration 10 1
scoreboard players set @s[scores={ScarecrowMedicalCooldown=0}] ScarecrowMedicalCooldown 600