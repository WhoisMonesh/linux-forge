```bash
grep -n 'cost_center_unassigned' /opt/idp/crossplane/etl.yaml
sed -i 's|cost_center_unassigned|name: etl-db|g' /opt/idp/crossplane/etl.yaml
cat /opt/idp/crossplane/etl.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/crossplane/etl.yaml` contained a drifted/misconfigured value (`cost_center_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
