```bash
grep -n 'cost_center_unassigned' /opt/idp/crossplane/ha.yaml
sed -i 's|cost_center_unassigned|name: ha-db|g' /opt/idp/crossplane/ha.yaml
cat /opt/idp/crossplane/ha.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/crossplane/ha.yaml` contained a drifted/misconfigured value (`cost_center_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
