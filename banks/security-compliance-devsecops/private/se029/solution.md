```bash
grep -n 'package default_policy' /opt/devsec/opa/dns.rego
sed -i 's|package default_policy|package dns.authz|g' /opt/devsec/opa/dns.rego
cat /opt/devsec/opa/dns.rego
```

**Root cause & fix:** The pre-staged file `/opt/devsec/opa/dns.rego` contained a drifted/misconfigured value (`package default_policy`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
