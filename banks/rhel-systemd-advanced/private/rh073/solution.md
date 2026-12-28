```bash
grep -n 'LEGACY_DRIFT_RH073' /etc/systemd/system/watch-bill.path
sed -i 's|LEGACY_DRIFT_RH073|PathChanged=/opt/watch/bill|g' /etc/systemd/system/watch-bill.path
cat /etc/systemd/system/watch-bill.path
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/watch-bill.path` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH073`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
