
set listitem [list VCORE VDRAM "\\+12V" "\\+5" 3VSB VBAT]

foreach item $listitem {
   set RegExpLine "$item Test result: PASS"
   if {[regexp $RegExpLine $get_info]} {
        puts "Check \"$RegExpLine\" ,PASS"
   } else {
        puts "Check \"$RegExpLine\" ,FAIL"
   }
}

輸出:
Check "VCORE Test result: PASS" ,PASS
Check "VDRAM Test result: PASS" ,PASS
Check "\+12V Test result: PASS" ,PASS
Check "\+5 Test result: PASS" ,PASS
Check "3VSB Test result: PASS" ,PASS
Check "VBAT Test result: PASS" ,PASS

;# =================================================================
set get_info {
root@localhost:~# test_voltage.py
 VCORE: 1.068      min  0.65V ~ max  1.24V   STANDARD: 1V or 0.7V
 VDRAM: 1.212      min  1.14V ~ max  1.26V   STANDARD: 1.2V
  +12V: 12.168     min  11.4V ~ max  12.6V   STANDARD: 12V
    +5: 5.09       min  4.75V ~ max  5.25V   STANDARD: 5V
  3VSB: 3.312      min  3.13V ~ max  3.46V   STANDARD: 3.3V
  VBAT: 3.12       min   2.0V ~ max   3.4V   STANDARD: 3.3V

VCORE Test result: PASS
VDRAM Test result: PASS
 +12V Test result: PASS
   +5 Test result: PASS
 3VSB Test result: PASS
 VBAT Test result: PASS
root@localhost:~# 
}
