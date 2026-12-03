# ==================== RÚT MÁU & TRÓI BUỘC ENTITY KHI BỊ HÚT ====================

# 1. Phát sáng (Glowing) và bất động hoàn toàn (Slowness 255)
effect give @s minecraft:glowing 5 0 true
effect give @s minecraft:slowness 5 255 true

# 2. Âm thanh hút máu và tiếng xích hồn ma đạo
playsound minecraft:entity.warden.heartbeat master @s ~ ~ ~ 0.9 1.8
playsound minecraft:block.chain.place master @s ~ ~ ~ 1.0 0.8
playsound minecraft:entity.elder_guardian.curse master @s ~ ~ ~ 0.4 1.8

# 3. Hiệu ứng khí huyết bùng lên trói chặt thân thể
particle dust{color:[1.0,0.1,0.1],scale:1.8} ~ ~1 ~ 0.3 0.5 0.3 0.04 12
particle soul ~ ~0.5 ~ 0.25 0.5 0.25 0.03 4

# 4. Reset HurtTime để sinh linh nhận sát thương liên tục
execute unless entity @s[type=player] run data modify entity @s HurtTime set value 0s

# 5. Gây sát thương rút linh lực: 3 HP
damage @s 3 generic by @p[scores={matu_tramthien_state=1..}]

# 6. Đánh dấu và cộng dồn sinh linh đã hấp thụ vào thanh kiếm
execute unless entity @s[tag=matu_drained] run scoreboard players add @p[scores={matu_tramthien_state=1..}] matu_tramthien_souls 1
tag @s add matu_drained
