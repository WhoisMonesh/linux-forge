# Fix Tomcat Insufficient 64m Heap OOM (api)

Tomcat for `api` crashes with **`java.lang.OutOfMemoryError: Java heap space`**. Raise `-Xmx64m` to **`-Xmx1024m`** in `/opt/tomcat-fix-api/bin/setenv.sh`.
