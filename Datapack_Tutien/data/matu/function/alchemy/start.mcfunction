execute if entity @s[scores={MaTu_MaKhi=..299}] run tellraw @s ["",{"text":"[Lò Luyện Đan Ma Tu] ","color":"dark_red","bold":true},{"text":"Cần 300 Ma Khí để luyện Huyết Ma Đan.","color":"red"}]
execute if entity @s[scores={MaTu_MaKhi=..299}] run return 0
execute if entity @s[tag=matu_brewing] run return 0
execute unless items entity @s inventory *[custom_data~{matu:{id:"huyet_lien"}}] run tellraw @s ["",{"text":"[Lò Luyện Đan] ","color":"dark_red","bold":true},{"text":"Thiếu Huyết Liên.","color":"red"}]
execute unless items entity @s inventory *[custom_data~{matu:{id:"huyet_lien"}}] run return 0
execute unless items entity @s inventory *[custom_data~{matu:{id:"u_minh_thao"}}] run tellraw @s ["",{"text":"[Lò Luyện Đan] ","color":"dark_red","bold":true},{"text":"Thiếu U Minh Thảo.","color":"red"}]
execute unless items entity @s inventory *[custom_data~{matu:{id:"u_minh_thao"}}] run return 0
execute unless items entity @s inventory *[custom_data~{matu:{id:"ma_cot_phan"}}] run tellraw @s ["",{"text":"[Lò Luyện Đan] ","color":"dark_red","bold":true},{"text":"Thiếu Ma Cốt Phấn.","color":"red"}]
execute unless items entity @s inventory *[custom_data~{matu:{id:"ma_cot_phan"}}] run return 0
clear @s minecraft:paper[custom_data~{matu:{id:"huyet_lien"}}] 1
clear @s minecraft:paper[custom_data~{matu:{id:"u_minh_thao"}}] 1
clear @s minecraft:paper[custom_data~{matu:{id:"ma_cot_phan"}}] 1
tag @s add matu_brewing
scoreboard players set @s matu_brew_timer 60
title @s actionbar {"text":"Lò Ma Tu đang ngưng luyện Huyết Ma Đan...","color":"dark_red"}
playsound minecraft:block.brewing_stand.brew master @s ~ ~ ~ 0.8 0.7
