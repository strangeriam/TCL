foreach line [regexp -all -inline { [0-9]{1,2} +[0-9]{1,2}  \d+  \d+ +[0-9]{1,4}-[0-9C]{1,4} +Intel\(R\)[^\n]+} $get_info] {
	puts "line --> $line"
}

輸出:
line -->  1   2  00  00   8086-1533    Intel(R) I210 Gigabit Network Connection
line -->  2   3  00  00   8086-1533    Intel(R) I210 Gigabit Network Connection
line -->  3   4  00  00   8086-1533    Intel(R) I210 Gigabit Network Connection
line -->  4   5  00  00   8086-1533    Intel(R) I210 Gigabit Network Connection
line -->  5   6  00  00   8086-1521    Intel(R) I350 Gigabit Network Connection
line -->  6   6  00  01   8086-1521    Intel(R) I350 Gigabit Network Connection
line -->  7   6  00  02   8086-1521    Intel(R) I350 Gigabit Network Connection
line -->  8   6  00  03   8086-1521    Intel(R) I350 Gigabit Network Connection
line -->  9  10  00  00   8086-15C4    Intel(R) Ethernet Connection X553 10 GbE SFP+
line -->  10  10  00  01   8086-15C4    Intel(R) Ethernet Connection X553 10 GbE SFP+
line -->  11  11  00  00   8086-15C4    Intel(R) Ethernet Connection X553 10 GbE SFP+
line -->  12  11  00  01   8086-15C4    Intel(R) Ethernet Connection X553 10 GbE SFP+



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
