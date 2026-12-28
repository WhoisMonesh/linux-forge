# Fix Tomcat Invalid Connector Port (crm)

Tomcat for `crm` fails to bind because `/opt/tomcat-fix-crm/conf/server.xml` has `Connector port="0"`. Update it to **`port="8080"`**.
