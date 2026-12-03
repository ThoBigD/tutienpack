# ==================== XU LY TUONG TAC TREN LA CO ====================

# 1. Kiem tra xem co su kien Right Click (interaction) hoac Attack (attack)
execute if data entity @s interaction run function matu:phap_bao/van_hon_phien/banner/handle_click
execute if data entity @s attack run function matu:phap_bao/van_hon_phien/banner/handle_attack
