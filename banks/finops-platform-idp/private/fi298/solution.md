```bash
grep -n 'deprecated_policy_val' /opt/idp/finops/iam.yaml
sed -i 's|deprecated_policy_val|team: iam|g' /opt/idp/finops/iam.yaml
cat /opt/idp/finops/iam.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/iam.yaml` contained a drifted/misconfigured value (`deprecated_policy_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
