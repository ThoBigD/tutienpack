# ==================== VONG LAP KHAU TRU SOUL POOL ====================

execute if score #pop_count matu_calc_dmg matches 1.. if data storage matu:vanhon soul_pool[0] run data remove storage matu:vanhon soul_pool[0]
execute if score #pop_count matu_calc_dmg matches 1.. if score #pool_size vanhon_pool_size matches 1.. run scoreboard players remove #pool_size vanhon_pool_size 1
scoreboard players remove #pop_count matu_calc_dmg 1
execute if score #pop_count matu_calc_dmg matches 1.. if data storage matu:vanhon soul_pool[0] run function matu:phap_bao/van_hon_phien/banner/deduct_pool_loop
