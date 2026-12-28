```bash
grep -n 'LEGACY_DRIFT_C096' /opt/helm/argocd-chart/Chart.yaml
sed -i 's|LEGACY_DRIFT_C096|name: argocd-chart|g' /opt/helm/argocd-chart/Chart.yaml
cat /opt/helm/argocd-chart/Chart.yaml
```

**Root cause & fix:** The pre-staged file `/opt/helm/argocd-chart/Chart.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_C096`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
