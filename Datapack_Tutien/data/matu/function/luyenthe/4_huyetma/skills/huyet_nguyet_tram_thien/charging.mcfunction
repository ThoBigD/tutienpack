# ==================== TIẾN TRÌNH TỤ LỰC & HẤP THỤ ====================

scoreboard players remove @s matu_tramthien_timer 1

# 1. Khống chế người chơi trong lúc tụ lực
effect give @s minecraft:slowness 2 255 true
effect give @s minecraft:resistance 2 2 true

# 2. Duy trì vị trí Huyết Kiếm Khổng Lồ theo đúng ID của người chơi (phạm vi quét cao 60 block)
scoreboard players operation #current_uid matu_uid = @s matu_uid
execute at @s rotated ~ 0 as @e[type=item_display,tag=matu_giant_sword,distance=..60] if score @s matu_sword_id = #current_uid matu_uid run tp @s ^ ^15 ^ ~ 0

# 3. Hiệu ứng ma khí và khí huyết bùng nổ xoay quanh thanh kiếm và thân thể người chơi
# execute at @s run particle dust{color:[0.85,0.0,0.0],scale:2.0} ~ ~1 ~ 1.2 0.8 1.2 0.05 15
# execute at @s rotated ~ 0 run particle dust{color:[1.0,0.1,0.1],scale:2.5} ^ ^3.5 ^0.8 0.4 1.2 0.4 0.03 12
# execute at @s rotated ~ 0 run particle dust{color:[0.15,0.0,0.0],scale:2.0} ^ ^2.5 ^0.8 0.5 0.8 0.5 0.02 8
# execute at @s run particle soul ~ ~0.2 ~ 0.5 0.5 0.5 0.02 4

# 4. Nảy hiệu ứng hút liên tục từ entity này sang entity khác (mỗi 4 ticks / 0.2 giây nảy 1 lần)
scoreboard players operation #drain_mod matu_tramthien_timer = @s matu_tramthien_timer
scoreboard players set #drain_freq matu_tramthien_timer 4
scoreboard players operation #drain_mod matu_tramthien_timer %= #drain_freq matu_tramthien_timer
execute if score #drain_mod matu_tramthien_timer matches 0 at @s run function matu:luyenthe/4_huyetma/skills/huyet_nguyet_tram_thien/drain

# 5. Hiệu ứng tia máu rút liên tục từ sinh linh đang được chọn bay thẳng về thanh kiếm khổng lồ
scoreboard players operation #current_uid matu_uid = @s matu_uid
execute as @e[type=item_display,tag=matu_giant_sword,distance=..60] if score @s matu_sword_id = #current_uid matu_uid run tag @s add current_drain_sword
execute at @s run function matu:luyenthe/4_huyetma/skills/huyet_nguyet_tram_thien/drain_visual
tag @e[tag=current_drain_sword] remove current_drain_sword

# 6. Khi tụ lực hoàn tất (timer chạm 0) -> Chuyển sang hoạt ảnh Trảm Kiếm Khổng Lồ chém xuống
execute if score @s matu_tramthien_timer matches 9 run tutien excalibur_2
execute if score @s matu_tramthien_timer matches ..0 run scoreboard players set @s matu_tramthien_state 2
execute if score @s matu_tramthien_timer matches ..0 run scoreboard players set @s matu_slash_timer 12
execute if score @s matu_tramthien_timer matches ..0 run tag @s remove matu_charging_tramthien
execute if score @s matu_tramthien_timer matches ..0 run tag @s add matu_slashing_tramthien
