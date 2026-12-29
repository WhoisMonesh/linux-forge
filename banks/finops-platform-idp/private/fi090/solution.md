```bash
grep -n 'deprecated_policy_val' /opt/idp/crossplane/db.yaml
sed -i 's|deprecated_policy_val|name: db-db|g' /opt/idp/crossplane/db.yaml
cat /opt/idp/crossplane/db.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/crossplane/db.yaml` contained a drifted/misconfigured value (`deprecated_policy_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
