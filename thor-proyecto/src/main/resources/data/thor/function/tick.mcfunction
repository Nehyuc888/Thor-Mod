execute if score #estado thor matches 0 if score #muertes thor matches ..2 run scoreboard players add #reloj thor 1
execute if score #reloj thor matches 72000.. if score #estado thor matches 0 as @r at @s if dimension minecraft:overworld run function thor:buscar
execute if score #estado thor matches 1.. run scoreboard players set #reloj thor 0
execute as @e[type=lightning_bolt,tag=!thor_seen] at @s run function thor:rayo
bossbar set thor:boss visible false
execute as @e[type=thor:thor,tag=thor_boss,limit=1] at @s run function thor:jefe
execute as @e[type=marker,tag=thor_aviso] at @s run function thor:aviso
scoreboard players remove @a[scores={thor_cd=1..}] thor_cd 1
execute as @a[scores={thor_uso=1..}] at @s if items entity @s weapon.* thor:poder unless score @s thor_cd matches 1.. run function thor:poder
scoreboard players set @a thor_uso 0
scoreboard players remove @a[scores={thor_mj=1..}] thor_mj 1
scoreboard players remove @a[scores={thor_sb=1..}] thor_sb 1
execute as @a at @s if items entity @s armor.head thor:casco if items entity @s armor.chest thor:pechera if items entity @s armor.legs thor:grebas if items entity @s armor.feet thor:botas run function thor:set
