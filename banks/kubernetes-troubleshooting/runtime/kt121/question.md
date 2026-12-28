# Fix ImagePullBackOff Typo Tag (mail)

Pod **`mail-web`** is failing with **`ImagePullBackOff`** because `/opt/k8s-fix/img-mail.yaml` references non-existent tag `nginx:does-not-exist`.

Update the image tag to **`1.27-alpine`** so it reads `image: nginx:1.27-alpine`.
