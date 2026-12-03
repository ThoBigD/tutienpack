# ==================== RENDER HUYẾT TRẬN CINEMATIC ====================
# Thực thi tại vị trí của marker tế đàn matu_huyette_altar

# 1. Xoay tế đàn 5 độ mỗi tick để toàn bộ trận pháp tự động quay đều
tp @s ~ ~ ~ ~5 ~

# 2. Vòng tròn ngoài (Bán kính 4.5 block)
particle dust{color:[0.85,0.0,0.0],scale:1.6} ^4.5 ^0.1 ^0 0 0 0 0 1
particle dust{color:[0.85,0.0,0.0],scale:1.6} ^3.897 ^0.1 ^2.25 0 0 0 0 1
particle dust{color:[0.85,0.0,0.0],scale:1.6} ^2.25 ^0.1 ^3.897 0 0 0 0 1
particle dust{color:[0.85,0.0,0.0],scale:1.6} ^0 ^0.1 ^4.5 0 0 0 0 1
particle dust{color:[0.85,0.0,0.0],scale:1.6} ^-2.25 ^0.1 ^3.897 0 0 0 0 1
particle dust{color:[0.85,0.0,0.0],scale:1.6} ^-3.897 ^0.1 ^2.25 0 0 0 0 1
particle dust{color:[0.85,0.0,0.0],scale:1.6} ^-4.5 ^0.1 ^0 0 0 0 0 1
particle dust{color:[0.85,0.0,0.0],scale:1.6} ^-3.897 ^0.1 ^-2.25 0 0 0 0 1
particle dust{color:[0.85,0.0,0.0],scale:1.6} ^-2.25 ^0.1 ^-3.897 0 0 0 0 1
particle dust{color:[0.85,0.0,0.0],scale:1.6} ^0 ^0.1 ^-4.5 0 0 0 0 1
particle dust{color:[0.85,0.0,0.0],scale:1.6} ^2.25 ^0.1 ^-3.897 0 0 0 0 1
particle dust{color:[0.85,0.0,0.0],scale:1.6} ^3.897 ^0.1 ^-2.25 0 0 0 0 1

# 3. Vòng tròn trong (Bán kính 2.5 block)
particle dust{color:[0.3,0.0,0.0],scale:1.2} ^1.768 ^0.1 ^1.768 0 0 0 0 1
particle dust{color:[0.3,0.0,0.0],scale:1.2} ^-1.768 ^0.1 ^1.768 0 0 0 0 1
particle dust{color:[0.3,0.0,0.0],scale:1.2} ^-1.768 ^0.1 ^-1.768 0 0 0 0 1
particle dust{color:[0.3,0.0,0.0],scale:1.2} ^1.768 ^0.1 ^-1.768 0 0 0 0 1

# 4. Cột Huyết Quang trung tâm vươn cao
particle dust{color:[0.75,0.0,0.0],scale:2.2} ~ ~0.5 ~ 0.1 0.8 0.1 0.05 6
particle dust{color:[0.15,0.0,0.0],scale:1.8} ~ ~1.5 ~ 0.15 1.0 0.15 0.03 4
particle soul_fire_flame ~ ~0.2 ~ 0.2 0.4 0.2 0.01 2
