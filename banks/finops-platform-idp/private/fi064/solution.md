```bash
grep -n 'cost_center_unassigned' /opt/idp/crossplane/adm.yaml
sed -i 's|cost_center_unassigned|name: adm-db|g' /opt/idp/crossplane/adm.yaml
cat /opt/idp/crossplane/adm.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/crossplane/adm.yaml` contained a drifted/misconfigured value (`cost_center_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
