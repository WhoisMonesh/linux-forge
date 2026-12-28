```bash
grep -n 'LEGACY_DRIFT_SE200' /etc/apparmor.d/local/bus
sed -i 's|LEGACY_DRIFT_SE200|/usr/local/bin/bus|g' /etc/apparmor.d/local/bus
cat /etc/apparmor.d/local/bus
```

**Root cause & fix:** The pre-staged file `/etc/apparmor.d/local/bus` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE200`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
