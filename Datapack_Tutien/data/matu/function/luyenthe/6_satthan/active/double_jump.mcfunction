scoreboard players set @s matu_double_jump_used 1
effect give @s minecraft:levitation 1 0 true
effect give @s minecraft:slow_falling 2 0 true
playsound minecraft:entity.player.attack.sweep player @s ~ ~ ~ 0.8 1.4
particle dust{color:[0.65,0.05,0.08],scale:1.0} ~ ~0.8 ~ 0.25 0.2 0.25 0.01 3
title @s actionbar {"text":"[SÁT THẦN] Nhảy lần hai","color":"dark_red","bold":true}