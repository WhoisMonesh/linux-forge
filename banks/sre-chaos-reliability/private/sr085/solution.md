```bash
grep -n 'deprecated_slo_val' /opt/loadtest/k6/cms.js
sed -i 's|deprecated_slo_val|http://localhost/cms|g' /opt/loadtest/k6/cms.js
head -n 30 /opt/loadtest/k6/cms.js
```

**Root cause & fix:** The pre-staged file `/opt/loadtest/k6/cms.js` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
