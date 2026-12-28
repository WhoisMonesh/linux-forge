# Fix Tomcat Insufficient 64m Heap OOM (blog)

Tomcat for `blog` crashes with **`java.lang.OutOfMemoryError: Java heap space`**. Raise `-Xmx64m` to **`-Xmx1024m`** in `/opt/tomcat-fix-blog/bin/setenv.sh`.
