```bash
grep -n 'LEGACY_DRIFT_C084' /opt/helm/cron-chart/Chart.yaml
sed -i 's|LEGACY_DRIFT_C084|name: cron-chart|g' /opt/helm/cron-chart/Chart.yaml
cat /opt/helm/cron-chart/Chart.yaml
```

**Root cause & fix:** The pre-staged file `/opt/helm/cron-chart/Chart.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_C084`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
