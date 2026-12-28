# Fix CrashLoopBackOff Bad Command (alert)

Kubernetes incident on **`alert`**: fix `broken_cmd` in `/opt/k8s-fix/crash-alert.yaml` to `command: ["/bin/sh"]`.
