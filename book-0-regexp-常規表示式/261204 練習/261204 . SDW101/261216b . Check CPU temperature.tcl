
set listitem [list 0 2 4 6 8 10 12 14]

foreach item $listitem {
   set RegExpLine "Core\\s+$item Test result: PASS"
   if {[regexp $RegExpLine $get_info]} {
       set getLine [regexp -all -inline $RegExpLine $get_info]
        puts "Check \"$getLine\" ,PASS"
   } else {
        puts "Check \"$getLine\" ,FAIL"
   }
}

輸出:
Check "{Core  0 Test result: PASS}" ,PASS
Check "{Core  2 Test result: PASS}" ,PASS
Check "{Core  4 Test result: PASS}" ,PASS
Check "{Core  6 Test result: PASS}" ,PASS
Check "{Core  8 Test result: PASS}" ,PASS
Check "{Core 10 Test result: PASS}" ,PASS
Check "{Core 12 Test result: PASS}" ,PASS
Check "{Core 14 Test result: PASS}" ,PASS

;# ==============================================
set get_info {
test_cpu_temp.py
07:44:00:512| 04l
07:44:00:512| CPU #0: 53.00 C max: 73.00 C
07:44:00:586|   Core  0: 53.00 C max: 73.00 C
07:44:00:586|   Core  2: 52.00 C max: 73.00 C
07:44:00:596|   Core  4: 52.00 C max: 73.00 C
07:44:00:596|   Core  6: 52.00 C max: 73.00 C
07:44:00:596|   Core  8: 52.00 C max: 73.00 C
07:44:00:596|   Core 10: 51.00 C max: 73.00 C
07:44:00:606|   Core 12: 52.00 C max: 73.00 C
07:44:00:606|   Core 14: 50.00 C max: 73.00 C
07:44:00:606| 
07:44:00:606| 
07:44:00:606| CPU #0 Test result: PASS
07:44:00:606|   Core  0 Test result: PASS
07:44:00:616|   Core  2 Test result: PASS
07:44:00:616|   Core  4 Test result: PASS
07:44:00:616|   Core  6 Test result: PASS
07:44:00:616|   Core  8 Test result: PASS
07:44:00:626|   Core 10 Test result: PASS
07:44:00:626|   Core 12 Test result: PASS
07:44:00:626|   Core 14 Test result: PASS
07:44:00:626| 04hroot@ctrl:~# 
}
