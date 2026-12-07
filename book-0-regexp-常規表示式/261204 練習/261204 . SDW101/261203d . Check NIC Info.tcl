
set pattern1 { [0-9]{1,2} +[0-9]{1,2}  \d+  \d+ +[0-9]{1,4}-[0-9C]{1,4} +Intel\(R\)[^\n]+}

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






;# ======================================================
set get_info {
root@localhost:~# network_dev_info.py
   |Interface   |Dev. ID   |MAC              |Dev. Information 
=======================================================================================
 1 |enp10s0f0   |8086-15c4 |f8:8e:a1:ce:b8:08| Ethernet Connection X553 10 GbE SFP+ 
 2 |enp10s0f1   |8086-15c4 |f8:8e:a1:ce:b8:09| Ethernet Connection X553 10 GbE SFP+ 
 3 |enp11s0f0   |8086-15c4 |f8:8e:a1:ce:b8:0a| Ethernet Connection X553 10 GbE SFP+ 
 4 |enp11s0f1   |8086-15c4 |f8:8e:a1:ce:b8:0b| Ethernet Connection X553 10 GbE SFP+ 
 5 |enp2s0      |8086-1533 |f8:8e:a1:ce:b8:00| I210 Gigabit Network Connection 
 6 |enp3s0      |8086-1533 |f8:8e:a1:ce:b8:01| I210 Gigabit Network Connection 
 7 |enp4s0      |8086-1533 |f8:8e:a1:ce:b8:02| I210 Gigabit Network Connection 
 8 |enp5s0      |8086-1533 |f8:8e:a1:ce:b8:03| I210 Gigabit Network Connection 
 9 |enp6s0f0    |8086-1521 |f8:8e:a1:ce:b8:04| I350 Gigabit Network Connection 
10 |enp6s0f1    |8086-1521 |f8:8e:a1:ce:b8:05| I350 Gigabit Network Connection 
11 |enp6s0f2    |8086-1521 |f8:8e:a1:ce:b8:06| I350 Gigabit Network Connection 
12 |enp6s0f3    |8086-1521 |f8:8e:a1:ce:b8:07| I350 Gigabit Network Connection 

We got 12/12 network interfaces.
Network Interface Test result: PASS
root@localhost:~# 
}
