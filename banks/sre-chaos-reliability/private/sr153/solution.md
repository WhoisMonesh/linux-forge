```bash
grep -n 'deprecated_slo_val' /opt/sre/budgets/dns.yaml
sed -i 's|deprecated_slo_val|service: dns|g' /opt/sre/budgets/dns.yaml
cat /opt/sre/budgets/dns.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/dns.yaml` contained a drifted/misconfigured value (`deprecated_slo_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
