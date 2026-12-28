# Fix ImagePullBackOff Typo Tag (fin)

Pod **`fin-web`** is failing with **`ImagePullBackOff`** because `/opt/k8s-fix/img-fin.yaml` references non-existent tag `nginx:does-not-exist`.

Update the image tag to **`1.27-alpine`** so it reads `image: nginx:1.27-alpine`.
