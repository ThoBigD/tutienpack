# ==================== TICK HỆ THỐNG LUYỆN THỂ MA TU ====================

# 0. Tự động kiểm tra và nâng cấp lên Tầng 3 nếu người chơi đã nuốt Hoán Cốt Đoạt Tủy Đan
execute as @s[tag=hoancotdan_eat,tag=luyenthe2] at @s run function matu:luyenthe/3_doancot/luyenthe3_up
execute as @s[tag=hoancotdan_eat,tag=!luyenthe3,tag=!luyenthe4,tag=!luyenthe5,tag=!luyenthe6,tag=!luyenthe7,tag=!luyenthe8,tag=!luyenthe9] at @s run function matu:luyenthe/3_doancot/luyenthe3_up

# 1. Điều phối tick theo từng tầng cảnh giới
execute at @s[tag=luyenthe0] run function matu:luyenthe/0_nhapma/tick
execute at @s[tag=luyenthe1] run function matu:luyenthe/1_cuongbi/tick
execute at @s[tag=luyenthe2] run function matu:luyenthe/2_dichcan/tick
execute at @s[tag=luyenthe3] run function matu:luyenthe/3_doancot/tick
execute at @s[tag=luyenthe4] run function matu:luyenthe/4_huyetma/tick
execute at @s[tag=luyenthe5] run function matu:luyenthe/5_magiap/tick
execute at @s[tag=luyenthe6] run function matu:luyenthe/6_satthan/tick
execute at @s[tag=luyenthe7] run function matu:luyenthe/7_diama/tick
execute at @s[tag=luyenthe8] run function matu:luyenthe/8_thienma/tick
execute at @s[tag=luyenthe9] run function matu:luyenthe/9_taohoahuvothan/tick
execute if entity @s[tag=luyenthe5] run function matu:luyenthe/5_magiap/parry/check
execute if entity @s[tag=luyenthe6] run function matu:luyenthe/5_magiap/parry/check
execute if entity @s[tag=luyenthe7] run function matu:luyenthe/5_magiap/parry/check
execute if entity @s[tag=luyenthe8] run function matu:luyenthe/5_magiap/parry/check
execute if entity @s[tag=luyenthe9] run function matu:luyenthe/5_magiap/parry/check
execute at @s[tag=luyenthe6] run function matu:luyenthe/6_satthan/active/tick
execute at @s[tag=luyenthe7] run function matu:luyenthe/6_satthan/active/tick
execute at @s[tag=luyenthe8] run function matu:luyenthe/6_satthan/active/tick
execute at @s[tag=luyenthe9] run function matu:luyenthe/6_satthan/active/tick
execute at @s[tag=luyenthe7] run function matu:luyenthe/6_satthan/active/input_tick
execute at @s[tag=luyenthe8] run function matu:luyenthe/6_satthan/active/input_tick

# 1.5. Tick Đại Pháp Huyết Tế Đột Phá Tầng 4
execute as @s[tag=matu_in_huyette] at @s run function matu:luyenthe/4_huyetma/breakthrough/tick

# Nhắc nhở nếu chưa đạt Luyện Thể 5 trở lên mà dùng kỹ năng Huyết Dạ Kiếm
execute as @s[scores={rightclick=1..},gamemode=!creative,tag=!luyenthe5,tag=!luyenthe6,tag=!luyenthe7,tag=!luyenthe8,tag=!luyenthe9] if items entity @s weapon.mainhand *[custom_data~{matu_weapon:"huyet_da_kiem"}] run tellraw @s ["",{"text":"[Huyết Dạ Kiếm] ","color":"dark_red","bold":true},{"text":"Cần đột phá Luyện Thể Tầng 5 (Ma Giáp) trở lên để khống chế và sử dụng ma kiếm này!","color":"red"}]
# execute as @s[scores={rightclick=1..}] if items entity @s weapon.mainhand *[custom_data~{matu_weapon:"huyet_da_kiem"}] run scoreboard players set @s rightclick 0

# 2. Hiển thị thanh Actionbar
function matu:luyenthe/actionbar

execute at @s[tag=luyenthe6] run function matu:luyenthe/6_satthan/active/input_tick
execute at @s[tag=luyenthe9] run function matu:luyenthe/6_satthan/active/input_tick
execute at @s[tag=luyenthe7] run function matu:luyenthe/7_diama/huyet_te/tick
execute at @s[tag=luyenthe8] run function matu:luyenthe/7_diama/huyet_te/tick
execute at @s[tag=luyenthe9] run function matu:luyenthe/7_diama/huyet_te/tick
