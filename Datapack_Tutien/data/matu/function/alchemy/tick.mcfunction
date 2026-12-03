scoreboard players remove @s matu_brew_timer 1
title @s actionbar ["",{"text":"Đang luyện Huyết Ma Đan: ","color":"dark_red"},{"score":{"name":"@s","objective":"matu_brew_timer"},"color":"gold"},{"text":" ticks","color":"gray"}]
execute if score @s matu_brew_timer matches ..0 run function matu:alchemy/finish
