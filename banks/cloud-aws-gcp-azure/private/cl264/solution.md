```bash
grep -n 'LEGACY_DRIFT_CL264' /opt/cloud/cloud-init/ember.yaml
sed -i 's|LEGACY_DRIFT_CL264|hostname: ember-node|g' /opt/cloud/cloud-init/ember.yaml
cat /opt/cloud/cloud-init/ember.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/cloud-init/ember.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL264`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
