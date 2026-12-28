```bash
grep -n 'LEGACY_DRIFT_CL280' /opt/cloud/cloud-init/kite.yaml
sed -i 's|LEGACY_DRIFT_CL280|hostname: kite-node|g' /opt/cloud/cloud-init/kite.yaml
cat /opt/cloud/cloud-init/kite.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/cloud-init/kite.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL280`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
