# ==================== KHI CẦM HUYẾT DẠ KIẾM (SELECT ITEM) ====================
mtuns huyetdakiem_idle
# 1. Đánh dấu người chơi đang cầm Huyết Dạ Kiếm trên tay chính
tag @s add matu_holding_huyetdakiem
execute as @s[gamemode=!creative,tag=!luyenthe5,tag=!luyenthe6,tag=!luyenthe7,tag=!luyenthe8,tag=!luyenthe9] run tellraw @s ["",{"text":"[Huyết Dạ Kiếm] ","color":"dark_red","bold":true},{"text":"Cần đột phá Luyện Thể Tầng 5 (Ma Giáp) trở lên để khống chế và sử dụng ma kiếm này!","color":"red"}]

# 2. Khởi tạo điểm Ma Công và Kiếm Khí nếu người chơi chưa có điểm
scoreboard players add @s matu_macong 0
scoreboard players add @s matu_kiem_macong 0
scoreboard players add @s matu_kiem_step 0

# 3. Đặt thời gian duy trì thông báo Actionbar (50 ticks = 2.5 giây)
scoreboard players set @s matu_actionbar_timer 50

# 4. Hiển thị thông số Ma Công qua Actionbar
title @s actionbar ["",{"text":"[Huyết Dạ Kiếm] ","color":"dark_red","bold":true},{"text":"Nội Tại: ","color":"gray"},{"score":{"name":"@s","objective":"matu_macong"},"color":"dark_red","bold":true},{"text":" Điểm | Kiếm: ","color":"gray"},{"score":{"name":"@s","objective":"matu_kiem_step"},"color":"gold","bold":true},{"text":"/10","color":"gray"}]
