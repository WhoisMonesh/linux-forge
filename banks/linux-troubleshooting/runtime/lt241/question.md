# Fix Sysctl Forwarding Regression (job)

Container/VPN routing broke on `job` because `net.ipv4.ip_forward=0` in `/etc/sysctl.d/fix-job.conf`. Update it to **`ip_forward=1`**.
