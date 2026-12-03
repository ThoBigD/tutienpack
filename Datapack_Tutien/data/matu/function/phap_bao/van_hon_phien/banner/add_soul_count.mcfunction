# ==================== MACRO: CONG DON STACK VA THEM VAO POOL ====================
# Nhan macro param: $(type), $(name)

# 1. Cong don so linh hon cua rieng loai entity nay
$scoreboard players add #soul_$(type) vanhon_soul_stack 1
$execute store result storage matu:vanhon current_soul.count int 1 run scoreboard players get #soul_$(type) vanhon_soul_stack

# 2. Neu day la linh hon dau tien cua loai nay -> Them vao soul_pool de oan hon lay ra tan cong
scoreboard players add #pool_size vanhon_pool_size 0
$execute if score #soul_$(type) vanhon_soul_stack matches 1 run scoreboard players add #pool_size vanhon_pool_size 1
$execute if score #soul_$(type) vanhon_soul_stack matches 1 run data modify storage matu:vanhon soul_pool append from storage matu:vanhon current_soul

# 3. Goi tiep macro merge_soul de dong bo storage va thong bao
function matu:phap_bao/van_hon_phien/banner/merge_soul with storage matu:vanhon current_soul
