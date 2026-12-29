```bash
grep -n 'deprecated_unit_val' /etc/tmpfiles.d/cms.conf
sed -i 's|deprecated_unit_val|/run/cms|g' /etc/tmpfiles.d/cms.conf
cat /etc/tmpfiles.d/cms.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/cms.conf` contained a drifted/misconfigured value (`deprecated_unit_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
