# Fix Tomcat Insufficient 64m Heap OOM (auth)

Tomcat for `auth` crashes with **`java.lang.OutOfMemoryError: Java heap space`**. Raise `-Xmx64m` to **`-Xmx1024m`** in `/opt/tomcat-fix-auth/bin/setenv.sh`.
