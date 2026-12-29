```bash
grep -n 'deprecated_policy_val' /opt/idp/finops/geo.yaml
sed -i 's|deprecated_policy_val|team: geo|g' /opt/idp/finops/geo.yaml
cat /opt/idp/finops/geo.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/geo.yaml` contained a drifted/misconfigured value (`deprecated_policy_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
