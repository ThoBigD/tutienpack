# ==================== TỪNG BƯỚC CỦA TIA MÁU RÚT VỀ THANH KIẾM ====================

# 1. Hạt bụi máu đỏ thanh mảnh vẽ dọc tia hút về thanh kiếm
particle dust{color:[0.9,0.0,0.0],scale:1.0} ~ ~ ~ 0.02 0.02 0.02 0 1

# 2. Khi chạm tới kiếm khổng lồ (khoảng cách <= 2.5 block) -> Khí huyết nhập vào thân kiếm và dừng đệ quy
execute if entity @e[tag=current_drain_sword,distance=..2.5] run particle dust{color:[1.0,0.1,0.1],scale:1.8} ~ ~ ~ 0.3 0.3 0.3 0.04 3
execute if entity @e[tag=current_drain_sword,distance=..2.5] run particle soul ~ ~ ~ 0.2 0.2 0.2 0.02 1
execute if entity @e[tag=current_drain_sword,distance=..2.5] run return 1

# 3. Đếm lùi bước (tối đa 22 bước, không bao giờ lặp vô tận hay bay xuyên kiếm)
scoreboard players remove #beam_step matu_tramthien_step 1
execute if score #beam_step matu_tramthien_step matches 1.. unless entity @e[tag=current_drain_sword,distance=..2.5] positioned ^ ^ ^1.0 run function matu:luyenthe/4_huyetma/skills/huyet_nguyet_tram_thien/drain_beam
