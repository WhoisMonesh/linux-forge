```bash
grep '401' /var/log/nginx/access.log > /root/t_401.txt
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `Extract Unauthorized 401 Hits`. Executing this command enforces the required configuration cleanly.
