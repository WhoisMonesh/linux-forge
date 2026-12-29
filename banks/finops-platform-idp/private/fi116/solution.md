```bash
grep -n 'deprecated_policy_val' /opt/idp/crossplane/inv.yaml
sed -i 's|deprecated_policy_val|name: inv-db|g' /opt/idp/crossplane/inv.yaml
cat /opt/idp/crossplane/inv.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/crossplane/inv.yaml` contained a drifted/misconfigured value (`deprecated_policy_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
