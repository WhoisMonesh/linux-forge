# Fix Insecure World-Readable Secret (harbor)

Break/fix ticket for **`harbor`**: repair the faulty setting (`SECRET_BAD=1`) inside `/opt/fix-perm/harbor.env` to `SECRET_SAFE=1`.
