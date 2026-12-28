```bash
grep -n 'LEGACY_DRIFT_RH200' /etc/tmpfiles.d/bus.conf
sed -i 's|LEGACY_DRIFT_RH200|/run/bus|g' /etc/tmpfiles.d/bus.conf
cat /etc/tmpfiles.d/bus.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/bus.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH200`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
