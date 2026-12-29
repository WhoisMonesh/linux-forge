```bash
grep -n 'deprecated_unit_val' /etc/tmpfiles.d/crm.conf
sed -i 's|deprecated_unit_val|/run/crm|g' /etc/tmpfiles.d/crm.conf
cat /etc/tmpfiles.d/crm.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/crm.conf` contained a drifted/misconfigured value (`deprecated_unit_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
