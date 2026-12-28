```bash
grep -n 'LEGACY_DRIFT_C069' /opt/k8s/daemonset-fluentbit-ds.yaml
sed -i 's|LEGACY_DRIFT_C069|kind: DaemonSet|g' /opt/k8s/daemonset-fluentbit-ds.yaml
cat /opt/k8s/daemonset-fluentbit-ds.yaml
```

**Root cause & fix:** The pre-staged file `/opt/k8s/daemonset-fluentbit-ds.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_C069`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
