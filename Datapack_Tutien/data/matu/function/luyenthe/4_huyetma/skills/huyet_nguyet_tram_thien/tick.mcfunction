

# ==================== TICK KỸ NĂNG: HUYẾT NGUYỆT TRẢM THIÊN ====================

# 1. Đếm lùi thời gian hồi chiêu
execute if score @s matu_tramthien_cd matches 1.. run scoreboard players remove @s matu_tramthien_cd 1

# 2. Bắt sự kiện Chuột Phải khi cầm Huyết Dạ Kiếm (chỉ kích hoạt khi không trong trạng thái thi triển chiêu)
execute if score @s rightclick matches 1.. if score @s matu_tramthien_state matches 0 if items entity @s weapon.mainhand *[custom_data~{matu_weapon:"huyet_da_kiem"}] run function matu:luyenthe/4_huyetma/skills/huyet_nguyet_tram_thien/cast
execute if score @s rightclick matches 1.. if score @s matu_tramthien_state matches 0 if entity @s[tag=matu_holding_huyetdakiem] run function matu:luyenthe/4_huyetma/skills/huyet_nguyet_tram_thien/cast

# 3. Reset scoreboard rightclick khi cầm Huyết Dạ Kiếm
# execute if items entity @s weapon.mainhand *[custom_data~{matu_weapon:"huyet_da_kiem"}] run scoreboard players set @s rightclick 0
# execute if entity @s[tag=matu_holding_huyetdakiem] run scoreboard players set @s rightclick 0

# 4. Quá trình tụ lực (3 giây) nếu đang trong trạng thái kích hoạt (State 1)
execute if score @s matu_tramthien_state matches 1 at @s run function matu:luyenthe/4_huyetma/skills/huyet_nguyet_tram_thien/charging

# 5. Hoạt ảnh Kiếm Khổng Lồ trảm xuống đất (State 2)
execute if score @s matu_tramthien_state matches 2 at @s run function matu:luyenthe/4_huyetma/skills/huyet_nguyet_tram_thien/slash_anim

# 6. Xử lý hiệu ứng domino linh hồn
function matu:luyenthe/4_huyetma/skills/huyet_nguyet_tram_thien/domino_tick
