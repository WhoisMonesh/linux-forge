# Fix Tomcat Invalid Connector Port (erp)

Tomcat for `erp` fails to bind because `/opt/tomcat-fix-erp/conf/server.xml` has `Connector port="0"`. Update it to **`port="8080"`**.
