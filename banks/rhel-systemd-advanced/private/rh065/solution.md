```bash
grep -n 'deprecated_unit_val' /etc/systemd/system/watch-alert.path
sed -i 's|deprecated_unit_val|PathChanged=/opt/watch/alert|g' /etc/systemd/system/watch-alert.path
cat /etc/systemd/system/watch-alert.path
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/watch-alert.path` contained a drifted/misconfigured value (`deprecated_unit_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
