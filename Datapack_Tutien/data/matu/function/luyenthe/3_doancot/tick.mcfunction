# ==================== TICK LUYỆN THỂ TẦNG 3: ĐOẠN CỐT ====================

# 1. Cơ chế khắc phục tự động nếu từng bị kẹt ở Tầng 2
execute if entity @s[tag=hoancotdan_eat,tag=luyenthe2] run tag @s remove luyenthe2
execute if entity @s[tag=hoancotdan_eat,tag=!luyenthe3,tag=!luyenthe4] run tag @s add luyenthe3

# 2. Thuộc tính cường hóa Tầng 3 (Đoạn Cốt)
attribute @s minecraft:max_health modifier add matu:hp_tang3 120 add_value
attribute @s minecraft:attack_damage modifier add matu:dmg_tang3 30 add_value
attribute @s armor modifier add matu:armor_tang3 20 add_value
attribute @s armor_toughness modifier add matu:toughness_tang3 6 add_value

# 3. Duy trì hoạt động kỹ năng và đan dược
function matu:luyenthe/2_dichcan/dotphaluyenthetang2/phase1_makhi_unlock/skills/tahuyetdan/tick
function matu:luyenthe/2_dichcan/dotphaluyenthetang2/phase1_makhi_unlock/skills/hoancotdan/tick
function matu:luyenthe/2_dichcan/dotphaluyenthetang2/phase1_makhi_unlock/skills/ngu_kiem/tick
function matu:luyenthe/2_dichcan/dotphaluyenthetang2/phase1_makhi_unlock/using_dan

# 4. Giới hạn Ma Khí tối đa Tầng 3 là 300 điểm
scoreboard players set @s[scores={MaTu_MaKhi=300..}] MaTu_MaKhi 300

# 5. Đủ 300 Ma Khí thì dùng lò Brewing Stand để sơ chế Huyết Ma Đan, không tạo đan tự động.