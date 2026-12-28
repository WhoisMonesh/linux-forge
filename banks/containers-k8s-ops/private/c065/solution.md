```bash
grep -n 'LEGACY_DRIFT_C065' /opt/k8s/secret-tls-cert.yaml
sed -i 's|LEGACY_DRIFT_C065|kind: Secret|g' /opt/k8s/secret-tls-cert.yaml
cat /opt/k8s/secret-tls-cert.yaml
```

**Root cause & fix:** The pre-staged file `/opt/k8s/secret-tls-cert.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_C065`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
