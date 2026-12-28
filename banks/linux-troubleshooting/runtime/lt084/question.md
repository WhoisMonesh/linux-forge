# Fix Insecure World-Readable Secret (echo)

Break/fix ticket for **`echo`**: repair the faulty setting (`SECRET_BAD=1`) inside `/opt/fix-perm/echo.env` to `SECRET_SAFE=1`.
