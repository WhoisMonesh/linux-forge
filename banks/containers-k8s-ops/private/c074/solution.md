```bash
grep -n 'probes_unconfigured' /opt/k8s/networkpolicy-allow-web.yaml
sed -i 's|probes_unconfigured|kind: NetworkPolicy|g' /opt/k8s/networkpolicy-allow-web.yaml
cat /opt/k8s/networkpolicy-allow-web.yaml
```

**Root cause & fix:** The pre-staged file `/opt/k8s/networkpolicy-allow-web.yaml` contained a drifted/misconfigured value (`probes_unconfigured`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
