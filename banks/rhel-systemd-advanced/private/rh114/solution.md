```bash
grep -n 'LEGACY_DRIFT_RH114' /etc/systemd/system/watch-img.path
sed -i 's|LEGACY_DRIFT_RH114|PathChanged=/opt/watch/img|g' /etc/systemd/system/watch-img.path
cat /etc/systemd/system/watch-img.path
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/watch-img.path` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH114`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
