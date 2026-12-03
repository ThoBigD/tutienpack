# ==================== LOAD PHAP BAO: VAN HON PHIEN ====================

# 1. He thong linh hon & thoi gian
scoreboard objectives add vanhon_souls dummy "Van Hon: Souls"
scoreboard objectives add vanhon_kills totalKillCount "Van Hon: Total Kills"
scoreboard objectives add vanhon_deathtime dummy "Van Hon: Death Time"
scoreboard objectives add vanhon_attack_cd dummy "Van Hon: Attack CD"
scoreboard objectives add vanhon_deploy_cd dummy "Van Hon: Deploy CD"
scoreboard objectives add vanhon_back_timer dummy "Van Hon: Back Timer"
scoreboard objectives add vanhon_owner_uid dummy "Van Hon: Owner UID"
scoreboard objectives add matu_owner_uid dummy "Van Hon: Owner UID"
scoreboard objectives add matu_uid dummy "Ma Tu: Player UID"
scoreboard objectives add vanhon_target_hp dummy "Van Hon: Target HP"
scoreboard objectives add vanhon_calc_dist dummy "Van Hon: Calc Dist"
scoreboard objectives add vanhon_dist_dmg dummy "Van Hon: Dist DMG"
scoreboard objectives add vanhon_head_type dummy "Van Hon: Head Type"
scoreboard objectives add vanhon_has_flag dummy "Van Hon: Has Flag"
scoreboard objectives add vanhon_life dummy "Van Hon: Life"
scoreboard objectives add vanhon_soul_stack dummy "Van Hon: Soul Stack"
scoreboard objectives add vanhon_pool_size dummy "Van Hon: Pool Size"
scoreboard objectives add vanhon_pool_index dummy "Van Hon: Pool Index"

# 2. He thong su dung brush & rightclick
scoreboard objectives add matu_use_brush minecraft.used:minecraft.brush
scoreboard objectives add rightclick dummy "Right Click"
