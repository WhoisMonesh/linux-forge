# Fix Tomcat Insufficient 64m Heap OOM (cms)

Tomcat for `cms` crashes with **`java.lang.OutOfMemoryError: Java heap space`**. Raise `-Xmx64m` to **`-Xmx1024m`** in `/opt/tomcat-fix-cms/bin/setenv.sh`.
