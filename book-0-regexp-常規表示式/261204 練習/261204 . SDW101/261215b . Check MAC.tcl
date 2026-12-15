
set listitem [list enp10s0f0 enp10s0f1 enp11s0f0 enp11s0f1 enp2s0 enp3s0 enp4s0 enp5s0 enp6s0f0 enp6s0f1 enp6s0f2 enp6s0f3]

set item enp10s0f0
set port 1

set pattern "$port \|$item.+\|8086-\d"

regexp -all -inline "$pattern" $get_info

set port 1
foreach item $listitem {
		set pattern ""

		incr port
}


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
