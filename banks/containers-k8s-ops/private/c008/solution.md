```bash
grep -n 'FROM legacy-base:deprecated' /opt/dockerfiles/php-fpm/Dockerfile
sed -i 's|FROM legacy-base:deprecated|FROM php:8.3-fpm-alpine|g' /opt/dockerfiles/php-fpm/Dockerfile
head -n 20 /opt/dockerfiles/php-fpm/Dockerfile
```

**Root cause & fix:** The pre-staged file `/opt/dockerfiles/php-fpm/Dockerfile` contained a drifted/misconfigured value (`FROM legacy-base:deprecated`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
