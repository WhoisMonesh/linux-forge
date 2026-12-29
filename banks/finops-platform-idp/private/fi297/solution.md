```bash
grep -n 'deprecated_policy_val' /opt/idp/finops/hr.yaml
sed -i 's|deprecated_policy_val|team: hr|g' /opt/idp/finops/hr.yaml
cat /opt/idp/finops/hr.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/hr.yaml` contained a drifted/misconfigured value (`deprecated_policy_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
