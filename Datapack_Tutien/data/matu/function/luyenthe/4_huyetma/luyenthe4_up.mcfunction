# ==================== ĐỘT PHÁ LÊN LUYỆN THỂ TẦNG 4: HUYẾT MA ====================

# 0. Kiểm tra điều kiện đột phá
execute unless entity @s[tag=luyenthe3] run tellraw @s ["",{"text":"[Ma Đạo] ","color":"dark_red","bold":true},{"text":"Ngươi chưa đạt cảnh giới Luyện Thể Tầng 3 (Đoạn Cốt) để đột phá Huyết Ma!","color":"red"}]
execute unless entity @s[tag=luyenthe3] run return 0

execute if entity @s[scores={MaTu_MaKhi=..299}] run tellraw @s ["",{"text":"[Ma Đạo] ","color":"dark_red","bold":true},{"text":"Ma Khí chưa đạt viên mãn (300 Ma Khí) để thay máu phàm nhân bằng Ma Huyết!","color":"red"}]
execute if entity @s[scores={MaTu_MaKhi=..299}] run return 0

# 1. Chuyển đổi cảnh giới
tag @s remove luyenthe0
tag @s remove luyenthe1
tag @s remove luyenthe2
tag @s remove luyenthe3
tag @s add luyenthe4

# 2. Xóa bỏ modifier thuộc tính của tầng cũ
attribute @s minecraft:max_health modifier remove matu:hp_tang1
attribute @s minecraft:attack_damage modifier remove matu:dmg_tang1
attribute @s minecraft:max_health modifier remove matu:hp_tang2
attribute @s minecraft:attack_damage modifier remove matu:dmg_tang2
attribute @s armor modifier remove matu:armor_tang2
attribute @s minecraft:max_health modifier remove matu:hp_tang3
attribute @s minecraft:attack_damage modifier remove matu:dmg_tang3
attribute @s armor modifier remove matu:armor_tang3
attribute @s armor_toughness modifier remove matu:toughness_tang3

# 3. Đặt mốc Ma Khí khởi đầu tầng 4
scoreboard players set @s MaTu_MaKhi 300

# 4. Âm thanh và hiệu ứng bùng nổ Ma Huyết nghe thấy trong phạm vi 10 block
execute at @s run playsound minecraft:entity.wither.spawn master @a[distance=..10] ~ ~ ~ 2 0.7
execute at @s run playsound minecraft:entity.lightning_bolt.thunder master @a[distance=..10] ~ ~ ~ 2 0.7
execute at @s run playsound minecraft:entity.player.levelup master @a[distance=..10] ~ ~ ~ 2 0.6
execute at @s run playsound minecraft:entity.warden.emerge master @a[distance=..10] ~ ~ ~ 2 0.8

execute at @s run particle explosion_emitter ~ ~1 ~ 0 0 0 0 1
execute at @s run particle dust{color:[1.0,0.0,0.0],scale:3.2} ~ ~1 ~ 1.2 1.2 1.2 0.1 200
execute at @s run particle dust{color:[0.2,0.0,0.0],scale:2.5} ~ ~1 ~ 1.0 1.0 1.0 0.05 100
execute at @s run particle block{block_state:{Name:redstone_block}} ~ ~1 ~ 0.8 1.0 0.8 0.2 80
execute at @s run particle soul ~ ~1.5 ~ 0.8 1.2 0.8 0.1 50

# 5. Khởi tạo Ma Công Tầng 4
scoreboard players add @s matu_macong 0
scoreboard players add @s matu_kiem_macong 0
scoreboard players add @s matu_kiem_step 0

# 6. Thông báo hiển thị
title @s title {"text":"Huyết Ma Tái Sinh!","color":"dark_red","bold":true}
title @s subtitle {"text":"Ma Huyết thay thế phàm huyết! Đột phá Luyện Thể Tầng 4!","color":"red"}
tellraw @s ["\n",{"text":"[ĐỘT PHÁ THÀNH CÔNG] ","color":"dark_red","bold":true},{"text":"Thay máu phàm nhân bằng Ma Huyết! Nhục thân đạt cảnh giới ","color":"red"},{"text":"Luyện Thể Tầng 4 - Huyết Ma","color":"dark_red","bold":true},{"text":". Khai mở nội tại Ma Công, kích hoạt tự chữa lành cực nhanh, tự động nối liền gân cốt và giải trừ suy yếu! Giới hạn Ma Khí nâng lên 500.","color":"red"},"\n"]
