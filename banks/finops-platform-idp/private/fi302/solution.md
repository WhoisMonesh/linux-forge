```bash
grep -n 'deprecated_policy_val' /opt/idp/finops/inv.yaml
sed -i 's|deprecated_policy_val|team: inv|g' /opt/idp/finops/inv.yaml
cat /opt/idp/finops/inv.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/inv.yaml` contained a drifted/misconfigured value (`deprecated_policy_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
