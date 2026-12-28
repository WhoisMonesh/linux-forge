# Fix Tomcat Insufficient 64m Heap OOM (accounts)

Tomcat for `accounts` crashes with **`java.lang.OutOfMemoryError: Java heap space`**. Raise `-Xmx64m` to **`-Xmx1024m`** in `/opt/tomcat-fix-accounts/bin/setenv.sh`.
