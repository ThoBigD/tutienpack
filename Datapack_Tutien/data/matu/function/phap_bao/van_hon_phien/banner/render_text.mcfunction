# ==================== RENDER TEXT DISPLAY CUA CO (MACRO) ====================

$data modify entity @s text set value {"text":"","extra":[{"text":"[ Vạn Hồn Phiên ]","color":"dark_purple","bold":true},{"text":"\n"},{"selector":"@a[scores={matu_uid=$(uid)},limit=1]","color":"gold","bold":true},{"text":" | ","color":"dark_purple","bold":true},{"text":"$(souls)","color":"aqua","bold":true}]}

$execute unless entity @a[scores={matu_uid=$(uid)}] run data modify entity @s text set value {"text":"","extra":[{"text":"[ Vạn Hồn Phiên ]","color":"dark_purple","bold":true},{"text":"\n"},{"selector":"@p","color":"gold","bold":true},{"text":" | ","color":"dark_purple","bold":true},{"text":"$(souls)","color":"aqua","bold":true}]}
