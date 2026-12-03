# ==================== NỘI TẠI TẦNG 4: MA HUYẾT TRỊ LIỆU & NỐI LIỀN GÂN CỐT ====================

scoreboard players add @s matu_huyetma_tick 1

# 1. Tự chữa lành cực nhanh: Cứ mỗi 15 tick (0.75 giây) hồi phục sinh lực
execute as @s[scores={matu_huyetma_tick=15..}] run effect give @s minecraft:regeneration 2 1 true
execute as @s[scores={matu_huyetma_tick=15..}] at @s run particle dust{color:[0.7,0.0,0.0],scale:1.2} ~ ~1 ~ 0.3 0.5 0.3 0.01 4

# 2. Thập tử nhất sinh (Máu dưới 50): Ma Huyết bùng nổ cấp tốc cứu mạng
execute as @s[scores={status_health=..50}] run effect give @s minecraft:regeneration 2 2 true
execute as @s[scores={status_health=..50}] run effect give @s minecraft:resistance 2 0 true

# 3. Nối liền tay chân, đao thương bất hoại: Cứ mỗi 30 tick (1.5 giây) xóa sạch toàn bộ hiệu ứng tàn phế / suy yếu
execute as @s[scores={matu_huyetma_tick=30..}] run effect clear @s minecraft:slowness
execute as @s[scores={matu_huyetma_tick=30..}] run effect clear @s minecraft:mining_fatigue
execute as @s[scores={matu_huyetma_tick=30..}] run effect clear @s minecraft:weakness
execute as @s[scores={matu_huyetma_tick=30..}] run effect clear @s minecraft:blindness
execute as @s[scores={matu_huyetma_tick=30..}] run effect clear @s minecraft:nausea

# Reset chu kỳ bộ đếm
execute as @s[scores={matu_huyetma_tick=30..}] run scoreboard players set @s matu_huyetma_tick 0
function matu:luyenthe/4_huyetma/skills/anti_knockback/tick