# ==================== RÚT CẠN SINH LINH KHÔNG PHẢI PLAYER (ĐÃ BỊ HÚT) ====================

particle dust{color:[1.0,0.0,0.0],scale:2.5} ~ ~1 ~ 1.5 0.8 1.5 0.05 50
playsound minecraft:entity.wither.shoot master @s ~ ~ ~ 1.8 0.5

# 1. Đánh dấu để Vạn Hồn Phiên không hút lại những sinh linh đã bị Huyết Dạ Kiếm thôn phệ
execute as @e[tag=matu_drained] run tag @s add vanhon_soul_drained

# 2. Rút cạn toàn bộ sinh lực các quái vật / sinh linh THỰC SỰ ĐÃ BỊ HÚT (tag=matu_drained)
execute as @e[tag=matu_drained,type=!player,type=!item,type=!arrow,type=!experience_orb,type=!armor_stand,type=!item_display,type=!block_display,type=!interaction,type=!marker] at @s run damage @s 9999 generic by @p[scores={matu_tramthien_state=1..}]

# 2. Dọn dẹp tag đánh dấu trên các sinh linh
tag @e[tag=matu_drained] remove matu_drained
tag @e[tag=matu_chained] remove matu_chained
tag @e[tag=bounce_source] remove bounce_source
tag @e[tag=current_active_victim] remove current_active_victim
tag @e[tag=matu_drain_cooldown] remove matu_drain_cooldown
