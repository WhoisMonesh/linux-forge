```bash
grep -n 'deprecated_alert_val' /opt/logging/kernel-dmesg.yml
sed -i 's|deprecated_alert_val|name: kernel-dmesg|g' /opt/logging/kernel-dmesg.yml
cat /opt/logging/kernel-dmesg.yml
```

**Root cause & fix:** The pre-staged file `/opt/logging/kernel-dmesg.yml` contained a drifted/misconfigured value (`deprecated_alert_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
