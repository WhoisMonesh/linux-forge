# Fix CrashLoopBackOff Bad Command (calc)

Kubernetes incident on **`calc`**: fix `broken_cmd` in `/opt/k8s-fix/crash-calc.yaml` to `command: ["/bin/sh"]`.
