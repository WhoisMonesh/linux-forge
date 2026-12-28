# Fix Tomcat Invalid Connector Port (flags)

Tomcat for `flags` fails to bind because `/opt/tomcat-fix-flags/conf/server.xml` has `Connector port="0"`. Update it to **`port="8080"`**.
