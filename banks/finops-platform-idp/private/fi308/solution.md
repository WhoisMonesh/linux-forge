```bash
grep -n 'deprecated_policy_val' /opt/idp/finops/map.yaml
sed -i 's|deprecated_policy_val|team: map|g' /opt/idp/finops/map.yaml
cat /opt/idp/finops/map.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/map.yaml` contained a drifted/misconfigured value (`deprecated_policy_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
