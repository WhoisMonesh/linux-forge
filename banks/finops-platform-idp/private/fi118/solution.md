```bash
grep -n 'cost_center_unassigned' /opt/idp/crossplane/key.yaml
sed -i 's|cost_center_unassigned|name: key-db|g' /opt/idp/crossplane/key.yaml
cat /opt/idp/crossplane/key.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/crossplane/key.yaml` contained a drifted/misconfigured value (`cost_center_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
