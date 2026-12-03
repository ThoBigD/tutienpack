# ==================== KHỞI TẠO MARKER DOMINO LINH HỒN ====================

tag @s add matu_domino_marker
scoreboard players operation @s matu_domino_delay = @p[tag=matu_tramthien_caster] matu_raycast_step
scoreboard players set #multiplier matu_domino_delay 1
scoreboard players operation @s matu_domino_delay *= #multiplier matu_domino_delay
