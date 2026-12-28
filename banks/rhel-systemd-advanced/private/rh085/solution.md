```bash
grep -n 'LEGACY_DRIFT_RH085' /etc/systemd/system/watch-cms.path
sed -i 's|LEGACY_DRIFT_RH085|PathChanged=/opt/watch/cms|g' /etc/systemd/system/watch-cms.path
cat /etc/systemd/system/watch-cms.path
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/watch-cms.path` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH085`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
