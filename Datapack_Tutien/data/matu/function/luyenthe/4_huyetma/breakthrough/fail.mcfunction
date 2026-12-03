# ==================== THẤT BẠI ĐẠI PHÁP HUYẾT TẾ ====================

tag @s remove matu_in_huyette
execute at @s run kill @e[type=marker,tag=matu_huyette_altar,distance=..20]

tellraw @s ["",{"text":"[Huyết Tế Thất Bại] ","color":"dark_red","bold":true},{"text":"Đột phá Huyết Ma thất bại do nhục thân sụp đổ trước phản phệ ma kiếp!","color":"red"}]
playsound minecraft:entity.wither.hurt master @s ~ ~ ~ 2 0.5
