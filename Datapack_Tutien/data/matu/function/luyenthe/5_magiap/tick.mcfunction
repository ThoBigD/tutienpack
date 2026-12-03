# ==================== TICK LUYEN THE TANG 5: MA GIAP ====================

# 1. Thuoc tinh cuong hoa Tang 5 (Ma Giap)
attribute @s minecraft:max_health modifier add matu:hp_tang5 260 add_value
attribute @s minecraft:attack_damage modifier add matu:dmg_tang5 65 add_value
attribute @s armor modifier add matu:armor_tang5 30 add_value
attribute @s armor_toughness modifier add matu:toughness_tang5 16 add_value
attribute @s knockback_resistance modifier add matu:kb_tang5 0.4 add_value

# 2. Noi tai Ma Giap (Dao thuong bat nhap & Thuy hoa bat dich)
function matu:luyenthe/5_magiap/passive

# 3. Ke thua ky nang Tang 4 (Sat Sinh Doat Huyet, Tu Luyen Ma Cong, Huyet Nguyet Tram Thien)
function matu:luyenthe/4_huyetma/skills/sat_sinh_doat_huyet/tick
function matu:luyenthe/4_huyetma/skills/tu_luyen_ma_cong/tick
function matu:luyenthe/4_huyetma/skills/huyet_nguyet_tram_thien/tick

# 4. Ke thua ky nang va dan duoc cac tang truoc
function matu:luyenthe/2_dichcan/dotphaluyenthetang2/phase1_makhi_unlock/skills/tahuyetdan/tick
function matu:luyenthe/2_dichcan/dotphaluyenthetang2/phase1_makhi_unlock/skills/hoancotdan/tick
function matu:luyenthe/2_dichcan/dotphaluyenthetang2/phase1_makhi_unlock/skills/ngu_kiem/tick
function matu:luyenthe/2_dichcan/dotphaluyenthetang2/phase1_makhi_unlock/using_dan

# 5. Gioi han Ma Khi toi da Tang 5 la 800 diem
scoreboard players set @s[scores={MaTu_MaKhi=800..}] MaTu_MaKhi 800
