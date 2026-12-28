# Fix CrashLoopBackOff Bad Command (bus)

Kubernetes incident on **`bus`**: fix `broken_cmd` in `/opt/k8s-fix/crash-bus.yaml` to `command: ["/bin/sh"]`.
