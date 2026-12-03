# ==================== TIA LINH HON BAY VE LA CO (HAP THU) ====================

# 1. Hat bui ma khi tim & linh hon ve doc theo duong bay
particle dust{color:[0.5,0.0,0.8],scale:1.2} ~ ~ ~ 0.02 0.02 0.02 0 1
particle soul ~ ~ ~ 0 0 0 0 1

# 2. Khi cham toi la co (khoang cach <= 2.5 block) -> Nhap hon vao co va ket thuc
execute if entity @e[type=interaction,tag=vanhon_banner_interaction,distance=..2.5] run particle dust{color:[0.6,0.0,0.9],scale:2.0} ~ ~ ~ 0.4 0.6 0.4 0.05 12
execute if entity @e[type=interaction,tag=vanhon_banner_interaction,distance=..2.5] run particle soul ~ ~ ~ 0.3 0.6 0.3 0.03 8
execute if entity @e[type=interaction,tag=vanhon_banner_interaction,distance=..2.5] run return 1

# 3. Dem lui buoc de tranh lap vo tan
scoreboard players remove #beam_step vanhon_calc_dist 1
execute if score #beam_step vanhon_calc_dist matches 1.. unless entity @e[type=interaction,tag=vanhon_banner_interaction,distance=..2.5] positioned ^ ^ ^1.0 run function matu:phap_bao/van_hon_phien/banner/drain_beam
