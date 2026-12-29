```bash
grep -n 'deprecated_unit_val' /etc/tmpfiles.d/mail.conf
sed -i 's|deprecated_unit_val|/run/mail|g' /etc/tmpfiles.d/mail.conf
cat /etc/tmpfiles.d/mail.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/mail.conf` contained a drifted/misconfigured value (`deprecated_unit_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
