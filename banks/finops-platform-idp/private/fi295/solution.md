```bash
grep -n 'deprecated_policy_val' /opt/idp/finops/ha.yaml
sed -i 's|deprecated_policy_val|team: ha|g' /opt/idp/finops/ha.yaml
cat /opt/idp/finops/ha.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/ha.yaml` contained a drifted/misconfigured value (`deprecated_policy_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
