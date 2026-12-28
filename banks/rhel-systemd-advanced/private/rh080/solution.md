```bash
grep -n 'LEGACY_DRIFT_RH080' /etc/systemd/system/watch-cdn.path
sed -i 's|LEGACY_DRIFT_RH080|PathChanged=/opt/watch/cdn|g' /etc/systemd/system/watch-cdn.path
cat /etc/systemd/system/watch-cdn.path
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/watch-cdn.path` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH080`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
