# Fix Tomcat Insufficient 64m Heap OOM (docs)

Tomcat for `docs` crashes with **`java.lang.OutOfMemoryError: Java heap space`**. Raise `-Xmx64m` to **`-Xmx1024m`** in `/opt/tomcat-fix-docs/bin/setenv.sh`.
