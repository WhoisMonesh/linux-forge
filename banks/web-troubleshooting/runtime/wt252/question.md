# Fix Tomcat Invalid Connector Port (catalog)

Tomcat for `catalog` fails to bind because `/opt/tomcat-fix-catalog/conf/server.xml` has `Connector port="0"`. Update it to **`port="8080"`**.
