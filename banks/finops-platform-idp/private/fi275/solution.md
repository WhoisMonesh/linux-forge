```bash
grep -n 'deprecated_policy_val' /opt/idp/finops/data.yaml
sed -i 's|deprecated_policy_val|team: data|g' /opt/idp/finops/data.yaml
cat /opt/idp/finops/data.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/data.yaml` contained a drifted/misconfigured value (`deprecated_policy_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
