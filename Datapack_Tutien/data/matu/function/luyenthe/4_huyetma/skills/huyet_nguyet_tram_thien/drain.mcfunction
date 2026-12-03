# ==================== NẢY HIỆU ỨNG HÚT SANG 3 ENTITY TIẾP THEO ====================

# 1. Đánh dấu vị trí của entity trước đó để làm điểm nảy (nếu có)
tag @e[tag=bounce_source] remove bounce_source
tag @e[tag=current_active_victim] add bounce_source
tag @e[tag=current_active_victim] remove current_active_victim

# 2. Thử nảy từ các entity trước đó sang tối đa 3 entity gần nhất chưa bị xích (tag=!matu_chained)
execute at @e[tag=bounce_source,limit=1] as @e[distance=0.5..30,type=!item,type=!arrow,type=!experience_orb,type=!armor_stand,type=!item_display,type=!block_display,type=!interaction,type=!marker,tag=!matu_chained,limit=3,sort=nearest] run tag @s add current_active_victim

# 3. Nếu chưa đủ mục tiêu (hoặc đợt đầu tiên): Tìm thêm tối đa 3 mục tiêu từ vị trí người thi triển
execute at @s as @e[distance=0.5..30,type=!item,type=!arrow,type=!experience_orb,type=!armor_stand,type=!item_display,type=!block_display,type=!interaction,type=!marker,tag=!matu_chained,tag=!current_active_victim,limit=3,sort=nearest] run tag @s add current_active_victim

# 4. Nếu toàn bộ sinh linh trong 30 block đều đã bị xích (chu kỳ hoàn tất): Gỡ xích để nảy vòng mới
execute unless entity @e[tag=current_active_victim] run tag @e[tag=matu_chained] remove matu_chained
execute unless entity @e[tag=current_active_victim] at @s as @e[distance=0.5..30,type=!item,type=!arrow,type=!experience_orb,type=!armor_stand,type=!item_display,type=!block_display,type=!interaction,type=!marker,limit=3,sort=nearest] run tag @s add current_active_victim

# 5. Vẽ tia truyền dẫn huyết mạch giữa các điểm nảy
execute as @e[tag=current_active_victim] at @s if entity @e[tag=bounce_source] facing entity @e[tag=bounce_source,limit=1] feet run particle dust{color:[1.0,0.2,0.2],scale:1.4} ^ ^0.8 ^1 0 0 0 0 1
execute as @e[tag=current_active_victim] at @s if entity @e[tag=bounce_source] facing entity @e[tag=bounce_source,limit=1] feet run particle dust{color:[1.0,0.2,0.2],scale:1.4} ^ ^0.8 ^2 0 0 0 0 1
execute as @e[tag=current_active_victim] at @s if entity @e[tag=bounce_source] facing entity @e[tag=bounce_source,limit=1] feet run particle dust{color:[1.0,0.2,0.2],scale:1.4} ^ ^0.8 ^3 0 0 0 0 1

# 6. Xử lý hiệu ứng khóa chân, phát sáng và rút máu trên tối đa 3 entity vừa nhận lượt nảy
tag @e[tag=current_active_victim] add matu_chained
execute as @e[tag=current_active_victim] at @s run function matu:luyenthe/4_huyetma/skills/huyet_nguyet_tram_thien/drain_entity
