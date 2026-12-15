
regexp -all -inline {1 \|enp10s0f0 +\|8086-\S+\s\|f8:8e:a1:ce:b8:08\|} $get_info
輸出: {1 |enp10s0f0   |8086-15c4 |f8:8e:a1:ce:b8:08|}

set pattern "1\\s\\|enp10s0f0\\s+\\|8086-\\S+\\s\\|f8:8e:a1:ce:b8:08\\|"
regexp -all -inline "$pattern" $get_info
輸出: {1 |enp10s0f0   |8086-15c4 |f8:8e:a1:ce:b8:08|}

;# ====================================================
set listitem [list enp2s0 enp3s0 enp4s0 enp5s0 enp6s0f0 enp6s0f1 enp6s0f2 enp6s0f3 enp10s0f0 enp10s0f1 enp11s0f0 enp11s0f1]
set listmac [list 	f8:8e:a1:ce:b8:00 f8:8e:a1:ce:b8:01 f8:8e:a1:ce:b8:02 f8:8e:a1:ce:b8:03 \
					f8:8e:a1:ce:b8:04 f8:8e:a1:ce:b8:05 f8:8e:a1:ce:b8:06 f8:8e:a1:ce:b8:07 \
					f8:8e:a1:ce:b8:08 f8:8e:a1:ce:b8:09 f8:8e:a1:ce:b8:0a f8:8e:a1:ce:b8:0b ]
set listnum [list 5 6 7 8 9 10 11 12 1 2 3 4]

set num [lindex $listnum 0]
set mac [lindex $listmac 0]
set item [lindex $listitem 0]
set pattern "$num\\s\\|$item\\s+\\|8086-\\S+\\s\\|$mac\\|"
regexp -all -inline $pattern $get_info
輸出: {5 |enp2s0      |8086-1533 |f8:8e:a1:ce:b8:00|}

;# ===================================================
set i 0
foreach item $listitem {
	set macaddr [lindex $listmac $i]
	if { [regexp "$item\\s+\\|8086-\\S+\\s\\|$macaddr\\|" $get_info] } {
		puts "PASS: $item . $macaddr"
	} else {
		puts "FAIL: $item . $macaddr"
	}
	incr i
}

輸出:
PASS: enp2s0 . f8:8e:a1:ce:b8:00
PASS: enp3s0 . f8:8e:a1:ce:b8:01
PASS: enp4s0 . f8:8e:a1:ce:b8:02
PASS: enp5s0 . f8:8e:a1:ce:b8:03
PASS: enp6s0f0 . f8:8e:a1:ce:b8:04
PASS: enp6s0f1 . f8:8e:a1:ce:b8:05
PASS: enp6s0f2 . f8:8e:a1:ce:b8:06
PASS: enp6s0f3 . f8:8e:a1:ce:b8:07
PASS: enp10s0f0 . f8:8e:a1:ce:b8:08
PASS: enp10s0f1 . f8:8e:a1:ce:b8:09
PASS: enp11s0f0 . f8:8e:a1:ce:b8:0a
PASS: enp11s0f1 . f8:8e:a1:ce:b8:0b

;# ===================================================
foreach num $listnum item $listitem mac $listmac {
		set pattern "$num\\s\\|$item\\s+\\|8086-\\S+\\s\\|$mac\\|"
		set aaa [regexp -all -inline $pattern $get_info]
		puts $aaa
}

輸出:
{5 |enp2s0      |8086-1533 |f8:8e:a1:ce:b8:00|}
{6 |enp3s0      |8086-1533 |f8:8e:a1:ce:b8:01|}
{7 |enp4s0      |8086-1533 |f8:8e:a1:ce:b8:02|}
{8 |enp5s0      |8086-1533 |f8:8e:a1:ce:b8:03|}
{9 |enp6s0f0    |8086-1521 |f8:8e:a1:ce:b8:04|}
{10 |enp6s0f1    |8086-1521 |f8:8e:a1:ce:b8:05|}
{11 |enp6s0f2    |8086-1521 |f8:8e:a1:ce:b8:06|}
{12 |enp6s0f3    |8086-1521 |f8:8e:a1:ce:b8:07|}
{1 |enp10s0f0   |8086-15c4 |f8:8e:a1:ce:b8:08|}
{2 |enp10s0f1   |8086-15c4 |f8:8e:a1:ce:b8:09|}
{3 |enp11s0f0   |8086-15c4 |f8:8e:a1:ce:b8:0a|}
{4 |enp11s0f1   |8086-15c4 |f8:8e:a1:ce:b8:0b|}

;# =====================================================


;# ==========================================================
set get_info {
network_dev_info.py
07:42:51:897| 04l
07:42:51:897|    |Interface   |Dev. ID   |MAC              |Dev. Information 
07:42:55:364| =======================================================================================
07:42:55:364|  1 |enp10s0f0   |8086-15c4 |f8:8e:a1:ce:b8:08| Ethernet Connection X553 10 GbE SFP+ 
07:42:55:378|  2 |enp10s0f1   |8086-15c4 |f8:8e:a1:ce:b8:09| Ethernet Connection X553 10 GbE SFP+ 
07:42:55:378|  3 |enp11s0f0   |8086-15c4 |f8:8e:a1:ce:b8:0a| Ethernet Connection X553 10 GbE SFP+ 
07:42:55:401|  4 |enp11s0f1   |8086-15c4 |f8:8e:a1:ce:b8:0b| Ethernet Connection X553 10 GbE SFP+ 
07:42:55:401|  5 |enp2s0      |8086-1533 |f8:8e:a1:ce:b8:00| I210 Gigabit Network Connection 
07:42:55:401|  6 |enp3s0      |8086-1533 |f8:8e:a1:ce:b8:01| I210 Gigabit Network Connection 
07:42:55:417|  7 |enp4s0      |8086-1533 |f8:8e:a1:ce:b8:02| I210 Gigabit Network Connection 
07:42:55:417|  8 |enp5s0      |8086-1533 |f8:8e:a1:ce:b8:03| I210 Gigabit Network Connection 
07:42:55:432|  9 |enp6s0f0    |8086-1521 |f8:8e:a1:ce:b8:04| I350 Gigabit Network Connection 
07:42:55:432| 10 |enp6s0f1    |8086-1521 |f8:8e:a1:ce:b8:05| I350 Gigabit Network Connection 
07:42:55:452| 11 |enp6s0f2    |8086-1521 |f8:8e:a1:ce:b8:06| I350 Gigabit Network Connection 
07:42:55:452| 12 |enp6s0f3    |8086-1521 |f8:8e:a1:ce:b8:07| I350 Gigabit Network Connection 
07:42:55:452| 
07:42:55:452| We got 12/12 network interfaces.
07:42:55:468| Network Interface Test result: PASS
07:42:55:468| 04hroot@ctrl:~# 
}
