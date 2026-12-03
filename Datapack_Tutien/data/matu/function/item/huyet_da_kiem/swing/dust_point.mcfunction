# Bien doi diem sang toa do local cua display: translation + roll * scale * diem.
$scoreboard players set #height matu_slash_dust $(height)
$scoreboard players set #depth matu_slash_dust $(depth)
scoreboard players operation #height matu_slash_dust *= #scale matu_slash_dust
scoreboard players operation #height matu_slash_dust /= #unit matu_slash_dust
scoreboard players operation #depth matu_slash_dust *= #scale matu_slash_dust
scoreboard players operation #depth matu_slash_dust /= #unit matu_slash_dust
scoreboard players operation #dx matu_slash_dust = #height matu_slash_dust
scoreboard players operation #dx matu_slash_dust *= #sin matu_slash_dust
scoreboard players operation #dx matu_slash_dust /= #unit matu_slash_dust
scoreboard players operation #dy matu_slash_dust = #height matu_slash_dust
scoreboard players operation #dy matu_slash_dust *= #cos matu_slash_dust
scoreboard players operation #dy matu_slash_dust /= #unit matu_slash_dust
scoreboard players operation #x matu_slash_dust = #tx matu_slash_dust
scoreboard players operation #x matu_slash_dust -= #dx matu_slash_dust
scoreboard players operation #dy matu_slash_dust += #ty matu_slash_dust
scoreboard players operation #depth matu_slash_dust += #tz matu_slash_dust
execute store result storage matu:slash dust.x double 0.0001 run scoreboard players get #x matu_slash_dust
execute store result storage matu:slash dust.y double 0.0001 run scoreboard players get #dy matu_slash_dust
execute store result storage matu:slash dust.z double 0.0001 run scoreboard players get #depth matu_slash_dust
function matu:item/huyet_da_kiem/swing/dust_emit with storage matu:slash dust
