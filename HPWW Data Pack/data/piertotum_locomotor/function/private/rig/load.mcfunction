scoreboard objectives add pi.hand.kind dummy
scoreboard objectives add pi.camera.id dummy
scoreboard objectives add pi.camera.work dummy
scoreboard objectives add pi.camera.ground dummy
scoreboard objectives add pi.move.forward dummy
scoreboard objectives add pi.move.sprint dummy
scoreboard objectives add pi.move.tap dummy
scoreboard objectives add pi.move.step dummy
scoreboard objectives add pi.look.yaw dummy
scoreboard objectives add pi.look.pitch dummy
scoreboard objectives add pi.camera.strafe dummy
scoreboard objectives add pi.camera.last_strafe dummy
scoreboard objectives add pi.turn.left dummy
scoreboard objectives add pi.turn.delta dummy
# Reapply the independent head pose for active rigs after a reload.
scoreboard players reset @a[scores={piertotum_locomotor.rig_active=1}] pi.look.pitch
scoreboard players reset @a[scores={piertotum_locomotor.rig_active=1}] pi.turn.left
scoreboard objectives add pi.camera.death deathCount
scoreboard players set #circle pi.camera.work 360
scoreboard players set #hundred pi.camera.work 100
scoreboard players set #unit pi.camera.work 1000
scoreboard players set #five pi.camera.work 5
scoreboard players set #ten_thousand pi.camera.work 10000
scoreboard players set #two pi.camera.work 2
scoreboard players set #half_square pi.camera.work 500000
data modify storage piertotum_locomotor:camera sine set value [I;0,17,35,52,70,87,105,122,139,156,174,191,208,225,242,259,276,292,309,326,342,358,375,391,407,423,438,454,469,485,500,515,530,545,559,574,588,602,616,629,643,656,669,682,695,707,719,731,743,755,766,777,788,799,809,819,829,839,848,857,866,875,883,891,899,906,914,921,927,934,940,946,951,956,961,966,970,974,978,982,985,988,990,993,995,996,998,999,999,1000,1000,1000,999,999,998,996,995,993,990,988,985,982,978,974,970,966,961,956,951,946,940,934,927,921,914,906,899,891,883,875,866,857,848,839,829,819,809,799,788,777,766,755,743,731,719,707,695,682,669,656,643,629,616,602,588,574,559,545,530,515,500,485,469,454,438,423,407,391,375,358,342,326,309,292,276,259,242,225,208,191,174,156,139,122,105,87,70,52,35,17,0,-17,-35,-52,-70,-87,-105,-122,-139,-156,-174,-191,-208,-225,-242,-259,-276,-292,-309,-326,-342,-358,-375,-391,-407,-423,-438,-454,-469,-485,-500,-515,-530,-545,-559,-574,-588,-602,-616,-629,-643,-656,-669,-682,-695,-707,-719,-731,-743,-755,-766,-777,-788,-799,-809,-819,-829,-839,-848,-857,-866,-875,-883,-891,-899,-906,-914,-921,-927,-934,-940,-946,-951,-956,-961,-966,-970,-974,-978,-982,-985,-988,-990,-993,-995,-996,-998,-999,-999,-1000,-1000,-1000,-999,-999,-998,-996,-995,-993,-990,-988,-985,-982,-978,-974,-970,-966,-961,-956,-951,-946,-940,-934,-927,-921,-914,-906,-899,-891,-883,-875,-866,-857,-848,-839,-829,-819,-809,-799,-788,-777,-766,-755,-743,-731,-719,-707,-695,-682,-669,-656,-643,-629,-616,-602,-588,-574,-559,-545,-530,-515,-500,-485,-469,-454,-438,-423,-407,-391,-375,-358,-342,-326,-309,-292,-276,-259,-242,-225,-208,-191,-174,-156,-139,-122,-105,-87,-70,-52,-35,-17]
