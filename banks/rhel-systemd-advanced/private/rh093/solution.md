```bash
grep -n 'LEGACY_DRIFT_RH093' /etc/systemd/system/watch-edge.path
sed -i 's|LEGACY_DRIFT_RH093|PathChanged=/opt/watch/edge|g' /etc/systemd/system/watch-edge.path
cat /etc/systemd/system/watch-edge.path
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/watch-edge.path` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH093`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
