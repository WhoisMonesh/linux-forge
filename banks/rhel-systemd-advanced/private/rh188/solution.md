```bash
grep -n 'LEGACY_DRIFT_RH188' /etc/tmpfiles.d/adm.conf
sed -i 's|LEGACY_DRIFT_RH188|/run/adm|g' /etc/tmpfiles.d/adm.conf
cat /etc/tmpfiles.d/adm.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/adm.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH188`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
