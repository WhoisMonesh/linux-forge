# Fix Sysctl Forwarding Regression (kiosk)

Host audit / runtime health check flagged an incident related to **`/etc/sysctl.d/fix-kiosk.conf`**.

**Tasks:**
1. Inspect `/etc/sysctl.d/fix-kiosk.conf` and identify the non-compliant or broken parameter.
2. Update the file cleanly so it enforces **`net.ipv4.ip_forward=1`**.
3. Preserve the surrounding configuration and confirm the fix with `cat /etc/sysctl.d/fix-kiosk.conf`.
