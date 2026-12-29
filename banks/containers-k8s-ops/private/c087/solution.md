```bash
grep -n 'deprecated_k8s_val' /opt/helm/logging-chart/Chart.yaml
sed -i 's|deprecated_k8s_val|name: logging-chart|g' /opt/helm/logging-chart/Chart.yaml
cat /opt/helm/logging-chart/Chart.yaml
```

**Root cause & fix:** The pre-staged file `/opt/helm/logging-chart/Chart.yaml` contained a drifted/misconfigured value (`deprecated_k8s_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
