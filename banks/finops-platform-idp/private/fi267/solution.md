```bash
grep -n 'deprecated_policy_val' /opt/idp/finops/cert.yaml
sed -i 's|deprecated_policy_val|team: cert|g' /opt/idp/finops/cert.yaml
cat /opt/idp/finops/cert.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/cert.yaml` contained a drifted/misconfigured value (`deprecated_policy_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
