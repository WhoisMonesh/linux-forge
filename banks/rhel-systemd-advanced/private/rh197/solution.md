```bash
grep -n 'deprecated_unit_val' /etc/tmpfiles.d/bill.conf
sed -i 's|deprecated_unit_val|/run/bill|g' /etc/tmpfiles.d/bill.conf
cat /etc/tmpfiles.d/bill.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/bill.conf` contained a drifted/misconfigured value (`deprecated_unit_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
