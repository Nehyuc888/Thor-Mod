execute as @e[tag=thor_mjolnir] at @s run particle electric_spark ~ ~1 ~ 0.4 0.8 0.4 0.3 40
execute as @e[tag=thor_mjolnir] at @s run playsound entity.lightning_bolt.impact player @a ~ ~ ~ 1 1
execute as @e[tag=thor_mjolnir] run damage @s 10 lightning_bolt
tag @e[tag=thor_mjolnir] remove thor_mjolnir
