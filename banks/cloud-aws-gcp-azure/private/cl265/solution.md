```bash
grep -n 'LEGACY_DRIFT_CL265' /opt/cloud/cloud-init/falcon.yaml
sed -i 's|LEGACY_DRIFT_CL265|hostname: falcon-node|g' /opt/cloud/cloud-init/falcon.yaml
cat /opt/cloud/cloud-init/falcon.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/cloud-init/falcon.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL265`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
