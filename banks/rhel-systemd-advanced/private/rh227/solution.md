```bash
grep -n 'LEGACY_DRIFT_RH227' /etc/tmpfiles.d/fw.conf
sed -i 's|LEGACY_DRIFT_RH227|/run/fw|g' /etc/tmpfiles.d/fw.conf
cat /etc/tmpfiles.d/fw.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/fw.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH227`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
