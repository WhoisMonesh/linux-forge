```bash
grep -n 'LEGACY_DRIFT_CL275' /opt/cloud/cloud-init/horizon.yaml
sed -i 's|LEGACY_DRIFT_CL275|hostname: horizon-node|g' /opt/cloud/cloud-init/horizon.yaml
cat /opt/cloud/cloud-init/horizon.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/cloud-init/horizon.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL275`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
