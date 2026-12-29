```bash
grep -n 'deprecated_k8s_val' /opt/k8s/persistentvolumeclaim-data-pvc.yaml
sed -i 's|deprecated_k8s_val|kind: PersistentVolumeClaim|g' /opt/k8s/persistentvolumeclaim-data-pvc.yaml
cat /opt/k8s/persistentvolumeclaim-data-pvc.yaml
```

**Root cause & fix:** The pre-staged file `/opt/k8s/persistentvolumeclaim-data-pvc.yaml` contained a drifted/misconfigured value (`deprecated_k8s_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
