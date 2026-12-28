```bash
grep -n 'LEGACY_DRIFT_CL254' /opt/cloud/cloud-init/cedar.yaml
sed -i 's|LEGACY_DRIFT_CL254|hostname: cedar-node|g' /opt/cloud/cloud-init/cedar.yaml
cat /opt/cloud/cloud-init/cedar.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/cloud-init/cedar.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL254`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
