```bash
grep -n 'deprecated_policy_val' /opt/idp/finops/cms.yaml
sed -i 's|deprecated_policy_val|team: cms|g' /opt/idp/finops/cms.yaml
cat /opt/idp/finops/cms.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/cms.yaml` contained a drifted/misconfigured value (`deprecated_policy_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
