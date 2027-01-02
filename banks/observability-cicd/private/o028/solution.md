```bash
grep -n 'alert_route_unassigned' /opt/logging/kernel-dmesg.yml
sed -i 's|alert_route_unassigned|name: kernel-dmesg|g' /opt/logging/kernel-dmesg.yml
cat /opt/logging/kernel-dmesg.yml
```

**Root cause & fix:** The pre-staged file `/opt/logging/kernel-dmesg.yml` contained a drifted/misconfigured value (`alert_route_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
