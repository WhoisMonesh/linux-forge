```bash
grep -n 'LEGACY_DRIFT_C092' /opt/helm/postgres-chart/Chart.yaml
sed -i 's|LEGACY_DRIFT_C092|name: postgres-chart|g' /opt/helm/postgres-chart/Chart.yaml
cat /opt/helm/postgres-chart/Chart.yaml
```

**Root cause & fix:** The pre-staged file `/opt/helm/postgres-chart/Chart.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_C092`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
