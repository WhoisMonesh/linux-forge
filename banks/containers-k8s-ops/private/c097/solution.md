```bash
grep -n 'LEGACY_DRIFT_C097' /opt/helm/harbor-chart/Chart.yaml
sed -i 's|LEGACY_DRIFT_C097|name: harbor-chart|g' /opt/helm/harbor-chart/Chart.yaml
cat /opt/helm/harbor-chart/Chart.yaml
```

**Root cause & fix:** The pre-staged file `/opt/helm/harbor-chart/Chart.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_C097`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
