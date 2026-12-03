# ==================== TICK KỸ NĂNG: TU LUYỆN MA CÔNG ====================

# 1. Chu thiên tuần hoàn: Cứ mỗi 80 tick (4 giây) tự động ngưng tụ ma khí thiên địa
scoreboard players add @s matu_macong_timer 1

execute as @s[scores={matu_macong_timer=80..}] run scoreboard players add @s MaTu_MaKhi 2
execute as @s[scores={matu_macong_timer=80..}] at @s run particle dust{color:[0.35,0.0,0.55],scale:1.2} ~ ~0.2 ~ 0.4 0.2 0.4 0.02 12
execute as @s[scores={matu_macong_timer=80..}] run scoreboard players set @s matu_macong_timer 0

# 2. Cuồng Huyết Ma Nộ: Ma công bộc phát khi sinh lực suy giảm
# Máu dưới 60% (dưới 120 HP): Thân pháp quỷ mị, tăng tốc độ di chuyển
execute as @s[scores={status_health=..120}] run effect give @s minecraft:speed 2 0 true

# Máu dưới 40% (dưới 80 HP): Ma huyết sôi sục, tăng sức mạnh công phá
execute as @s[scores={status_health=..80}] run effect give @s minecraft:strength 2 0 true
execute as @s[scores={status_health=..80}] at @s run particle dust{color:[0.8,0.1,0.0],scale:1.3} ~ ~1 ~ 0.3 0.4 0.3 0.02 5

# Máu dưới 20% (dưới 40 HP): Cực hạn Ma Công bùng nổ, kháng sát thương và áp bức đối thủ
execute as @s[scores={status_health=..40}] run effect give @s minecraft:resistance 2 1 true
execute as @s[scores={status_health=..40}] at @s run effect give @e[distance=0.1..5,type=!player] minecraft:slowness 2 1 true
execute as @s[scores={status_health=..40}] at @s run effect give @e[distance=0.1..5,type=!player] minecraft:weakness 2 1 true
execute as @s[scores={status_health=..40}] at @s run particle dust{color:[0.5,0.0,0.0],scale:2.0} ~ ~1 ~ 1 0.5 1 0.05 15

# 3. Ma Thể Bất Xâm: Khi Ma Khí đạt trên 400 điểm, ma huyết kháng lửa
execute as @s[scores={MaTu_MaKhi=400..}] run effect give @s minecraft:fire_resistance 2 0 true
