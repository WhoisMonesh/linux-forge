# Fix Insecure World-Readable Secret (nova)

Break/fix ticket for **`nova`**: repair the faulty setting (`SECRET_BAD=1`) inside `/opt/fix-perm/nova.env` to `SECRET_SAFE=1`.
