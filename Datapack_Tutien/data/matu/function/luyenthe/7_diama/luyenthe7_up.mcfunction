# Breakthrough to Tier 7: Dia Ma
execute unless entity @s[tag=luyenthe6] run tellraw @s ["",{"text":"[Ma Dao] ","color":"dark_red","bold":true},{"text":"Can dat Luyen The Tang 6 (Sat Than) de dot pha Dia Ma!","color":"red"}]
execute unless entity @s[tag=luyenthe6] run return 0
execute if entity @s[scores={MaTu_MaKhi=..1199}] run tellraw @s ["",{"text":"[Ma Dao] ","color":"dark_red","bold":true},{"text":"Can toi thieu 1200 Ma Khi de ket noi voi dia mach!","color":"red"}]
execute if entity @s[scores={MaTu_MaKhi=..1199}] run return 0

tag @s remove luyenthe0
tag @s remove luyenthe1
tag @s remove luyenthe2
tag @s remove luyenthe3
tag @s remove luyenthe4
tag @s remove luyenthe5
tag @s remove luyenthe6
tag @s add luyenthe7
attribute @s minecraft:max_health modifier remove matu:hp_tang6
attribute @s attack_damage modifier remove matu:dmg_tang6
attribute @s armor modifier remove matu:armor_tang6
attribute @s armor_toughness modifier remove matu:toughness_tang6
attribute @s knockback_resistance modifier remove matu:kb_tang6
scoreboard players set @s MaTu_MaKhi 1200
scoreboard players set @s matu_diama_timer 0
scoreboard players set @s matu_huyette_cooldown 0
execute at @s run playsound minecraft:entity.warden.emerge master @a[distance=..12] ~ ~ ~ 1.4 0.8
execute at @s run particle dust{color:[0.16,0.03,0.01],scale:2.5} ~ ~0.2 ~ 0.7 0.1 0.7 0.04 20
execute at @s run particle soul ~ ~1 ~ 0.4 0.7 0.4 0.04 12
title @s title {"text":"Địa Ma Giáng Thế!","color":"dark_red","bold":true}
title @s subtitle {"text":"Địa mạch nhập thể — khai mở Huyết Tế","color":"gold"}
tellraw @s ["\n",{"text":"[ĐỘT PHÁ THÀNH CÔNG] ","color":"dark_red","bold":true},{"text":"Luyện Thể Tầng 7 - Địa Ma. Địa Mạch Ma Thể đã thức tỉnh; F sau khi đánh trúng để Huyết Tế, hoán đổi lượng máu! Ma Khí tối đa tăng lên 1600.","color":"gold"},"\n"]
