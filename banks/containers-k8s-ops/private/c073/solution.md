```bash
grep -n 'LEGACY_DRIFT_C073' /opt/k8s/networkpolicy-deny-all.yaml
sed -i 's|LEGACY_DRIFT_C073|kind: NetworkPolicy|g' /opt/k8s/networkpolicy-deny-all.yaml
cat /opt/k8s/networkpolicy-deny-all.yaml
```

**Root cause & fix:** The pre-staged file `/opt/k8s/networkpolicy-deny-all.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_C073`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
