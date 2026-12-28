# Fix Tomcat Insufficient 64m Heap OOM (export)

Tomcat for `export` crashes with **`java.lang.OutOfMemoryError: Java heap space`**. Raise `-Xmx64m` to **`-Xmx1024m`** in `/opt/tomcat-fix-export/bin/setenv.sh`.
