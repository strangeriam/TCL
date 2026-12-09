
regexp -all -inline {num_of_burnin_.+cycles=.+15} $get_info
輸出: 
{num_of_burnin_31m[Kcycles=[m[K15}

set cycle 15
regexp -all -inline "num_of_burnin_.+cycles=.+$cycle" $get_info
輸出:
{num_of_burnin_31m[Kcycles=[m[K15}

regexp "num_of_burnin_.+cycles=.+$cycle" $get_info
輸出:
1

if { [regexp "num_of_burnin_.+cycles=.+$cycle" $get_info]} {
  set check_cycle [regexp -all -inline "num_of_burnin_.+cycles=.+$cycle" $get_info]
  puts "Check \"$check_cycle\" ,PASS"
} else {
  puts "Check \"num_of_burnin_cycles=$cycle\" ,FAIL"
}

輸出:
Check "{num_of_burnin_31m[Kcycles=[m[K15}" ,PASS


;# ===================================================
set get_info {
16:06:58:249| root@localhost:~# cat /opt/TestScripts/do_burnin.py | grep cycles=
16:06:58:304| num_of_burnin_31m[Kcycles=[m[K15
16:06:58:304| root@localhost:~# 
}
