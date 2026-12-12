# Don't overwrite the spell wheel or the Field Guide while they are open.
execute if score @s SpellWheelStatus matches 1 run return 0
execute if score @s SettingsMenuStatus matches 1 run return 0
execute if score #count hpww.lv.work matches 1.. run title @s actionbar [{text:"Level ",color:"white"},{score:{name:"@s",objective:"hpww.level"}},{text:"  +",color:"white"},{score:{name:"#count",objective:"hpww.lv.work"}},{text:" XP"}]
execute if score #count hpww.lv.work matches -2147483647..-1 run title @s actionbar [{text:"Level ",color:"white"},{score:{name:"@s",objective:"hpww.level"}},{text:"  ",color:"white"},{score:{name:"#count",objective:"hpww.lv.work"}},{text:" XP"}]
