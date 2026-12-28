```bash
grep -n 'LEGACY_DRIFT_C078' /opt/k8s/horizontalpodautoscaler-api-hpa.yaml
sed -i 's|LEGACY_DRIFT_C078|kind: HorizontalPodAutoscaler|g' /opt/k8s/horizontalpodautoscaler-api-hpa.yaml
cat /opt/k8s/horizontalpodautoscaler-api-hpa.yaml
```

**Root cause & fix:** The pre-staged file `/opt/k8s/horizontalpodautoscaler-api-hpa.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_C078`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
