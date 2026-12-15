;# (PASS) ['F8', '8E', 'A1', 'CE', 'B8', '00'] is flashed to NIC1 successfully

regexp -all -inline "\\(PASS\\) \\\['F8', '8E', 'A1', 'CE', 'B8', '00'\\] is flashed to NIC1 successfully" $get_info
輸出: {(PASS) ['F8', '8E', 'A1', 'CE', 'B8', '00'] is flashed to NIC1 successfully}

regexp "\\(PASS\\) \\\['F8', '8E', 'A1', 'CE', 'B8', '00'\\] is flashed to NIC1 successfully" $get_info
輸出: 1

set pattern "\\(PASS\\) \\\['F8', '8E', 'A1', 'CE', 'B8', '00'\\] is flashed to NIC1 successfully"
regexp -all -inline $pattern $get_info
輸出: {(PASS) ['F8', '8E', 'A1', 'CE', 'B8', '00'] is flashed to NIC1 successfully}

regexp $pattern $get_info
輸出: 1
;# ================================================
set pattern "\\(PASS\\) \\\['F8', '8E', 'A1', 'CE', 'B8', '00'\\] is flashed to NIC1 successfully"
if { [regexp $pattern $get_info] } {
			puts "Check \"$pattern\" ,PASS"
} else {
			puts "Check \"$pattern\" ,FAIL"
}

;# =====================================================
set get_info {
root@ctrl:~# acc_flash_mac.py
[DIAG][12/15 08:23:49] ===Start to flash MAC===
[DIAG][12/15 08:23:49] Input the base MAC address with hex format (Ex. 00 11 22 33 44 ff):
F8 8E A1 CE B8 00
[DIAG][12/15 08:25:04] Check MAC format
[DIAG][12/15 08:25:04] OK
[DIAG][12/15 08:25:04] Generate all MAC
[DIAG][12/15 08:25:04] MAC_0: ['F8', '8E', 'A1', 'CE', 'B8', '00']
[DIAG][12/15 08:25:04] MAC_1: ['F8', '8E', 'A1', 'CE', 'B8', '01']
[DIAG][12/15 08:25:04] MAC_2: ['F8', '8E', 'A1', 'CE', 'B8', '02']
[DIAG][12/15 08:25:04] MAC_3: ['F8', '8E', 'A1', 'CE', 'B8', '03']
[DIAG][12/15 08:25:04] MAC_4: ['F8', '8E', 'A1', 'CE', 'B8', '04']
[DIAG][12/15 08:25:04] MAC_5: ['F8', '8E', 'A1', 'CE', 'B8', '05']
[DIAG][12/15 08:25:04] MAC_6: ['F8', '8E', 'A1', 'CE', 'B8', '06']
[DIAG][12/15 08:25:04] MAC_7: ['F8', '8E', 'A1', 'CE', 'B8', '07']
[DIAG][12/15 08:25:04] MAC_8: ['F8', '8E', 'A1', 'CE', 'B8', '08']
[DIAG][12/15 08:25:04] MAC_9: ['F8', '8E', 'A1', 'CE', 'B8', '09']
[DIAG][12/15 08:25:04] MAC_10: ['F8', '8E', 'A1', 'CE', 'B8', '0A']
[DIAG][12/15 08:25:04] MAC_11: ['F8', '8E', 'A1', 'CE', 'B8', '0B']
[DIAG][12/15 08:25:04] 
[DIAG][12/15 08:25:04] [Flash 1000MB LAN MAC]
[DIAG][12/15 08:25:04] (PASS) ['F8', '8E', 'A1', 'CE', 'B8', '00'] is flashed to NIC1 successfully
[DIAG][12/15 08:25:04] 
[DIAG][12/15 08:25:04] (PASS) ['F8', '8E', 'A1', 'CE', 'B8', '01'] is flashed to NIC2 successfully
[DIAG][12/15 08:25:04] 
[DIAG][12/15 08:25:05] (PASS) ['F8', '8E', 'A1', 'CE', 'B8', '02'] is flashed to NIC3 successfully
[DIAG][12/15 08:25:05] 
[DIAG][12/15 08:25:05] (PASS) ['F8', '8E', 'A1', 'CE', 'B8', '03'] is flashed to NIC4 successfully
[DIAG][12/15 08:25:05] 
[DIAG][12/15 08:25:06] (PASS) ['F8', '8E', 'A1', 'CE', 'B8', '04'] is flashed to NIC5 successfully
[DIAG][12/15 08:25:06] 
[DIAG][12/15 08:25:07] (PASS) ['F8', '8E', 'A1', 'CE', 'B8', '05'] is flashed to NIC6 successfully
[DIAG][12/15 08:25:07] 
[DIAG][12/15 08:25:07] (PASS) ['F8', '8E', 'A1', 'CE', 'B8', '06'] is flashed to NIC7 successfully
[DIAG][12/15 08:25:07] 
[DIAG][12/15 08:25:08] (PASS) ['F8', '8E', 'A1', 'CE', 'B8', '07'] is flashed to NIC8 successfully
[DIAG][12/15 08:25:08] 
[DIAG][12/15 08:25:08] [Flash 10GB LAN MAC]
[DIAG][12/15 08:25:09] (PASS) ['F8', '8E', 'A1', 'CE', 'B8', '08'] is flashed to NIC9 successfully
[DIAG][12/15 08:25:09] 
[DIAG][12/15 08:25:09] (PASS) ['F8', '8E', 'A1', 'CE', 'B8', '09'] is flashed to NIC10 successfully
[DIAG][12/15 08:25:09] 
[DIAG][12/15 08:25:10] (PASS) ['F8', '8E', 'A1', 'CE', 'B8', '0A'] is flashed to NIC11 successfully
[DIAG][12/15 08:25:10] 
[DIAG][12/15 08:25:11] (PASS) ['F8', '8E', 'A1', 'CE', 'B8', '0B'] is flashed to NIC12 successfully
[DIAG][12/15 08:25:11] 
[DIAG][12/15 08:25:11] Please power off and remove power cord for 20 seconds to make                new MAC effective
root@ctrl:~# 
}
