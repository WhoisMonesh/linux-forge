```bash
grep -n 'deprecated_policy_val' /opt/idp/finops/bus.yaml
sed -i 's|deprecated_policy_val|team: bus|g' /opt/idp/finops/bus.yaml
cat /opt/idp/finops/bus.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/bus.yaml` contained a drifted/misconfigured value (`deprecated_policy_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
