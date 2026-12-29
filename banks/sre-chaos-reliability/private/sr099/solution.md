```bash
grep -n 'deprecated_slo_val' /opt/loadtest/k6/fin.js
sed -i 's|deprecated_slo_val|http://localhost/fin|g' /opt/loadtest/k6/fin.js
head -n 30 /opt/loadtest/k6/fin.js
```

**Root cause & fix:** The pre-staged file `/opt/loadtest/k6/fin.js` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
