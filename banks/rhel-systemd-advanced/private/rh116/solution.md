```bash
grep -n 'LEGACY_DRIFT_RH116' /etc/systemd/system/watch-inv.path
sed -i 's|LEGACY_DRIFT_RH116|PathChanged=/opt/watch/inv|g' /etc/systemd/system/watch-inv.path
cat /etc/systemd/system/watch-inv.path
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/watch-inv.path` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH116`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
