```bash
grep -n 'deprecated_slo_val' /opt/sre/budgets/kiosk.yaml
sed -i 's|deprecated_slo_val|service: kiosk|g' /opt/sre/budgets/kiosk.yaml
cat /opt/sre/budgets/kiosk.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/kiosk.yaml` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
