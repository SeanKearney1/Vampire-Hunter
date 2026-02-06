
#Teleport Humans and Vampires if resppective bases are unplaced.
$execute if data storage vampire:game_stats { IsPlacedCastle:0b } run tp @a[team=Vampire] $(VX) $(PlayerY) $(VZ)
$execute if data storage vampire:game_stats { IsPlacedHouse:0b } run tp @a[team=Human] $(HX) $(PlayerY) $(HZ)