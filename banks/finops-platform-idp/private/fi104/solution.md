```bash
grep -n 'cost_center_unassigned' /opt/idp/crossplane/geo.yaml
sed -i 's|cost_center_unassigned|name: geo-db|g' /opt/idp/crossplane/geo.yaml
cat /opt/idp/crossplane/geo.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/crossplane/geo.yaml` contained a drifted/misconfigured value (`cost_center_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
