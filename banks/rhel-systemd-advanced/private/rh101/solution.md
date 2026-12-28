```bash
grep -n 'LEGACY_DRIFT_RH101' /etc/systemd/system/watch-flow.path
sed -i 's|LEGACY_DRIFT_RH101|PathChanged=/opt/watch/flow|g' /etc/systemd/system/watch-flow.path
cat /etc/systemd/system/watch-flow.path
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/watch-flow.path` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH101`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
