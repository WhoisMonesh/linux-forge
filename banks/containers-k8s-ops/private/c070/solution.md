```bash
grep -n 'LEGACY_DRIFT_C070' /opt/k8s/daemonset-node-exp-ds.yaml
sed -i 's|LEGACY_DRIFT_C070|kind: DaemonSet|g' /opt/k8s/daemonset-node-exp-ds.yaml
cat /opt/k8s/daemonset-node-exp-ds.yaml
```

**Root cause & fix:** The pre-staged file `/opt/k8s/daemonset-node-exp-ds.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_C070`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
