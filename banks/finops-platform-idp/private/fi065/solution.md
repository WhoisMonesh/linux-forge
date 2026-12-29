```bash
grep -n 'deprecated_policy_val' /opt/idp/crossplane/alert.yaml
sed -i 's|deprecated_policy_val|name: alert-db|g' /opt/idp/crossplane/alert.yaml
cat /opt/idp/crossplane/alert.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/crossplane/alert.yaml` contained a drifted/misconfigured value (`deprecated_policy_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
