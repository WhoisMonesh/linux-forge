```bash
grep '502' /var/log/nginx/access.log > /root/t_502.txt
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `Extract All 502 Checkout Errors`. Executing this command enforces the required configuration cleanly.
