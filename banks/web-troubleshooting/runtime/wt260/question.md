# Fix Tomcat Invalid Connector Port (data)

Tomcat for `data` fails to bind because `/opt/tomcat-fix-data/conf/server.xml` has `Connector port="0"`. Update it to **`port="8080"`**.
