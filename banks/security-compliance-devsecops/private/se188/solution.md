```bash
grep -n 'LEGACY_DRIFT_SE188' /etc/apparmor.d/local/adm
sed -i 's|LEGACY_DRIFT_SE188|/usr/local/bin/adm|g' /etc/apparmor.d/local/adm
cat /etc/apparmor.d/local/adm
```

**Root cause & fix:** The pre-staged file `/etc/apparmor.d/local/adm` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE188`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
