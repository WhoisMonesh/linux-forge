```bash
grep -n 'deprecated_policy_val' /opt/idp/crossplane/edge.yaml
sed -i 's|deprecated_policy_val|name: edge-db|g' /opt/idp/crossplane/edge.yaml
cat /opt/idp/crossplane/edge.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/crossplane/edge.yaml` contained a drifted/misconfigured value (`deprecated_policy_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
