# Fix Tomcat Invalid Connector Port (helpdesk)

Tomcat for `helpdesk` fails to bind because `/opt/tomcat-fix-helpdesk/conf/server.xml` has `Connector port="0"`. Update it to **`port="8080"`**.
