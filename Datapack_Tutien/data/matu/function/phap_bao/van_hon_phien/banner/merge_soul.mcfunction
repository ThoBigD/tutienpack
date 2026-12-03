# ==================== MACRO: DONG BO STORAGE VA HIEN THI ACTIONBAR ====================
# Nhan macro param: $(type), $(name), $(count)

# 1. Luu tru so luong loai entity nay vao storage matu:vanhon
$execute store result storage matu:vanhon souls_by_type.$(type) int 1 run scoreboard players get #soul_$(type) vanhon_soul_stack

# 2. Hien thi thong bao Actionbar ro rang ve loai linh hon doc nhat va so stack hien tai
$execute as @a[distance=..50] run title @s actionbar ["",{"text":"[Vạn Hồn Phiên] ","color":"dark_purple","bold":true},{"text":"+1 Hồn $(name) ","color":"aqua","bold":true},{"text":"(Loài này: ","color":"gray"},{"text":"$(count)","color":"yellow","bold":true},{"text":", Tổng: ","color":"gray"},{"score":{"name":"@s","objective":"vanhon_souls"},"color":"gold","bold":true},{"text":" Hồn)","color":"gray"}]
