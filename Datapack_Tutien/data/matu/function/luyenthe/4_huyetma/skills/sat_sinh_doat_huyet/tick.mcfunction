# ==================== TICK KỸ NĂNG: SÁT SINH ĐOẠT HUYẾT ====================

# 1. Bắt sự kiện giết quái / người chơi để kích hoạt thôn phệ
execute as @s[scores={MaTu_count_kills=1..}] at @s run function matu:luyenthe/4_huyetma/skills/sat_sinh_doat_huyet/trigger

# 2. Duy trì chỉ số thuộc tính Huyết Mạch theo từng mốc tích lũy
execute if score @s matu_huyetmach matches 10..19 run attribute @s minecraft:max_health modifier add matu:hp_hm_bonus 10 add_value
execute if score @s matu_huyetmach matches 10..19 run attribute @s minecraft:attack_damage modifier add matu:dmg_hm_bonus 2 add_value

execute if score @s matu_huyetmach matches 20..29 run attribute @s minecraft:max_health modifier add matu:hp_hm_bonus 20 add_value
execute if score @s matu_huyetmach matches 20..29 run attribute @s minecraft:attack_damage modifier add matu:dmg_hm_bonus 4 add_value

execute if score @s matu_huyetmach matches 30..39 run attribute @s minecraft:max_health modifier add matu:hp_hm_bonus 30 add_value
execute if score @s matu_huyetmach matches 30..39 run attribute @s minecraft:attack_damage modifier add matu:dmg_hm_bonus 6 add_value

execute if score @s matu_huyetmach matches 40..49 run attribute @s minecraft:max_health modifier add matu:hp_hm_bonus 40 add_value
execute if score @s matu_huyetmach matches 40..49 run attribute @s minecraft:attack_damage modifier add matu:dmg_hm_bonus 8 add_value

execute if score @s matu_huyetmach matches 50.. run attribute @s minecraft:max_health modifier add matu:hp_hm_bonus 50 add_value
execute if score @s matu_huyetmach matches 50.. run attribute @s minecraft:attack_damage modifier add matu:dmg_hm_bonus 10 add_value
