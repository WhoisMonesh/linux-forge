# Tomcat JVM Heap & G1GC Tuning (1024m) for mail

Create executable `/opt/tomcat-mail/bin/setenv.sh` configuring `-Xms1024m -Xmx1024m -XX:+UseG1GC`.
