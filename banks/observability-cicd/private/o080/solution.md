```bash
grep -n 'deprecated_alert_val' /opt/sre/slos/pdf-render-slo.md
sed -i 's|deprecated_alert_val|99.0%|g' /opt/sre/slos/pdf-render-slo.md
cat /opt/sre/slos/pdf-render-slo.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/slos/pdf-render-slo.md` contained a drifted/misconfigured value (`deprecated_alert_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
