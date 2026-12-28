# Fix Tomcat Invalid Connector Port (files)

Tomcat for `files` fails to bind because `/opt/tomcat-fix-files/conf/server.xml` has `Connector port="0"`. Update it to **`port="8080"`**.
