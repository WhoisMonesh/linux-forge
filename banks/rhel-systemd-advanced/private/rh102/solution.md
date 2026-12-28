```bash
grep -n 'LEGACY_DRIFT_RH102' /etc/systemd/system/watch-form.path
sed -i 's|LEGACY_DRIFT_RH102|PathChanged=/opt/watch/form|g' /etc/systemd/system/watch-form.path
cat /etc/systemd/system/watch-form.path
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/watch-form.path` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH102`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
