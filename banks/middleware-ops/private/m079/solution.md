```bash
grep -n 'LEGACY_DRIFT_M079' /etc/systemd/journald.conf.d/size.conf
sed -i 's|LEGACY_DRIFT_M079|SystemMaxUse=500M|g' /etc/systemd/journald.conf.d/size.conf
cat /etc/systemd/journald.conf.d/size.conf
```

**Root cause & fix:** The pre-staged file `/etc/systemd/journald.conf.d/size.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_M079`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
