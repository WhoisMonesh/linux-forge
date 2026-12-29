```bash
grep -n 'deprecated_unit_val' /etc/systemd/system/app-docs.slice
sed -i 's|deprecated_unit_val|Description=Slice docs|g' /etc/systemd/system/app-docs.slice
cat /etc/systemd/system/app-docs.slice
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/app-docs.slice` contained a drifted/misconfigured value (`deprecated_unit_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
