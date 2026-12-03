# ==================== BỔ SUNG MA CÔNG TỪ HUYẾT DẠ KIẾM VÀO NỘI TẠI ====================

# 1. Trừ 10 điểm tiến độ kiếm và bổ sung 1 Ma Công vào nội tại
scoreboard players remove @s matu_kiem_step 10
scoreboard players add @s matu_macong 1

# 2. Âm thanh và hiệu ứng bùng nổ khi Ma Công quy nguyên
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 1.5 1.4
particle dust{color:[1.0,0.0,0.0],scale:2.5} ~ ~1 ~ 0.8 1.0 0.8 0.05 30
particle soul ~ ~1.5 ~ 0.5 0.8 0.5 0.05 15

# 3. Thông báo cho người chơi
tellraw @s ["",{"text":"[Huyết Dạ Kiếm] ","color":"dark_red","bold":true},{"text":"Kiếm khí quy nguyên! Tích lũy đủ ","color":"gray"},{"text":"10 Ma Công","color":"gold","bold":true},{"text":", bổ sung ","color":"gray"},{"text":"+1 Ma Công","color":"dark_red","bold":true},{"text":" vào Nội Tại (Hiện có: ","color":"gray"},{"score":{"name":"@s","objective":"matu_macong"},"color":"gold","bold":true},{"text":" Điểm).","color":"gray"}]

# 4. Đệ quy nếu còn dư >= 10 (trong trường hợp hạ gục nhiều mục tiêu cùng lúc)
execute if score @s matu_kiem_step matches 10.. run function matu:luyenthe/4_huyetma/skills/huyet_nguyet_tram_thien/kiem_step_proc
