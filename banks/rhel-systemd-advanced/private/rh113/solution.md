```bash
grep -n 'LEGACY_DRIFT_RH113' /etc/systemd/system/watch-idx.path
sed -i 's|LEGACY_DRIFT_RH113|PathChanged=/opt/watch/idx|g' /etc/systemd/system/watch-idx.path
cat /etc/systemd/system/watch-idx.path
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/watch-idx.path` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH113`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
