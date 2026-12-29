```bash
grep -n 'deprecated_policy_val' /opt/idp/finops/img.yaml
sed -i 's|deprecated_policy_val|team: img|g' /opt/idp/finops/img.yaml
cat /opt/idp/finops/img.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/img.yaml` contained a drifted/misconfigured value (`deprecated_policy_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
