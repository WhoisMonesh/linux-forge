```bash
grep -n 'deprecated_policy_val' /opt/idp/finops/idx.yaml
sed -i 's|deprecated_policy_val|team: idx|g' /opt/idp/finops/idx.yaml
cat /opt/idp/finops/idx.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/idx.yaml` contained a drifted/misconfigured value (`deprecated_policy_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
