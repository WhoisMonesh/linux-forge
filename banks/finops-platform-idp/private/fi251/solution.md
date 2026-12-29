```bash
grep -n 'deprecated_policy_val' /opt/idp/finops/alert.yaml
sed -i 's|deprecated_policy_val|team: alert|g' /opt/idp/finops/alert.yaml
cat /opt/idp/finops/alert.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/alert.yaml` contained a drifted/misconfigured value (`deprecated_policy_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
