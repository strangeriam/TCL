


;# ===================================================
set get_info {
sed -in '/cycles=/c num_of_burnin_cycles=15' /opt/TestScripts/do_burnin.py
16:06:58:249| root@localhost:~# cat /opt/TestScripts/do_burnin.py | grep cycles=
16:06:58:304| num_of_burnin_31m[Kcycles=[m[K15
16:06:58:304| root@localhost:~# 
}
