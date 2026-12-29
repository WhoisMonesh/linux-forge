```bash
grep -n 'deprecated_policy_val' /opt/idp/crossplane/gw.yaml
sed -i 's|deprecated_policy_val|name: gw-db|g' /opt/idp/crossplane/gw.yaml
cat /opt/idp/crossplane/gw.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/crossplane/gw.yaml` contained a drifted/misconfigured value (`deprecated_policy_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
