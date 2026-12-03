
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
