# Fix CrashLoopBackOff Bad Command (dns)

Kubernetes incident on **`dns`**: fix `broken_cmd` in `/opt/k8s-fix/crash-dns.yaml` to `command: ["/bin/sh"]`.
