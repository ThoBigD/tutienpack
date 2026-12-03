# ==================== RAYCAST TIM DIEM DAT CO (POINT A) ====================

# 1. Neu tia di vao mot khoi dac tren mat dat -> Can le mat tren cua khoi (On Ground)
execute unless block ~ ~ ~ #minecraft:air unless block ~ ~ ~ #minecraft:replaceable run function matu:phap_bao/van_hon_phien/banner/snap_to_ground
execute if entity @e[tag=vanhon_deploy_spot] run return 1

# 2. Tien them 0.2 block ve phia crosshair
scoreboard players remove #ray_step vanhon_calc_dist 1
execute if score #ray_step vanhon_calc_dist matches 1.. positioned ^ ^ ^0.2 run function matu:phap_bao/van_hon_phien/banner/raycast_spot

# 3. Neu het buoc ma chua cham khoi (nhin ngang hoac len troi) -> Tim mat dat phia truoc nguoi choi
execute if score #ray_step vanhon_calc_dist matches 0 unless entity @e[tag=vanhon_deploy_spot] run function matu:phap_bao/van_hon_phien/banner/drop_to_ground
