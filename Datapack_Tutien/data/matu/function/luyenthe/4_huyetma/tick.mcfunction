# ==================== TICK LUYỆN THỂ TẦNG 4: HUYẾT MA ====================

# 1. Thuộc tính cường hóa Tầng 4 (Huyết Ma)
attribute @s minecraft:max_health modifier add matu:hp_tang4 180 add_value
attribute @s minecraft:attack_damage modifier add matu:dmg_tang4 45 add_value
attribute @s armor modifier add matu:armor_tang4 25 add_value
attribute @s armor_toughness modifier add matu:toughness_tang4 10 add_value

# 2. Kích hoạt nội tại cơ bản: Ma Huyết Tự Chữa Lành & Nối Liền Gân Cốt
function matu:luyenthe/4_huyetma/passive

# 3. Kỹ năng bị động 1: Sát Sinh Đoạt Huyết (Giết sinh hấp huyết & Thôn phệ huyết mạch)
function matu:luyenthe/4_huyetma/skills/sat_sinh_doat_huyet/tick

# 4. Kỹ năng bị động 2: Tu Luyện Ma Công (Chu thiên tuần hoàn & Cuồng Huyết Ma Nộ)
function matu:luyenthe/4_huyetma/skills/tu_luyen_ma_cong/tick

# 5. Kỹ năng chủ động: Huyết Nguyệt Trảm Thiên đã chuyển lên Luyện Thể Tầng 5 (Ma Giáp)
# function matu:luyenthe/4_huyetma/skills/huyet_nguyet_tram_thien/tick

# 6. Duy trì hoạt động kỹ năng và đan dược các tầng trước
function matu:luyenthe/2_dichcan/dotphaluyenthetang2/phase1_makhi_unlock/skills/tahuyetdan/tick
function matu:luyenthe/2_dichcan/dotphaluyenthetang2/phase1_makhi_unlock/skills/hoancotdan/tick
function matu:luyenthe/2_dichcan/dotphaluyenthetang2/phase1_makhi_unlock/skills/ngu_kiem/tick
function matu:luyenthe/2_dichcan/dotphaluyenthetang2/phase1_makhi_unlock/using_dan

# 7. Giới hạn Ma Khí tối đa Tầng 4 là 500 điểm
scoreboard players set @s[scores={MaTu_MaKhi=500..}] MaTu_MaKhi 500
