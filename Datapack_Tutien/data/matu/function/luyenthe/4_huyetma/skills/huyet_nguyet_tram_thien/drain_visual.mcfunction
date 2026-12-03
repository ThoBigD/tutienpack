# ==================== VẼ TIA MÁU TỪ SINH LINH ĐANG BỊ HÚT VỀ THANH KIẾM ====================

tag @s add current_drain_caster
execute as @e[tag=current_active_victim,distance=0.5..30] at @s positioned ~ ~0.8 ~ facing entity @e[tag=current_drain_sword,limit=1] feet run function matu:luyenthe/4_huyetma/skills/huyet_nguyet_tram_thien/drain_beam_start
tag @s remove current_drain_caster
