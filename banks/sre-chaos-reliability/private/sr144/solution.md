```bash
grep -n 'deprecated_slo_val' /opt/sre/budgets/chat.yaml
sed -i 's|deprecated_slo_val|service: chat|g' /opt/sre/budgets/chat.yaml
cat /opt/sre/budgets/chat.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/chat.yaml` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
