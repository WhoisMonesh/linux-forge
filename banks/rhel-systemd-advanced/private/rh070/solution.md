```bash
grep -n 'LEGACY_DRIFT_RH070' /etc/systemd/system/watch-auto.path
sed -i 's|LEGACY_DRIFT_RH070|PathChanged=/opt/watch/auto|g' /etc/systemd/system/watch-auto.path
cat /etc/systemd/system/watch-auto.path
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/watch-auto.path` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH070`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
