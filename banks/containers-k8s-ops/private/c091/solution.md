```bash
grep -n 'LEGACY_DRIFT_C091' /opt/helm/redis-chart/Chart.yaml
sed -i 's|LEGACY_DRIFT_C091|name: redis-chart|g' /opt/helm/redis-chart/Chart.yaml
cat /opt/helm/redis-chart/Chart.yaml
```

**Root cause & fix:** The pre-staged file `/opt/helm/redis-chart/Chart.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_C091`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
