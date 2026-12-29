```bash
grep -n 'deprecated_policy_val' /opt/idp/finops/gw.yaml
sed -i 's|deprecated_policy_val|team: gw|g' /opt/idp/finops/gw.yaml
cat /opt/idp/finops/gw.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/gw.yaml` contained a drifted/misconfigured value (`deprecated_policy_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
