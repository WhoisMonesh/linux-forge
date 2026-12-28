```bash
grep -n 'LEGACY_DRIFT_RH192' /etc/tmpfiles.d/arch.conf
sed -i 's|LEGACY_DRIFT_RH192|/run/arch|g' /etc/tmpfiles.d/arch.conf
cat /etc/tmpfiles.d/arch.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/arch.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH192`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
