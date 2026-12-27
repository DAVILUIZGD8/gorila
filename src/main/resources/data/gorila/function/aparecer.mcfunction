scoreboard players operation #resta gorila_c = #intervalo gorila_c
execute if entity @e[type=item_display,tag=gorila] run return 0
execute unless entity @a[gamemode=!spectator] run return 0
execute as @r[gamemode=!spectator] at @s run function gorila:spawn
tag @e[type=item_display,tag=gorila] add gorila_auto
scoreboard players set @e[type=item_display,tag=gorila_auto] gorila_c 1200
