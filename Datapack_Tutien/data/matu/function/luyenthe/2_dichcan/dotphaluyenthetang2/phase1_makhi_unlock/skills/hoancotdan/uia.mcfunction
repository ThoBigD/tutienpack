# Xóa 1 viên Cửu U Hoán Cốt Đan
clear @s minecraft:paper[custom_data={matu:{id:"hoan_cot_dan"}}] 1

# Gắn tag đã ăn đan hoán cốt
tag @s add hoancotdan_eat

# Nâng cấp cảnh giới lên Luyện Thể Tầng 3 (Đoạn Cốt)
function matu:luyenthe/3_doancot/luyenthe3_up
