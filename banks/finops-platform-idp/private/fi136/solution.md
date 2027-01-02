```bash
grep -n 'cost_center_unassigned' /opt/idp/keda/blob.yaml
sed -i 's|cost_center_unassigned|name: blob-scale|g' /opt/idp/keda/blob.yaml
cat /opt/idp/keda/blob.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/keda/blob.yaml` contained a drifted/misconfigured value (`cost_center_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
