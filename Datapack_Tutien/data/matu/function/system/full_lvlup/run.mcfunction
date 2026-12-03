# Tiến hành nâng liên tục đến tầng Luyện Thể cao nhất hiện có; không chuyển sang Luyện Khí.
execute if entity @s[tag=matu_full_lvlup_active] run tellraw @s ["",{"text":"[Ma Đạo] ","color":"dark_red","bold":true},{"text":"Quá trình lvlup đang diễn ra.","color":"red"}]
execute if entity @s[tag=matu_full_lvlup_active] run return 0
execute if entity @s[tag=luyenthe0] run scoreboard players set @s matu_full_lvlup_stage 1
execute if entity @s[tag=luyenthe1] run scoreboard players set @s matu_full_lvlup_stage 2
execute if entity @s[tag=luyenthe2] run scoreboard players set @s matu_full_lvlup_stage 3
execute if entity @s[tag=luyenthe3] run scoreboard players set @s matu_full_lvlup_stage 4
execute if entity @s[tag=luyenthe4] run scoreboard players set @s matu_full_lvlup_stage 5
execute if entity @s[tag=luyenthe5] run scoreboard players set @s matu_full_lvlup_stage 6
execute if entity @s[tag=luyenthe6] run scoreboard players set @s matu_full_lvlup_stage 7
execute if entity @s[tag=luyenthe7] run scoreboard players set @s matu_full_lvlup_stage 8
execute if entity @s[tag=luyenthe8] run scoreboard players set @s matu_full_lvlup_stage 9
execute if entity @s[tag=luyenthe9] run tellraw @s ["",{"text":"[Ma Đạo] ","color":"dark_purple","bold":true},{"text":"Bạn đã đạt tầng Luyện Thể cao nhất hiện có: tầng 9 — Tạo Hóa Hư Vô.","color":"light_purple"}]
execute if entity @s[tag=luyenthe9] run return 0
execute if entity @s[tag=tt_luyenkhi] run tellraw @s ["",{"text":"[Ma Đạo] ","color":"dark_red","bold":true},{"text":"Bạn đang ở Luyện Khí; lvlup Ma Tu không đổi cảnh giới này.","color":"red"}]
execute unless entity @s[tag=luyenthe0] unless entity @s[tag=luyenthe1] unless entity @s[tag=luyenthe2] unless entity @s[tag=luyenthe3] unless entity @s[tag=luyenthe4] unless entity @s[tag=luyenthe5] unless entity @s[tag=luyenthe6] unless entity @s[tag=luyenthe7] unless entity @s[tag=luyenthe8] run tellraw @s ["",{"text":"[Ma Đạo] ","color":"dark_red","bold":true},{"text":"Không tìm thấy tầng Luyện Thể hiện tại; lvlup không đổi cảnh giới khác.","color":"red"}]
execute if entity @s[tag=tt_luyenkhi] run return 0
execute unless entity @s[tag=luyenthe0] unless entity @s[tag=luyenthe1] unless entity @s[tag=luyenthe2] unless entity @s[tag=luyenthe3] unless entity @s[tag=luyenthe4] unless entity @s[tag=luyenthe5] unless entity @s[tag=luyenthe6] unless entity @s[tag=luyenthe7] unless entity @s[tag=luyenthe8] run return 0
scoreboard players set @s matu_full_lvlup_timer 48
tag @s add MaTu
tag @s add matu_full_lvlup_active
effect give @s minecraft:slowness 3 255 true
effect give @s minecraft:resistance 3 4 true
execute at @s run playsound minecraft:entity.warden.emerge master @a[distance=..10] ~ ~ ~ 1.5 0.8
title @s title {"text":"MA THỂ THĂNG CẤP","color":"dark_red","bold":true}
title @s subtitle {"text":"Tiếp tục đến tầng Luyện Thể 9","color":"gold"}