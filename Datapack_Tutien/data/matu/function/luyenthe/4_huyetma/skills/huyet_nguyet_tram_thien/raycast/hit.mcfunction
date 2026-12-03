# ==================== GÂY SÁT THƯƠNG ĐỐI THỦ TRÚNG TRẢM THIÊN ====================

tag @s add matu_tramthien_hit

# 1. Hiệu ứng trúng trảm
particle dust{color:[1.0,0.0,0.0],scale:2.0} ~ ~1 ~ 0.5 0.5 0.5 0.1 20
playsound minecraft:entity.player.attack.crit master @s ~ ~ ~ 1.5 0.8

# 2. Sát thương cơ bản (10 HP)
damage @s 10 player_attack by @p[tag=matu_tramthien_caster]

# 3. Sát thương cộng thêm từ số linh hồn đã hấp thụ và Ma Công
execute if score @p[tag=matu_tramthien_caster] matu_calc_dmg matches 20..29 run damage @s 10 generic by @p[tag=matu_tramthien_caster]
execute if score @p[tag=matu_tramthien_caster] matu_calc_dmg matches 30..39 run damage @s 20 generic by @p[tag=matu_tramthien_caster]
execute if score @p[tag=matu_tramthien_caster] matu_calc_dmg matches 40..49 run damage @s 30 generic by @p[tag=matu_tramthien_caster]
execute if score @p[tag=matu_tramthien_caster] matu_calc_dmg matches 50..59 run damage @s 40 generic by @p[tag=matu_tramthien_caster]
execute if score @p[tag=matu_tramthien_caster] matu_calc_dmg matches 60..69 run damage @s 50 generic by @p[tag=matu_tramthien_caster]
execute if score @p[tag=matu_tramthien_caster] matu_calc_dmg matches 70..79 run damage @s 60 generic by @p[tag=matu_tramthien_caster]
execute if score @p[tag=matu_tramthien_caster] matu_calc_dmg matches 80..89 run damage @s 70 generic by @p[tag=matu_tramthien_caster]
execute if score @p[tag=matu_tramthien_caster] matu_calc_dmg matches 90..99 run damage @s 80 generic by @p[tag=matu_tramthien_caster]
execute if score @p[tag=matu_tramthien_caster] matu_calc_dmg matches 100..149 run damage @s 100 generic by @p[tag=matu_tramthien_caster]
execute if score @p[tag=matu_tramthien_caster] matu_calc_dmg matches 150..199 run damage @s 150 generic by @p[tag=matu_tramthien_caster]
execute if score @p[tag=matu_tramthien_caster] matu_calc_dmg matches 200..249 run damage @s 200 generic by @p[tag=matu_tramthien_caster]
execute if score @p[tag=matu_tramthien_caster] matu_calc_dmg matches 250..299 run damage @s 250 generic by @p[tag=matu_tramthien_caster]
execute if score @p[tag=matu_tramthien_caster] matu_calc_dmg matches 300.. run damage @s 300 generic by @p[tag=matu_tramthien_caster]
