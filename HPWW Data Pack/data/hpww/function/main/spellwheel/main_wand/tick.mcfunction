#ran from tick.mcfunction

execute if score @s lumos_activated matches 1 if score @s SpellWheelStatus matches 0 if items entity @s weapon *[custom_data~{wand:1b}] run return run title @s actionbar [{text:"Activated Spell: ", color:white, bold:true, italic:false,},{"text":"Lumos ", color:"#ffed87", bold:false, italic:false}]