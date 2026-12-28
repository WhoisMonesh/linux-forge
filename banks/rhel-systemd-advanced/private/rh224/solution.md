```bash
grep -n 'LEGACY_DRIFT_RH224' /etc/tmpfiles.d/flag.conf
sed -i 's|LEGACY_DRIFT_RH224|/run/flag|g' /etc/tmpfiles.d/flag.conf
cat /etc/tmpfiles.d/flag.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/flag.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH224`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
