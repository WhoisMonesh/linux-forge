```bash
grep -n 'LEGACY_DRIFT_C080' /opt/k8s/persistentvolumeclaim-data-pvc.yaml
sed -i 's|LEGACY_DRIFT_C080|kind: PersistentVolumeClaim|g' /opt/k8s/persistentvolumeclaim-data-pvc.yaml
cat /opt/k8s/persistentvolumeclaim-data-pvc.yaml
```

**Root cause & fix:** The pre-staged file `/opt/k8s/persistentvolumeclaim-data-pvc.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_C080`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
