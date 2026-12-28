```bash
grep -n 'LEGACY_DRIFT_C074' /opt/k8s/networkpolicy-allow-web.yaml
sed -i 's|LEGACY_DRIFT_C074|kind: NetworkPolicy|g' /opt/k8s/networkpolicy-allow-web.yaml
cat /opt/k8s/networkpolicy-allow-web.yaml
```

**Root cause & fix:** The pre-staged file `/opt/k8s/networkpolicy-allow-web.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_C074`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
