# ==================== ĐỘT PHÁ LÊN LUYỆN THỂ TẦNG 3: ĐOẠN CỐT ====================

# 1. Chuyển đổi cảnh giới
tag @s remove luyenthe0
tag @s remove luyenthe1
tag @s remove luyenthe2
tag @s add luyenthe3

# 2. Xóa bỏ modifier thuộc tính của tầng 1 và tầng 2
attribute @s minecraft:max_health modifier remove matu:hp_tang1
attribute @s minecraft:attack_damage modifier remove matu:dmg_tang1
attribute @s minecraft:max_health modifier remove matu:hp_tang2
attribute @s minecraft:attack_damage modifier remove matu:dmg_tang2
attribute @s armor modifier remove matu:armor_tang2

# 3. Nâng Ma Khí lên tối thiểu 200 (nếu dưới 200)
execute if score @s MaTu_MaKhi matches ..199 run scoreboard players set @s MaTu_MaKhi 200

# 4. Âm thanh & hiệu ứng nghe thấy trong phạm vi 10 block
execute at @s run playsound minecraft:entity.player.levelup master @a[distance=..10] ~ ~ ~ 2 0.8
execute at @s run playsound minecraft:entity.wither.ambient master @a[distance=..10] ~ ~ ~ 2 0.6
execute at @s run playsound minecraft:block.bell.resonate master @a[distance=..10] ~ ~ ~ 2 0.5

execute at @s run particle sculk_soul ~ ~1 ~ 0.6 1.0 0.6 0.08 60
execute at @s run particle soul ~ ~1 ~ 0.6 1.0 0.6 0.08 60
execute at @s run particle dust{color:[0.25,0.0,0.45],scale:2.5} ~ ~1 ~ 0.8 1.2 0.8 0.1 140
execute at @s run particle dust{color:[0.85,0.1,0.2],scale:2.0} ~ ~1 ~ 0.6 0.8 0.6 0.05 60

# 5. Thông báo hiển thị
title @s title {"text":"Đoạn Cốt Tái Sinh!","color":"gold","bold":true}
title @s subtitle {"text":"Đột phá Luyện Thể Tầng 3 - Đoạn Cốt!","color":"yellow"}
tellraw @s ["\n",{"text":"[ĐỘT PHÁ THÀNH CÔNG] ","color":"gold","bold":true},{"text":"U minh ma hỏa thiêu rụi phàm cốt, đúc lại ma tủy! Bạn đã đột phá lên ","color":"yellow"},{"text":"Luyện Thể Tầng 3 - Đoạn Cốt","color":"gold","bold":true},{"text":". Giới hạn Ma Khí nâng lên 300!","color":"yellow"},"\n"]
