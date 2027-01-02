```bash
grep -n 'cost_center_unassigned' /opt/idp/finops/dns.yaml
sed -i 's|cost_center_unassigned|team: dns|g' /opt/idp/finops/dns.yaml
cat /opt/idp/finops/dns.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/dns.yaml` contained a drifted/misconfigured value (`cost_center_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
