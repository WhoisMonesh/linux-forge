```bash
grep -n 'deprecated_policy_val' /opt/idp/finops/api.yaml
sed -i 's|deprecated_policy_val|team: api|g' /opt/idp/finops/api.yaml
cat /opt/idp/finops/api.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/api.yaml` contained a drifted/misconfigured value (`deprecated_policy_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
