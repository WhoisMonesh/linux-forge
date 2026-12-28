```bash
grep -n 'LEGACY_DRIFT_RH208' /etc/tmpfiles.d/cli.conf
sed -i 's|LEGACY_DRIFT_RH208|/run/cli|g' /etc/tmpfiles.d/cli.conf
cat /etc/tmpfiles.d/cli.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/cli.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH208`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
