# Fix Tomcat Insufficient 64m Heap OOM (data)

Tomcat for `data` crashes with **`java.lang.OutOfMemoryError: Java heap space`**. Raise `-Xmx64m` to **`-Xmx1024m`** in `/opt/tomcat-fix-data/bin/setenv.sh`.
