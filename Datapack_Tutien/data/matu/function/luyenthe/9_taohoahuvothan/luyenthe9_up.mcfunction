execute unless entity @s[tag=luyenthe8] run tellraw @s ["",{"text":"[Ma Đạo] ","color":"dark_purple","bold":true},{"text":"Cần đạt Luyện Thể tầng 8 — Thiên Ma để bước vào tầng 9.","color":"red"}]
execute unless entity @s[tag=luyenthe8] run return 0
execute if entity @s[scores={MaTu_MaKhi=..1999}] run tellraw @s ["",{"text":"[Ma Đạo] ","color":"dark_purple","bold":true},{"text":"Cần tối thiểu 2000 Ma Khí để đột phá Tạo Hóa Hư Vô.","color":"red"}]
execute if entity @s[scores={MaTu_MaKhi=..1999}] run return 0
tag @s remove luyenthe8
tag @s add luyenthe9
attribute @s minecraft:max_health modifier remove matu:hp_tang8
attribute @s attack_damage modifier remove matu:dmg_tang8
attribute @s armor modifier remove matu:armor_tang8
attribute @s armor_toughness modifier remove matu:toughness_tang8
attribute @s knockback_resistance modifier remove matu:kb_tang8
scoreboard players set @s MaTu_MaKhi 2000
scoreboard players set @s matu_t9_tick 0
scoreboard players set @s matu_t9_cooldown 0
playsound minecraft:entity.ender_dragon.growl master @a[distance=..20] ~ ~ ~ 1.2 0.7
particle dust{color:[0.32,0.0,0.25],scale:2.4} ~ ~1 ~ 0.5 0.7 0.5 0.02 12
title @s title {"text":"TẠO HÓA HƯ VÔ","color":"dark_purple","bold":true}
title @s subtitle {"text":"Vạn Hồn Bất Diệt — tầng cuối","color":"light_purple"}
tellraw @s ["\n",{"text":"[ĐỘT PHÁ TẦNG CUỐI] ","color":"dark_purple","bold":true},{"text":"Luyện Thể tầng 9 — Tạo Hóa Hư Vô. Khai mở hồi phục, tụ Ma Khí và một lần cứu mạng mỗi 60 giây.","color":"light_purple"},"\n"]