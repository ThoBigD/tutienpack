# ==================== HOẠT ẢNH TRẢM KIẾM KHỔNG LỒ CHÉM XUỐNG ====================

scoreboard players remove @s matu_slash_timer 1
scoreboard players operation #current_uid matu_uid = @s matu_uid

# 1. Khống chế người chơi trong lúc hoàn tất nhát trảm
effect give @s minecraft:slowness 2 255 true
effect give @s minecraft:resistance 2 2 true

# 2. Giai đoạn 1: Kiếm khổng lồ vung chém xuống từ bầu trời (Ticks 11 -> 9)
# Tick 11: Kiếm nghiêng 20 độ về phía trước, xé gió ban đầu
execute if score @s matu_slash_timer matches 11 at @s rotated ~ 0 as @e[type=item_display,tag=matu_giant_sword,distance=..60] if score @s matu_sword_id = #current_uid matu_uid run tp @s ^ ^14 ^2 ~ 20
execute if score @s matu_slash_timer matches 11 at @s rotated ~ 0 run playsound minecraft:item.trident.throw master @s ~ ~ ~ 2 0.6
execute if score @s matu_slash_timer matches 11 at @s rotated ~ 0 run playsound minecraft:entity.player.attack.sweep master @s ~ ~ ~ 2 0.5
execute if score @s matu_slash_timer matches 11 at @s rotated ~ 0 run particle dust{color:[1.0,0.0,0.0],scale:2.5} ^ ^14 ^2 0.5 0.5 0.5 0.05 15

# Tick 10: Kiếm chém góc 45 độ, kiếm khí hình bán nguyệt rực lửa quét ngang bầu trời
execute if score @s matu_slash_timer matches 10 at @s rotated ~ 0 as @e[type=item_display,tag=matu_giant_sword,distance=..60] if score @s matu_sword_id = #current_uid matu_uid run tp @s ^ ^10 ^5 ~ 45
execute if score @s matu_slash_timer matches 10 at @s rotated ~ 0 run playsound minecraft:entity.player.attack.sweep master @s ~ ~ ~ 2 0.7
execute if score @s matu_slash_timer matches 10 at @s rotated ~ 0 run particle dust{color:[1.0,0.1,0.1],scale:3.2} ^ ^13 ^3 1.0 1.0 1.0 0.05 30
execute if score @s matu_slash_timer matches 10 at @s rotated ~ 0 run particle dust{color:[0.85,0.0,0.0],scale:2.8} ^ ^10 ^5 1.0 1.0 1.0 0.05 30
execute if score @s matu_slash_timer matches 10 at @s rotated ~ 0 run particle sweep_attack ^ ^10 ^5 0 0 0 0 4

# Tick 9: Kiếm bổ xuống góc 70 độ sát mặt đất
execute if score @s matu_slash_timer matches 9 at @s rotated ~ 0 as @e[type=item_display,tag=matu_giant_sword,distance=..60] if score @s matu_sword_id = #current_uid matu_uid run tp @s ^ ^5 ^8 ~ 70
execute if score @s matu_slash_timer matches 9 at @s rotated ~ 0 run particle dust{color:[1.0,0.0,0.0],scale:3.2} ^ ^7 ^7 1.0 1.0 1.0 0.05 35
execute if score @s matu_slash_timer matches 9 at @s rotated ~ 0 run particle dust{color:[0.9,0.1,0.1],scale:3.2} ^ ^4 ^9 1.0 1.0 1.0 0.05 35
execute if score @s matu_slash_timer matches 9 at @s rotated ~ 0 run particle sweep_attack ^ ^5 ^8 0 0 0 0 5

# 3. Giai đoạn 2: CHẠM ĐẤT! ĐẠI KIẾM CẮM XUỐNG MẶT ĐẤT & BÙNG NỔ RAYCAST EXCALIBUR (Tick 8)
execute if score @s matu_slash_timer matches 8 at @s rotated ~ 0 as @e[type=item_display,tag=matu_giant_sword,distance=..60] if score @s matu_sword_id = #current_uid matu_uid run tp @s ^ ^1.0 ^10 ~ 85
execute if score @s matu_slash_timer matches 8 at @s run function matu:luyenthe/4_huyetma/skills/huyet_nguyet_tram_thien/drain_finish
execute if score @s matu_slash_timer matches 8 at @s run function matu:luyenthe/4_huyetma/skills/huyet_nguyet_tram_thien/slash

# 4. Giai đoạn 3: Kiếm cắm tại mặt đất, toát ra khí huyết ma đạo cuồn cuộn (Ticks 1..7)
execute if score @s matu_slash_timer matches 1..7 at @s rotated ~ 0 as @e[type=item_display,tag=matu_giant_sword,distance=..60] if score @s matu_sword_id = #current_uid matu_uid run tp @s ^ ^1.0 ^10 ~ 85
execute if score @s matu_slash_timer matches 1..7 at @s rotated ~ 0 run particle dust{color:[0.9,0.0,0.0],scale:2.0} ^ ^2.0 ^10 1.2 1.5 1.2 0.05 12
execute if score @s matu_slash_timer matches 1..7 at @s rotated ~ 0 run particle soul ^ ^1.5 ^10 0.8 1.0 0.8 0.03 4
execute if score @s matu_slash_timer matches 1..7 at @s rotated ~ 0 run particle smoke ^ ^1.0 ^10 0.5 0.5 0.5 0.02 6

# 5. Giai đoạn 4: Kiếm khổng lồ tan biến, giải phóng người chơi bị hút và kết thúc chiêu thức (Tick 0)
execute if score @s matu_slash_timer matches ..0 run tutien excalibur 3
execute if score @s matu_slash_timer matches ..0 run mtuns s1_animation
execute if score @s matu_slash_timer matches ..0 at @s rotated ~ 0 run playsound minecraft:block.beacon.deactivate master @s ~ ~ ~ 1.5 0.8
execute if score @s matu_slash_timer matches ..0 at @s rotated ~ 0 run particle dust{color:[1.0,0.1,0.1],scale:2.5} ^ ^3.0 ^10 1.5 2.0 1.5 0.1 50
execute if score @s matu_slash_timer matches ..0 as @e[type=item_display,tag=matu_giant_sword,distance=..60] if score @s matu_sword_id = #current_uid matu_uid run kill @s

# Giải phóng tất cả người chơi bị hút: xóa hiệu ứng bất động và viền phát sáng
execute if score @s matu_slash_timer matches ..0 run effect clear @a[tag=matu_drained] minecraft:slowness
execute if score @s matu_slash_timer matches ..0 run effect clear @a[tag=matu_drained] minecraft:glowing

# Dọn dẹp trạng thái và tag
execute if score @s matu_slash_timer matches ..0 run tag @e[tag=matu_chained] remove matu_chained
execute if score @s matu_slash_timer matches ..0 run tag @e[tag=bounce_source] remove bounce_source
execute if score @s matu_slash_timer matches ..0 run tag @e[tag=current_active_victim] remove current_active_victim
execute if score @s matu_slash_timer matches ..0 run tag @s remove matu_slashing_tramthien
execute if score @s matu_slash_timer matches ..0 run scoreboard players set @s matu_tramthien_state 0
