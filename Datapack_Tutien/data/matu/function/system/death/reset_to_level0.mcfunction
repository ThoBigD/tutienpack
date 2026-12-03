# ==================== XÓA BỎ TOÀN BỘ TU VI (MẤT MA TU) ====================

# 1. Xóa hoàn toàn tư cách Ma Tu và các tầng Luyện Thể
tag @s remove MaTu
tag @s remove luyenthe0
tag @s remove luyenthe1
tag @s remove luyenthe2
tag @s remove luyenthe3
tag @s remove luyenthe4
tag @s remove luyenthe5
tag @s remove luyenthe6
tag @s remove luyenthe7
tag @s remove luyenthe8
tag @s remove matu_tech_shift_latched
tag @s remove matu_off_tramthien
tag @s remove matu_off_dash
tag @s remove matu_off_huyette

# 2. Xóa bỏ tất cả các công thức và hiệu ứng đan dược đã mở khóa
tag @s remove lock_recipe1
tag @s remove lock_recipe2
tag @s remove recipe_hoancotdan
tag @s remove recipe_tahuyetdan
tag @s remove hoancotdan_eat
tag @s remove tahuyetdan_eat

# 3. Thu hồi và tiêu hủy ma kiếm nếu đang kích hoạt
tag @s add current_sword_owner
data modify storage matu:ngukiem player_profile set from entity @s UUID
function matu:system/death/clean_sword with storage matu:ngukiem
tag @s remove matu_ngukiem_active
tag @s remove current_sword_owner

# 4. Đặt lại toàn bộ điểm số, thời gian hồi chiêu và ma khí về 0
scoreboard players set @s MaTu_MaKhi 0
scoreboard players set @s MaTu_SwordState 0
scoreboard players set @s MaTu_AttackCD 0
scoreboard players set @s MaTu_HpDrain 0
scoreboard players set @s MaTu_Absorb_Timer 0
scoreboard players set @s MaTu_BocPha_CD 0
scoreboard players set @s MaTu_RightClick 0
scoreboard players set @s matu_huyetmach 0
scoreboard players set @s matu_macong 0
scoreboard players set @s matu_kiem_macong 0
scoreboard players set @s matu_kiem_step 0
scoreboard players set @s matu_macong_timer 0
scoreboard players set @s matu_huyetma_tick 0
scoreboard players set @s matu_magiap_timer 0
scoreboard players set @s matu_satkhi 0
scoreboard players set @s matu_uyap_timer 0
scoreboard players set @s matu_diama_timer 0
scoreboard players set @s matu_thienma_shield_cd 0
scoreboard players set @s vanhon_dash_cd 0
scoreboard players set @s vanhon_dash_timer 0
scoreboard players set @s vanhon_burn_tick 0
tag @s remove vanhon_dashing
tag @s remove vanhon_blood_burn

# 5. Khôi phục chỉ số gốc (20 HP) và gỡ bỏ tất cả thuộc tính tăng cường
attribute @s minecraft:max_health base set 20
attribute @s max_health modifier remove matu:hp_tang1
attribute @s max_health modifier remove matu:hp_tang2
attribute @s max_health modifier remove matu:hp_tang3
attribute @s max_health modifier remove matu:hp_tang4
attribute @s max_health modifier remove matu:hp_tang5
attribute @s max_health modifier remove matu:hp_tang6
attribute @s max_health modifier remove matu:hp_tang7
attribute @s max_health modifier remove matu:hp_tang8
attribute @s max_health modifier remove matu:hp_hm_bonus

attribute @s attack_damage modifier remove matu:dmg_tang1
attribute @s attack_damage modifier remove matu:dmg_tang2
attribute @s attack_damage modifier remove matu:dmg_tang3
attribute @s attack_damage modifier remove matu:dmg_tang4
attribute @s attack_damage modifier remove matu:dmg_tang5
attribute @s attack_damage modifier remove matu:dmg_tang6
attribute @s attack_damage modifier remove matu:dmg_tang7
attribute @s attack_damage modifier remove matu:dmg_tang8
attribute @s attack_damage modifier remove matu:dmg_hm_bonus

attribute @s armor modifier remove matu:armor_tang2
attribute @s armor modifier remove matu:armor_tang3
attribute @s armor modifier remove matu:armor_tang4
attribute @s armor modifier remove matu:armor_tang5
attribute @s armor modifier remove matu:armor_tang6
attribute @s armor modifier remove matu:armor_tang7
attribute @s armor modifier remove matu:armor_tang8
attribute @s armor_toughness modifier remove matu:toughness_tang3
attribute @s armor_toughness modifier remove matu:toughness_tang4
attribute @s armor_toughness modifier remove matu:toughness_tang5
attribute @s armor_toughness modifier remove matu:toughness_tang6
attribute @s armor_toughness modifier remove matu:toughness_tang7
attribute @s armor_toughness modifier remove matu:toughness_tang8
attribute @s knockback_resistance modifier remove matu:kb_tang5
attribute @s knockback_resistance modifier remove matu:kb_tang6
attribute @s knockback_resistance modifier remove matu:kb_tang7
attribute @s knockback_resistance modifier remove matu:kb_tang8

# 6. Thu hồi toàn bộ Advancement cảnh giới và công thức đột phá
advancement revoke @s only matu:dang_cap/nhapma
advancement revoke @s only matu:luyenthe/luyenthe1
advancement revoke @s only matu:luyenthe/luyenthe2
advancement revoke @s only matu:recipe/hoancotdan
advancement revoke @s only matu:recipe/tahuyetdan
