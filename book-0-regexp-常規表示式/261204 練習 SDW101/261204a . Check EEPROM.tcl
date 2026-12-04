set listitem [list Model SN "PCBA VER"]
set listvalue [list "SAF51015I-0318-WL" "EC1840000753" "R01"]

foreach item $listvalue value $listvalue {
		if {![regexp "\(PASS\) ${item}: $value" $get_info]} {
			  puts "Check \"$item . $value\" ,FAIL"
		} else {
			  puts "Check \"$item . $value\" ,PASS"
		}
}


;# ==================================================
set get_info {
root@localhost:~# acc_flash_hw_info.py
[DIAG][12/03 17:24:45] ==Flash HW info==
[DIAG][12/03 17:24:45] [FLASH MODEL]
[DIAG][12/03 17:24:45] Input model name:
SAF51015I-0318-WL
[DIAG][12/03 17:24:56] 
[DIAG][12/03 17:24:56] [FLASH SN]
[DIAG][12/03 17:24:56] Input SN:
EC1840000753
[DIAG][12/03 17:25:02] 
[DIAG][12/03 17:25:02] [FLASH PCBA VERSION]
[DIAG][12/03 17:25:02] Input PCBA ver.:
R01
[DIAG][12/03 17:25:13] 
[DIAG][12/03 17:25:13] [CHECK MODEL]
[DIAG][12/03 17:25:17] (PASS) Model: SAF51015I-0318-WL

[DIAG][12/03 17:25:17] [CHECK SN]
[DIAG][12/03 17:25:22] (PASS) SN: EC1840000753

[DIAG][12/03 17:25:22] [CHECK PCBA VER]
[DIAG][12/03 17:25:26] (PASS) PCBA VER: R01

root@localhost:~# 
}
