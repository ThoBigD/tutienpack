# ==================== ĐIỀU PHỐI ACTIONBAR ====================

# 0. Ưu tiên hiển thị thông báo Actionbar tạm thời (khi vừa chọn kiếm)
execute if score @s matu_actionbar_timer matches 1.. run title @s actionbar ["",{"text":"[Huyết Dạ Kiếm] ","color":"dark_red","bold":true},{"text":"Nội Tại: ","color":"gray"},{"score":{"name":"@s","objective":"matu_macong"},"color":"dark_red","bold":true},{"text":" Điểm | Kiếm: ","color":"gray"},{"score":{"name":"@s","objective":"matu_kiem_step"},"color":"gold","bold":true},{"text":"/10","color":"gray"}]
execute if score @s matu_actionbar_timer matches 1.. run scoreboard players remove @s matu_actionbar_timer 1
execute if score @s matu_actionbar_timer matches 1.. run return 1

# Initialize missing scores for new players
execute unless score @s MaTu_Ngukiem_CD = @s MaTu_Ngukiem_CD run scoreboard players set @s MaTu_Ngukiem_CD 0
execute unless score @s MaTu_BocPha_CD = @s MaTu_BocPha_CD run scoreboard players set @s MaTu_BocPha_CD 0

# Reset actionbar storage
data modify storage matu:actionbar nk_prefix set value ""
data modify storage matu:actionbar nk_val set value ""
data modify storage matu:actionbar nk_suffix set value ""
data modify storage matu:actionbar nk_color set value "white"

data modify storage matu:actionbar bp_prefix set value ""
data modify storage matu:actionbar bp_val set value ""
data modify storage matu:actionbar bp_suffix set value ""
data modify storage matu:actionbar bp_color set value "white"

data modify storage matu:actionbar mc_prefix set value ""
data modify storage matu:actionbar mc_val set value ""
data modify storage matu:actionbar mc_suffix set value ""

# Calculate seconds (Ceil division for better UX)
scoreboard players set #twenty matu_math 20

scoreboard players operation @s MaTu_Ngukiem_Sec = @s MaTu_Ngukiem_CD
execute if score @s MaTu_Ngukiem_Sec matches 1.. run scoreboard players add @s MaTu_Ngukiem_Sec 19
scoreboard players operation @s MaTu_Ngukiem_Sec /= #twenty matu_math

scoreboard players operation @s MaTu_BocPha_Sec = @s MaTu_BocPha_CD
execute if score @s MaTu_BocPha_Sec matches 1.. run scoreboard players add @s MaTu_BocPha_Sec 19
scoreboard players operation @s MaTu_BocPha_Sec /= #twenty matu_math

# Ngự Kiếm (Unlock at luyenthe2)
execute if entity @s[tag=tahuyetdan_eat] run data modify storage matu:actionbar nk_prefix set value " | Huyết Ngự Kiếm: "
execute if entity @s[tag=tahuyetdan_eat] if score @s MaTu_Ngukiem_CD matches 0 unless entity @s[tag=matu_ngukiem_active] run data modify storage matu:actionbar nk_val set value "Ready"
execute if entity @s[tag=tahuyetdan_eat] if score @s MaTu_Ngukiem_CD matches 0 unless entity @s[tag=matu_ngukiem_active] run data modify storage matu:actionbar nk_color set value "green"
execute if entity @s[tag=tahuyetdan_eat] if entity @s[tag=matu_ngukiem_active] run data modify storage matu:actionbar nk_val set value "Active"
execute if entity @s[tag=tahuyetdan_eat] if entity @s[tag=matu_ngukiem_active] run data modify storage matu:actionbar nk_color set value "aqua"
execute if entity @s[tag=tahuyetdan_eat] if score @s MaTu_Ngukiem_CD matches 1.. run execute store result storage matu:actionbar nk_val int 1 run scoreboard players get @s MaTu_Ngukiem_Sec
execute if entity @s[tag=tahuyetdan_eat] if score @s MaTu_Ngukiem_CD matches 1.. run data modify storage matu:actionbar nk_suffix set value "s"
execute if entity @s[tag=tahuyetdan_eat] if score @s MaTu_Ngukiem_CD matches 1.. run data modify storage matu:actionbar nk_color set value "red"
execute if entity @s[tag=tahuyetdan_eat,tag=matu_off_ngukiem] run data modify storage matu:actionbar nk_val set value "OFF"
execute if entity @s[tag=tahuyetdan_eat,tag=matu_off_ngukiem] run data modify storage matu:actionbar nk_color set value "dark_gray"
execute if entity @s[tag=tahuyetdan_eat,tag=matu_off_ngukiem] run data modify storage matu:actionbar nk_suffix set value ""

# Bộc Phá (Unlock at hoancotdan_eat)
execute if entity @s[tag=hoancotdan_eat] run data modify storage matu:actionbar bp_prefix set value " | Bộc Phá: "
execute if entity @s[tag=hoancotdan_eat] if score @s MaTu_BocPha_CD matches 0 run data modify storage matu:actionbar bp_val set value "Ready"
execute if entity @s[tag=hoancotdan_eat] if score @s MaTu_BocPha_CD matches 0 run data modify storage matu:actionbar bp_color set value "green"
execute if entity @s[tag=hoancotdan_eat] if score @s MaTu_BocPha_CD matches 1.. run execute store result storage matu:actionbar bp_val int 1 run scoreboard players get @s MaTu_BocPha_Sec
execute if entity @s[tag=hoancotdan_eat] if score @s MaTu_BocPha_CD matches 1.. run data modify storage matu:actionbar bp_suffix set value "s"
execute if entity @s[tag=hoancotdan_eat] if score @s MaTu_BocPha_CD matches 1.. run data modify storage matu:actionbar bp_color set value "red"
execute if entity @s[tag=hoancotdan_eat,tag=matu_off_bocpha] run data modify storage matu:actionbar bp_val set value "OFF"
execute if entity @s[tag=hoancotdan_eat,tag=matu_off_bocpha] run data modify storage matu:actionbar bp_color set value "dark_gray"
execute if entity @s[tag=hoancotdan_eat,tag=matu_off_bocpha] run data modify storage matu:actionbar bp_suffix set value ""

# Ma Công Nội Tại (Mở khóa ở Luyện Thể 4 trở lên hoặc khi cầm Huyết Dạ Kiếm)
execute if entity @s[tag=luyenthe4] run data modify storage matu:actionbar mc_prefix set value " | Ma Công: "
execute if entity @s[tag=luyenthe4] run execute store result storage matu:actionbar mc_val int 1 run scoreboard players get @s matu_macong
execute if entity @s[tag=luyenthe4] run data modify storage matu:actionbar mc_suffix set value " Điểm"

execute if entity @s[tag=luyenthe5] run data modify storage matu:actionbar mc_prefix set value " | Ma Công: "
execute if entity @s[tag=luyenthe5] run execute store result storage matu:actionbar mc_val int 1 run scoreboard players get @s matu_macong
execute if entity @s[tag=luyenthe5] run data modify storage matu:actionbar mc_suffix set value " Điểm"

execute if entity @s[tag=luyenthe6] run data modify storage matu:actionbar mc_prefix set value " | Ma Công: "
execute if entity @s[tag=luyenthe6] run execute store result storage matu:actionbar mc_val int 1 run scoreboard players get @s matu_macong
execute if entity @s[tag=luyenthe6] run data modify storage matu:actionbar mc_suffix set value " Điểm"

execute if entity @s[tag=luyenthe7] run data modify storage matu:actionbar mc_prefix set value " | Ma Công: "
execute if entity @s[tag=luyenthe7] run execute store result storage matu:actionbar mc_val int 1 run scoreboard players get @s matu_macong
execute if entity @s[tag=luyenthe7] run data modify storage matu:actionbar mc_suffix set value " Điểm"

execute if entity @s[tag=luyenthe8] run data modify storage matu:actionbar mc_prefix set value " | Ma Công: "
execute if entity @s[tag=luyenthe8] run execute store result storage matu:actionbar mc_val int 1 run scoreboard players get @s matu_macong
execute if entity @s[tag=luyenthe8] run data modify storage matu:actionbar mc_suffix set value " Điểm"
execute if entity @s[tag=luyenthe9] run data modify storage matu:actionbar mc_prefix set value " | Ma Công: "
execute if entity @s[tag=luyenthe9] run execute store result storage matu:actionbar mc_val int 1 run scoreboard players get @s matu_macong
execute if entity @s[tag=luyenthe9] run data modify storage matu:actionbar mc_suffix set value " Điểm"

execute unless entity @s[tag=luyenthe4] unless entity @s[tag=luyenthe5] unless entity @s[tag=luyenthe6] unless entity @s[tag=luyenthe7] unless entity @s[tag=luyenthe8] unless entity @s[tag=luyenthe9] if items entity @s weapon.mainhand *[custom_data~{matu_weapon:"huyet_da_kiem"}] run data modify storage matu:actionbar mc_prefix set value " | Ma Công: "
execute unless entity @s[tag=luyenthe4] unless entity @s[tag=luyenthe5] unless entity @s[tag=luyenthe6] unless entity @s[tag=luyenthe7] unless entity @s[tag=luyenthe8] unless entity @s[tag=luyenthe9] if items entity @s weapon.mainhand *[custom_data~{matu_weapon:"huyet_da_kiem"}] run execute store result storage matu:actionbar mc_val int 1 run scoreboard players get @s matu_macong
execute unless entity @s[tag=luyenthe4] unless entity @s[tag=luyenthe5] unless entity @s[tag=luyenthe6] unless entity @s[tag=luyenthe7] unless entity @s[tag=luyenthe8] unless entity @s[tag=luyenthe9] if items entity @s weapon.mainhand *[custom_data~{matu_weapon:"huyet_da_kiem"}] run data modify storage matu:actionbar mc_suffix set value " Điểm"

# Pháp Bảo Vạn Hồn Phiên (Khi cầm trên tay chính hiển thị số hồn đã thu nạp)
execute if items entity @s weapon.mainhand brush[custom_data={matu_weapon:"van_hon_phien"}] run data modify storage matu:actionbar mc_prefix set value " | Vạn Hồn: "
execute if items entity @s weapon.mainhand brush[custom_data={matu_weapon:"van_hon_phien"}] run execute store result storage matu:actionbar mc_val int 1 run scoreboard players get @s vanhon_souls
execute if items entity @s weapon.mainhand brush[custom_data={matu_weapon:"van_hon_phien"}] run data modify storage matu:actionbar mc_suffix set value " Hồn"
execute if items entity @s weapon.mainhand brush[custom_data={matu_weapon:"van_hon_phien"}] if entity @s[tag=vanhon_blood_burn] run data modify storage matu:actionbar mc_suffix set value " Hồn [Nhiên Huyết]"

# Actionbar Macro
function matu:luyenthe/actionbar_display with storage matu:actionbar
