```bash
grep -n 'LEGACY_DRIFT_RH066' /etc/systemd/system/watch-api.path
sed -i 's|LEGACY_DRIFT_RH066|PathChanged=/opt/watch/api|g' /etc/systemd/system/watch-api.path
cat /etc/systemd/system/watch-api.path
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/watch-api.path` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH066`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
