# Hoàn tất tại tầng cao nhất có function đột phá; không chuyển cảnh giới.
scoreboard players set @s MaTu_MaKhi 2000
scoreboard players set @s matu_full_lvlup_timer 0
scoreboard players set @s matu_full_lvlup_stage 0
tag @s remove matu_full_lvlup_active
effect clear @s minecraft:slowness
effect clear @s minecraft:resistance
title @s title {"text":"TẠO HÓA HƯ VÔ","color":"dark_purple","bold":true}
tellraw @s ["\n",{"text":"[MA ĐẠO ĐẠI THÀNH] ","color":"dark_purple","bold":true},{"text":"Đã thăng đến tầng Luyện Thể cao nhất đang có: tầng 9 — Tạo Hóa Hư Vô. Cảnh giới Luyện Khí không bị kích hoạt.","color":"light_purple"},"\n"]
