# ==================== QUÉT MỞ RỘNG SANG TRÁI (1 BLOCK MỖI BƯỚC) ====================

# 1. Xử lý phá hủy block và gây sát thương tại vị trí hiện tại
function matu:luyenthe/4_huyetma/skills/huyet_nguyet_tram_thien/raycast/hitbox

# 2. Đếm lùi bước và bước tiếp sang trái 1 block nếu còn
scoreboard players remove #spread_l matu_calc_dmg 1
scoreboard players add #slash_lane matu_slash_lane 1
execute if score #spread_l matu_calc_dmg matches 1.. positioned ^-1 ^ ^ run function matu:luyenthe/4_huyetma/skills/huyet_nguyet_tram_thien/raycast/spread_left
