# ==================== ĐIỀU PHỐI HIỆU ỨNG DOMINO LINH HỒN ====================

execute as @e[type=marker,tag=matu_domino_marker] run scoreboard players remove @s matu_domino_delay 1
execute as @e[type=marker,tag=matu_domino_marker,scores={matu_domino_delay=..0}] at @s run function matu:luyenthe/4_huyetma/skills/huyet_nguyet_tram_thien/domino_trigger
