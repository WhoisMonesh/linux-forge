```bash
grep -n 'deprecated_unit_val' /etc/systemd/system/app-cache.slice
sed -i 's|deprecated_unit_val|Description=Slice cache|g' /etc/systemd/system/app-cache.slice
cat /etc/systemd/system/app-cache.slice
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/app-cache.slice` contained a drifted/misconfigured value (`deprecated_unit_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
