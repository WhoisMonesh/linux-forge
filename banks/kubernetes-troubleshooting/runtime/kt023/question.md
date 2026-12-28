# Fix CrashLoopBackOff Bad Command (cms)

Kubernetes incident on **`cms`**: fix `broken_cmd` in `/opt/k8s-fix/crash-cms.yaml` to `command: ["/bin/sh"]`.
