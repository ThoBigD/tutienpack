# Breakthrough to Tier 8: Thien Ma
execute unless entity @s[tag=luyenthe7] run tellraw @s ["",{"text":"[Ma Dao] ","color":"dark_red","bold":true},{"text":"Can dat Luyen The Tang 7 (Dia Ma) de dot pha Thien Ma!","color":"red"}]
execute unless entity @s[tag=luyenthe7] run return 0
execute if entity @s[scores={MaTu_MaKhi=..1599}] run tellraw @s ["",{"text":"[Ma Dao] ","color":"dark_red","bold":true},{"text":"Can toi thieu 1600 Ma Khi de thoat ly pham tran!","color":"red"}]
execute if entity @s[scores={MaTu_MaKhi=..1599}] run return 0

tag @s remove luyenthe0
tag @s remove luyenthe1
tag @s remove luyenthe2
tag @s remove luyenthe3
tag @s remove luyenthe4
tag @s remove luyenthe5
tag @s remove luyenthe6
tag @s remove luyenthe7
tag @s add luyenthe8
attribute @s minecraft:max_health modifier remove matu:hp_tang7
attribute @s attack_damage modifier remove matu:dmg_tang7
attribute @s armor modifier remove matu:armor_tang7
attribute @s armor_toughness modifier remove matu:toughness_tang7
attribute @s knockback_resistance modifier remove matu:kb_tang7
scoreboard players set @s MaTu_MaKhi 1600
scoreboard players set @s matu_thienma_shield_cd 0
execute at @s run playsound minecraft:entity.ender_dragon.growl master @a[distance=..16] ~ ~ ~ 1.5 0.9
execute at @s run particle dragon_breath ~ ~1 ~ 0.6 0.8 0.6 0.02 24
execute at @s run particle soul ~ ~1 ~ 0.5 0.7 0.5 0.04 16
title @s title {"text":"Thiên Ma Hóa Cảnh!","color":"dark_purple","bold":true}
title @s subtitle {"text":"Ma thể bất diệt — kế thừa quyền năng tầng dưới","color":"light_purple"}
tellraw @s ["\n",{"text":"[ĐỘT PHÁ THÀNH CÔNG] ","color":"dark_purple","bold":true},{"text":"Luyện Thể Tầng 8 - Thiên Ma. Khai mở Thiên Ma Hóa Cảnh và Hộ Thể Thiên Ma; Ma Khí tối đa tăng lên 2000.","color":"light_purple"},"\n"]