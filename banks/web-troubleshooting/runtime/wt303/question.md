# Fix Tomcat Insufficient 64m Heap OOM (email)

Tomcat for `email` crashes with **`java.lang.OutOfMemoryError: Java heap space`**. Raise `-Xmx64m` to **`-Xmx1024m`** in `/opt/tomcat-fix-email/bin/setenv.sh`.
