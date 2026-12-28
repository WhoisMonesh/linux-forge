```bash
grep -n 'LEGACY_DRIFT_FI164' /opt/idp/keda/form.yaml
sed -i 's|LEGACY_DRIFT_FI164|name: form-scale|g' /opt/idp/keda/form.yaml
cat /opt/idp/keda/form.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/keda/form.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI164`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
