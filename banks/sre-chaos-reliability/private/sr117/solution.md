```bash
grep -n 'deprecated_slo_val' /opt/loadtest/k6/job.js
sed -i 's|deprecated_slo_val|http://localhost/job|g' /opt/loadtest/k6/job.js
head -n 30 /opt/loadtest/k6/job.js
```

**Root cause & fix:** The pre-staged file `/opt/loadtest/k6/job.js` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
