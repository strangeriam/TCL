
set pattern1 { [0-9]{1,2} +[0-9]{1,2}  \d+  \d+ +[0-9]{1,4}-[0-9C]{1,4} +Intel\(R\)[^\n]+}
set pattern2 { +[0-9]{1,2}  \d+  \d+ +[0-9]{1,4}-[0-9C]{1,4} +Intel\(R\)}

set port 1
foreach line [regexp -all -inline $pattern1 $get_info] {
	if {$port <= 4} {
		set interface "I210 Gigabit Network Connection"
	} elseif {$port >= 5 && $port <= 8} {
		set interface "I350 Gigabit Network Connection"
	} else {
		set interface "Ethernet Connection X553 10 GbE SFP\+"
	}

	if {![regexp -line "${port}${pattern2} $interface" $get_info]} {
		puts "FAIL --> $port : $line"
	} else {
		puts "PASS --> $port : $line"
	}

	incr port
}

輸出:
PASS --> 1 :  1   2  00  00   8086-1533    Intel(R) I210 Gigabit Network Connection
PASS --> 2 :  2   3  00  00   8086-1533    Intel(R) I210 Gigabit Network Connection
PASS --> 3 :  3   4  00  00   8086-1533    Intel(R) I210 Gigabit Network Connection
PASS --> 4 :  4   5  00  00   8086-1533    Intel(R) I210 Gigabit Network Connection
PASS --> 5 :  5   6  00  00   8086-1521    Intel(R) I350 Gigabit Network Connection
PASS --> 6 :  6   6  00  01   8086-1521    Intel(R) I350 Gigabit Network Connection
PASS --> 7 :  7   6  00  02   8086-1521    Intel(R) I350 Gigabit Network Connection
PASS --> 8 :  8   6  00  03   8086-1521    Intel(R) I350 Gigabit Network Connection
PASS --> 9 :  9  10  00  00   8086-15C4    Intel(R) Ethernet Connection X553 10 GbE SFP+
PASS --> 10 :  10  10  00  01   8086-15C4    Intel(R) Ethernet Connection X553 10 GbE SFP+
PASS --> 11 :  11  11  00  00   8086-15C4    Intel(R) Ethernet Connection X553 10 GbE SFP+
PASS --> 12 :  12  11  00  01   8086-15C4    Intel(R) Ethernet Connection X553 10 GbE SFP+

;# ===========================================================
set get_info {
root@localhost:~# eeupdate64e
Connection to QV driver failed - please reinstall it!

Using: Intel (R) PRO Network Connections SDK v2.28.30
EEUPDATE v5.28.30.04 
Copyright (C) 1995 - 2017 Intel Corporation
Intel (R) Confidential and not for general distribution.

Driverless Mode

Warning: No Adapter Selected

NIC Bus Dev Fun Vendor-Device  Branding string
=== === === === ============= =================================================
  1   2  00  00   8086-1533    Intel(R) I210 Gigabit Network Connection
  2   3  00  00   8086-1533    Intel(R) I210 Gigabit Network Connection
  3   4  00  00   8086-1533    Intel(R) I210 Gigabit Network Connection
  4   5  00  00   8086-1533    Intel(R) I210 Gigabit Network Connection
  5   6  00  00   8086-1521    Intel(R) I350 Gigabit Network Connection
  6   6  00  01   8086-1521    Intel(R) I350 Gigabit Network Connection
  7   6  00  02   8086-1521    Intel(R) I350 Gigabit Network Connection
  8   6  00  03   8086-1521    Intel(R) I350 Gigabit Network Connection
  9  10  00  00   8086-15C4    Intel(R) Ethernet Connection X553 10 GbE SFP+
 10  10  00  01   8086-15C4    Intel(R) Ethernet Connection X553 10 GbE SFP+
 11  11  00  00   8086-15C4    Intel(R) Ethernet Connection X553 10 GbE SFP+
 12  11  00  01   8086-15C4    Intel(R) Ethernet Connection X553 10 GbE SFP+

root@localhost:~# 
}
