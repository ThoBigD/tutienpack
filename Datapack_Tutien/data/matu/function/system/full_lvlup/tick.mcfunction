# Bộ đếm chuỗi lvlup; mỗi tầng được xử lý cách nhau 48 tick.
scoreboard players remove @s matu_full_lvlup_timer 1
effect give @s minecraft:slowness 3 255 true
effect give @s minecraft:resistance 3 4 true
execute at @s run particle dust{color:[0.45,0.0,0.0],scale:1.8} ~ ~1 ~ 0.35 0.5 0.35 0.02 5
execute at @s run particle soul ~ ~0.8 ~ 0.25 0.4 0.25 0.02 2
execute if score @s matu_full_lvlup_timer matches ..0 run function matu:system/full_lvlup/advance
