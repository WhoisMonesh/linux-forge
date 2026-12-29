```bash
grep -n 'deprecated_k8s_val' /opt/k8s/networkpolicy-deny-all.yaml
sed -i 's|deprecated_k8s_val|kind: NetworkPolicy|g' /opt/k8s/networkpolicy-deny-all.yaml
cat /opt/k8s/networkpolicy-deny-all.yaml
```

**Root cause & fix:** The pre-staged file `/opt/k8s/networkpolicy-deny-all.yaml` contained a drifted/misconfigured value (`deprecated_k8s_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
