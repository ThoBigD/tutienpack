# ==================== TICK ĐẠI PHÁP HUYẾT TẾ ====================
# Thực thi mỗi tick với người chơi có tag matu_in_huyette

# 1. Kiểm tra tử vong hoặc hủy bỏ nếu chết
execute if entity @s[scores={MaTu_Deaths=1..}] run return run function matu:luyenthe/4_huyetma/breakthrough/fail

# 2. Kiểm tra sự tồn tại của Marker tế đàn
execute unless entity @e[type=marker,tag=matu_huyette_altar,distance=..15] run return run function matu:luyenthe/4_huyetma/breakthrough/fail

# 3. Giam hãm trong phạm vi Huyết Trận (Bán kính 4.5 block từ tâm tế đàn)
execute at @e[type=marker,tag=matu_huyette_altar,distance=..15,limit=1] if entity @s[distance=4.6..] run tp @s ~ ~ ~
execute at @e[type=marker,tag=matu_huyette_altar,distance=..15,limit=1] if entity @s[distance=4.6..] run playsound minecraft:block.chain.break master @s ~ ~ ~ 1.5 0.7
execute at @e[type=marker,tag=matu_huyette_altar,distance=..15,limit=1] if entity @s[distance=4.6..] run particle dust{color:[1.0,0.0,0.0],scale:2.0} ~ ~1 ~ 0.5 0.5 0.5 0.1 30
execute at @e[type=marker,tag=matu_huyette_altar,distance=..15,limit=1] if entity @s[distance=4.6..] run title @s actionbar {"text":"[Ma Trận Giam Hãm] Không thể thoát ly khỏi Huyết Trận!","color":"red","bold":true}

# 4. Render đồ họa xoay tròn của Huyết Trận
execute at @e[type=marker,tag=matu_huyette_altar,distance=..15,limit=1] as @e[type=marker,tag=matu_huyette_altar,distance=..15,limit=1] run function matu:luyenthe/4_huyetma/breakthrough/circle_render

# 5. Quét và đếm số lượng sinh linh phụ trợ trong phạm vi 4.5 block tế đàn
tag @e[type=!player,type=!item,type=!marker,type=!interaction,type=!text_display,type=!experience_orb,type=!armor_stand] remove matu_victim
execute at @e[type=marker,tag=matu_huyette_altar,distance=..15,limit=1] run tag @e[type=!player,type=!item,type=!marker,type=!interaction,type=!text_display,type=!experience_orb,type=!armor_stand,distance=..4.5] add matu_victim
execute store result score @s matu_huyette_sac run execute if entity @e[tag=matu_victim]

# 6. Hiệu ứng tia máu từ sinh linh tế mạng mỗi 5 tick
scoreboard players add @s matu_huyette_tick 1
execute if score @s matu_huyette_tick matches 5.. run execute as @e[tag=matu_victim] at @s run particle dust{color:[0.9,0.0,0.0],scale:1.4} ~ ~0.5 ~ 0.2 0.4 0.2 0.05 4

# 7. Phản phệ tự thân & Rút máu sinh linh mỗi 20 tick (1 giây)
# Lưu ý: Người chơi hoàn toàn KHÔNG có kháng cự hay bất tử, quái vật hay người chơi bên ngoài vẫn đánh gây sát thương bình thường!
execute if score @s matu_huyette_tick matches 20.. run execute as @e[tag=matu_victim] run damage @s 2 minecraft:magic by @p

# 7.1. Phản phệ nếu KHÔNG có sinh linh tế mạng (Gánh 100% phản phệ: 4 sát thương = 2 tim)
execute if score @s matu_huyette_tick matches 20.. if score @s matu_huyette_sac matches 0 run damage @s 4 minecraft:magic
execute if score @s matu_huyette_tick matches 20.. if score @s matu_huyette_sac matches 0 run playsound minecraft:entity.warden.heartbeat master @s ~ ~ ~ 2 0.8

# 7.2. Phản phệ nếu có 1 sinh linh tế mạng (Giảm 50% phản phệ: 2 sát thương = 1 tim)
execute if score @s matu_huyette_tick matches 20.. if score @s matu_huyette_sac matches 1 run damage @s 2 minecraft:magic
execute if score @s matu_huyette_tick matches 20.. if score @s matu_huyette_sac matches 1 run playsound minecraft:entity.warden.heartbeat master @s ~ ~ ~ 2 0.9

# 7.3. Phản phệ nếu có từ 2 sinh linh tế mạng trở lên (Giảm 75% phản phệ: 1 sát thương = 0.5 tim)
execute if score @s matu_huyette_tick matches 20.. if score @s matu_huyette_sac matches 2.. run damage @s 1 minecraft:magic
execute if score @s matu_huyette_tick matches 20.. if score @s matu_huyette_sac matches 2.. run playsound minecraft:entity.warden.heartbeat master @s ~ ~ ~ 2 1.0

# Reset nhịp tick mỗi giây
execute if score @s matu_huyette_tick matches 20.. run particle dust{color:[1.0,0.0,0.0],scale:2.2} ~ ~1 ~ 0.3 0.6 0.3 0.1 20
execute if score @s matu_huyette_tick matches 20.. run effect give @s darkness 2 0 true
execute if score @s matu_huyette_tick matches 20.. run scoreboard players set @s matu_huyette_tick 0

# 8. Giảm thời gian đếm ngược
scoreboard players remove @s matu_huyette_timer 1

# 9. Các mốc Cinematic theo thời gian
# Mốc 1: Phàm Huyết Ly Thể (còn 12 giây = 240 ticks)
execute if score @s matu_huyette_timer matches 240 run title @s times 5 40 10
execute if score @s matu_huyette_timer matches 240 run title @s title {"text":"PHÀM HUYẾT LY THỂ","color":"red","bold":true}
execute if score @s matu_huyette_timer matches 240 run title @s subtitle {"text":"Máu cũ thoát thai, ma khí tụ đỉnh!","color":"dark_red"}
execute if score @s matu_huyette_timer matches 240 run playsound minecraft:entity.warden.heartbeat master @s ~ ~ ~ 2 0.9
execute if score @s matu_huyette_timer matches 240 run playsound minecraft:entity.wither.ambient master @s ~ ~ ~ 1.5 0.7

# Mốc 2: Huyết Kiếp Phản Phệ (còn 7 giây = 140 ticks)
execute if score @s matu_huyette_timer matches 140 run title @s times 5 40 10
execute if score @s matu_huyette_timer matches 140 run title @s title {"text":"HUYẾT KIẾP PHẢN PHỆ","color":"dark_purple","bold":true}
execute if score @s matu_huyette_timer matches 140 run title @s subtitle {"text":"Ma hỏa thiêu cốt! Giữ vững tâm thần!","color":"red"}
execute if score @s matu_huyette_timer matches 140 run playsound minecraft:entity.lightning_bolt.thunder master @s ~ ~ ~ 2 0.7
execute if score @s matu_huyette_timer matches 140 at @s run particle flash ~ ~1 ~ 0 0 0 0 1

# Mốc 3: Vạn Huyết Quy Tông (còn 2 giây = 40 ticks)
execute if score @s matu_huyette_timer matches 40 run title @s times 5 40 10
execute if score @s matu_huyette_timer matches 40 run title @s title {"text":"VẠN HUYẾT QUY TÔNG","color":"gold","bold":true}
execute if score @s matu_huyette_timer matches 40 run title @s subtitle {"text":"Ma Huyết ngưng kết! Chuẩn bị nhập thể!","color":"yellow"}
execute if score @s matu_huyette_timer matches 40 run playsound minecraft:entity.warden.sonic_charge master @s ~ ~ ~ 2 1.0

# 10. Hiển thị thanh Actionbar thời gian thực
title @s actionbar ["",{"text":"[Huyết Tế] ","color":"dark_red","bold":true},{"text":"Thời gian: ","color":"gray"},{"score":{"name":"@s","objective":"matu_huyette_timer"},"color":"gold"},{"text":" ticks | Sinh linh tế mạng: ","color":"gray"},{"score":{"name":"@s","objective":"matu_huyette_sac"},"color":"red"}]

# 11. Dọn dẹp tag phụ trợ cuối tick
tag @e[tag=matu_victim] remove matu_victim

# 12. Hoàn tất Huyết Tế khi thời gian về 0
execute if score @s matu_huyette_timer matches ..0 run function matu:luyenthe/4_huyetma/breakthrough/complete
