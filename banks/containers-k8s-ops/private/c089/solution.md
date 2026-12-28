```bash
grep -n 'LEGACY_DRIFT_C089' /opt/helm/vault-chart/Chart.yaml
sed -i 's|LEGACY_DRIFT_C089|name: vault-chart|g' /opt/helm/vault-chart/Chart.yaml
cat /opt/helm/vault-chart/Chart.yaml
```

**Root cause & fix:** The pre-staged file `/opt/helm/vault-chart/Chart.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_C089`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
