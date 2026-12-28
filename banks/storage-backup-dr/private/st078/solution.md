```bash
grep -n 'LEGACY_DRIFT_ST078' /etc/mdadm/conf.d/calc.conf
sed -i 's|LEGACY_DRIFT_ST078|/dev/md/calc|g' /etc/mdadm/conf.d/calc.conf
cat /etc/mdadm/conf.d/calc.conf
```

**Root cause & fix:** The pre-staged file `/etc/mdadm/conf.d/calc.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST078`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
