```bash
grep -n 'slo_budget_unbounded' /opt/sre/runbooks/dns.md
sed -i 's|slo_budget_unbounded|Runbook: dns|g' /opt/sre/runbooks/dns.md
cat /opt/sre/runbooks/dns.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/dns.md` contained a drifted/misconfigured value (`slo_budget_unbounded`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
