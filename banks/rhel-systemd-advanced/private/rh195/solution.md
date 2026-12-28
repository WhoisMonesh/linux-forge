```bash
grep -n 'LEGACY_DRIFT_RH195' /etc/tmpfiles.d/bak.conf
sed -i 's|LEGACY_DRIFT_RH195|/run/bak|g' /etc/tmpfiles.d/bak.conf
cat /etc/tmpfiles.d/bak.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/bak.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH195`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
