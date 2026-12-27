execute as @e[type=item_display,tag=gorila] at @s if entity @a[gamemode=!spectator,distance=..100] facing entity @p[gamemode=!spectator] feet rotated ~ 0 run function gorila:mover
execute at @e[type=item_display,tag=gorila] as @a[gamemode=!spectator,distance=..1.4] run damage @s 6 minecraft:mob_attack
scoreboard players add @a gorila_t 0
scoreboard players remove @a[scores={gorila_t=1..}] gorila_t 1
execute as @a at @s if entity @e[type=item_display,tag=gorila,distance=..40] if score @s gorila_t matches 0 run function gorila:tocar
execute as @a[scores={gorila_t=1..}] at @s unless entity @e[type=item_display,tag=gorila,distance=..48] run function gorila:parar
execute if score #intervalo gorila_c matches 1.. run function gorila:relogio
scoreboard players remove @e[type=item_display,tag=gorila_auto] gorila_c 1
kill @e[type=item_display,tag=gorila_auto,scores={gorila_c=..0}]
