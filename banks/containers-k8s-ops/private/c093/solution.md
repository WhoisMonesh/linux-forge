```bash
grep -n 'LEGACY_DRIFT_C093' /opt/helm/kafka-chart/Chart.yaml
sed -i 's|LEGACY_DRIFT_C093|name: kafka-chart|g' /opt/helm/kafka-chart/Chart.yaml
cat /opt/helm/kafka-chart/Chart.yaml
```

**Root cause & fix:** The pre-staged file `/opt/helm/kafka-chart/Chart.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_C093`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
