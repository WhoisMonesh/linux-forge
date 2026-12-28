# Fix Tomcat Insufficient 64m Heap OOM (identity)

Tomcat for `identity` crashes with **`java.lang.OutOfMemoryError: Java heap space`**. Raise `-Xmx64m` to **`-Xmx1024m`** in `/opt/tomcat-fix-identity/bin/setenv.sh`.
