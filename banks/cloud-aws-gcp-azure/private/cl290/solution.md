```bash
grep -n 'LEGACY_DRIFT_CL290' /opt/cloud/cloud-init/meteor.yaml
sed -i 's|LEGACY_DRIFT_CL290|hostname: meteor-node|g' /opt/cloud/cloud-init/meteor.yaml
cat /opt/cloud/cloud-init/meteor.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/cloud-init/meteor.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL290`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
