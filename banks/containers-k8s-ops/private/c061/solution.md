```bash
grep -n 'LEGACY_DRIFT_C061' /opt/k8s/configmap-nginx-cfg.yaml
sed -i 's|LEGACY_DRIFT_C061|kind: ConfigMap|g' /opt/k8s/configmap-nginx-cfg.yaml
cat /opt/k8s/configmap-nginx-cfg.yaml
```

**Root cause & fix:** The pre-staged file `/opt/k8s/configmap-nginx-cfg.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_C061`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
