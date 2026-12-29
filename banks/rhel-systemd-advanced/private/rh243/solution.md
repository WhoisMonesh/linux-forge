```bash
grep -n 'deprecated_unit_val' /etc/tmpfiles.d/kiosk.conf
sed -i 's|deprecated_unit_val|/run/kiosk|g' /etc/tmpfiles.d/kiosk.conf
cat /etc/tmpfiles.d/kiosk.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/kiosk.conf` contained a drifted/misconfigured value (`deprecated_unit_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
