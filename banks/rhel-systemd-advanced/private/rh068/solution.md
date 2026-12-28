```bash
grep -n 'LEGACY_DRIFT_RH068' /etc/systemd/system/watch-arch.path
sed -i 's|LEGACY_DRIFT_RH068|PathChanged=/opt/watch/arch|g' /etc/systemd/system/watch-arch.path
cat /etc/systemd/system/watch-arch.path
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/watch-arch.path` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH068`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
