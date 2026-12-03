# ==================== TICK LUYỆN THỂ TẦNG 2: DỊCH CÂN ====================

# 0. Khắc phục tức thì: Nếu người chơi đã nuốt Hoán Cốt Đoạt Tủy Đan thì thăng cấp ngay lên Tầng 3
execute if entity @s[tag=hoancotdan_eat] run function matu:luyenthe/3_doancot/luyenthe3_up
execute if entity @s[tag=hoancotdan_eat] run return 0

# 1. Thuộc tính cường hóa Tầng 2
attribute @s minecraft:max_health modifier add matu:hp_tang2 80 add_value
attribute @s minecraft:attack_damage modifier add matu:dmg_tang2 20 add_value
attribute @s armor modifier add matu:armor_tang2 15 add_value

# 2. Phản phệ
scoreboard players add @s[scores={MaTu_MaKhi=5..}] MaTu_PhanPhe 1

execute at @s[scores={MaTu_MaKhi=5..99,MaTu_PhanPhe=40..}] run function matu:luyenthe/2_dichcan/phanphe/giaidoan1
execute at @s[scores={MaTu_MaKhi=100..199,MaTu_PhanPhe=140..}] run function matu:luyenthe/2_dichcan/phanphe/giaidoan2
execute at @s[scores={MaTu_MaKhi=200..,MaTu_PhanPhe=20..}] run function matu:luyenthe/2_dichcan/phanphe/giaidoan3

# 3. Mở khóa công thức và kỹ năng Tầng 2
function matu:luyenthe/2_dichcan/dotphaluyenthetang2/tick

# 4. Giới hạn Ma Khí tối đa
scoreboard players set @s[scores={MaTu_MaKhi=99..},tag=!tahuyetdan_eat] MaTu_MaKhi 99
scoreboard players set @s[scores={MaTu_MaKhi=199..},tag=!hoancotdan_eat] MaTu_MaKhi 199
scoreboard players set @s[scores={MaTu_MaKhi=300..}] MaTu_MaKhi 300
