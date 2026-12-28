```bash
grep -n 'LEGACY_DRIFT_RH096' /etc/systemd/system/watch-exp.path
sed -i 's|LEGACY_DRIFT_RH096|PathChanged=/opt/watch/exp|g' /etc/systemd/system/watch-exp.path
cat /etc/systemd/system/watch-exp.path
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/watch-exp.path` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH096`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
