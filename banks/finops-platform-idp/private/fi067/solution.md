```bash
grep -n 'deprecated_policy_val' /opt/idp/crossplane/app.yaml
sed -i 's|deprecated_policy_val|name: app-db|g' /opt/idp/crossplane/app.yaml
cat /opt/idp/crossplane/app.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/crossplane/app.yaml` contained a drifted/misconfigured value (`deprecated_policy_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
