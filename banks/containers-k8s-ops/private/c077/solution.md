```bash
grep -n 'LEGACY_DRIFT_C077' /opt/k8s/rolebinding-bind-reader.yaml
sed -i 's|LEGACY_DRIFT_C077|kind: RoleBinding|g' /opt/k8s/rolebinding-bind-reader.yaml
cat /opt/k8s/rolebinding-bind-reader.yaml
```

**Root cause & fix:** The pre-staged file `/opt/k8s/rolebinding-bind-reader.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_C077`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
