#Summon giant controller
summon zombie ~ ~ ~ {Tags:["Goliath"],Invulnerable:1b,PersistenceRequired:1b,Silent:1b,active_effects:[{id:"invisibility",duration:9999999,show_particles:0b},{id:"speed",duration:9999999,amplifier:4,show_particles:0b}]}

#Summon giant
summon giant ~ ~ ~ {NoAI:1b,PersistenceRequired:1b,Tags:["Goliath"]}

#Summon Giant Hitbox
summon slime ~ ~ ~ {Tags:["Goliath"],Size:5b,Invulnerable:1b,PersistenceRequired:1b,Silent:1b,active_effects:[{id:invisibility,duration:9999999,show_particles:0b}]}

#Kill armor stand use to position giant
execute at @s run kill @e[type=armor_stand,tag=Goliath,sort=nearest,limit=1]