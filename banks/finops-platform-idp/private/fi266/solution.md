```bash
grep -n 'deprecated_policy_val' /opt/idp/finops/cdn.yaml
sed -i 's|deprecated_policy_val|team: cdn|g' /opt/idp/finops/cdn.yaml
cat /opt/idp/finops/cdn.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/cdn.yaml` contained a drifted/misconfigured value (`deprecated_policy_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
