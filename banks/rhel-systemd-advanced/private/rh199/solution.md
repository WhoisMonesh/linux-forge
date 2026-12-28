```bash
grep -n 'LEGACY_DRIFT_RH199' /etc/tmpfiles.d/boot.conf
sed -i 's|LEGACY_DRIFT_RH199|/run/boot|g' /etc/tmpfiles.d/boot.conf
cat /etc/tmpfiles.d/boot.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/boot.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH199`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
