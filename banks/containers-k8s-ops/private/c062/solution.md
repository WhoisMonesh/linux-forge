```bash
grep -n 'LEGACY_DRIFT_C062' /opt/k8s/configmap-env-cfg.yaml
sed -i 's|LEGACY_DRIFT_C062|kind: ConfigMap|g' /opt/k8s/configmap-env-cfg.yaml
cat /opt/k8s/configmap-env-cfg.yaml
```

**Root cause & fix:** The pre-staged file `/opt/k8s/configmap-env-cfg.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_C062`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
