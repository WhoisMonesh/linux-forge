```bash
grep -n 'deprecated_unit_val' /etc/tmpfiles.d/job.conf
sed -i 's|deprecated_unit_val|/run/job|g' /etc/tmpfiles.d/job.conf
cat /etc/tmpfiles.d/job.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/job.conf` contained a drifted/misconfigured value (`deprecated_unit_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
