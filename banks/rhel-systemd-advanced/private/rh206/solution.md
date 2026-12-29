```bash
grep -n 'deprecated_unit_val' /etc/tmpfiles.d/chat.conf
sed -i 's|deprecated_unit_val|/run/chat|g' /etc/tmpfiles.d/chat.conf
cat /etc/tmpfiles.d/chat.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/chat.conf` contained a drifted/misconfigured value (`deprecated_unit_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
