# On tier 7+, a fresh marked target makes F begin Huyet Te; otherwise use the aerial jump.
execute if entity @s[tag=luyenthe7,tag=!matu_off_huyette] if score @s matu_huyette_marked_target matches 1.. run function matu:luyenthe/7_diama/huyet_te/start
execute if entity @s[tag=luyenthe8,tag=!matu_off_huyette] if score @s matu_huyette_marked_target matches 1.. run function matu:luyenthe/7_diama/huyet_te/start
execute if entity @s[tag=luyenthe9,tag=!matu_off_huyette] if score @s matu_huyette_marked_target matches 1.. run function matu:luyenthe/7_diama/huyet_te/start
execute unless entity @s[tag=matu_huyette_active] if entity @s[nbt={OnGround:0b}] if score @s matu_double_jump_used matches 0 run function matu:luyenthe/6_satthan/active/double_jump