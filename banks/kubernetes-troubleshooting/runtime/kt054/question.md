# Fix CrashLoopBackOff Bad Command (inv)

Kubernetes incident on **`inv`**: fix `broken_cmd` in `/opt/k8s-fix/crash-inv.yaml` to `command: ["/bin/sh"]`.
