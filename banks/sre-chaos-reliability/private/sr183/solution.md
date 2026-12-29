```bash
grep -n 'deprecated_slo_val' /opt/sre/budgets/mail.yaml
sed -i 's|deprecated_slo_val|service: mail|g' /opt/sre/budgets/mail.yaml
cat /opt/sre/budgets/mail.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/mail.yaml` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
