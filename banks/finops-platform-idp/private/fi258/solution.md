```bash
grep -n 'deprecated_policy_val' /opt/idp/finops/batch.yaml
sed -i 's|deprecated_policy_val|team: batch|g' /opt/idp/finops/batch.yaml
cat /opt/idp/finops/batch.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/batch.yaml` contained a drifted/misconfigured value (`deprecated_policy_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
