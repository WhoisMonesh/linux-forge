# Fix OOMKilled Low Memory Limit (batch)

Container **`api`** inside `/opt/k8s-fix/oom-batch.yaml` is repeatedly **`OOMKilled`** (exit code 137) due to a `16Mi` memory limit.

Raise the memory limit from `16Mi` to **`512Mi`**.
