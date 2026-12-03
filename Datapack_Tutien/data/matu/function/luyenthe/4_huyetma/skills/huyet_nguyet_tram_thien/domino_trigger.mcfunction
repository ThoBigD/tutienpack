# ==================== DOMINO LINH HỒN NỔ TỪ TỪ BAY VÚT LÊN TRỜI ====================

# 1. Âm thanh bùng nổ tàn hồn liên hoàn
playsound minecraft:entity.generic.explode block @a ~ ~ ~ 0.4 1.5
playsound minecraft:block.sculk_shrieker.shriek block @a ~ ~ ~ 0.3 1.7
playsound minecraft:entity.allay.ambient_without_item block @a ~ ~ ~ 0.6 0.5

# 2. Hiệu ứng bộc phá tại mặt đất
particle minecraft:explosion ~ ~0.5 ~ 0.2 0.2 0.2 0 1
particle minecraft:dust{color:[1.0,0.05,0.05],scale:2.5} ~ ~0.5 ~ 0.5 0.3 0.5 0.08 12
particle minecraft:block{block_state:{Name:redstone_block}} ~ ~0.5 ~ 0.4 0.3 0.4 0.1 6

# 3. Cột linh hồn bùng nổ bay vút thẳng lên trời (Tầng 1 -> Tầng 4)
particle minecraft:soul ~ ~0.5 ~ 0.3 0.8 0.3 0.08 8
particle minecraft:sculk_soul ~ ~0.5 ~ 0.3 1.0 0.3 0.12 6

particle minecraft:soul ~ ~2.5 ~ 0.25 1.2 0.25 0.1 8
particle minecraft:sculk_soul ~ ~2.5 ~ 0.25 1.4 0.25 0.14 6
particle minecraft:dust{color:[0.85,0.0,0.0],scale:2.0} ~ ~2.0 ~ 0.3 1.0 0.3 0.05 10

particle minecraft:soul ~ ~5.0 ~ 0.2 1.5 0.2 0.15 6
particle minecraft:sculk_soul ~ ~5.0 ~ 0.2 1.8 0.2 0.18 5

particle minecraft:soul ~ ~8.0 ~ 0.2 1.5 0.2 0.2 4

# 4. Tiêu hủy marker sau khi hoàn tất nổ
kill @s
