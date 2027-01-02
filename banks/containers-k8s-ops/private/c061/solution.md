```bash
grep -n 'probes_unconfigured' /opt/k8s/configmap-nginx-cfg.yaml
sed -i 's|probes_unconfigured|kind: ConfigMap|g' /opt/k8s/configmap-nginx-cfg.yaml
cat /opt/k8s/configmap-nginx-cfg.yaml
```

**Root cause & fix:** The pre-staged file `/opt/k8s/configmap-nginx-cfg.yaml` contained a drifted/misconfigured value (`probes_unconfigured`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
