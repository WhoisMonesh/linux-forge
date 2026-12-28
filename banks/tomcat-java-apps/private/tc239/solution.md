```bash
mkdir -p /opt/tomcat-orders/conf
cat <<'EOF' > /opt/tomcat-orders/conf/tomcat-users.xml
<tomcat-users>
  <role rolename="manager-script"/>
  <user username="deploy-orders" password="CHANGE_ME" roles="manager-script"/>
</tomcat-users>
EOF
chmod 0600 /opt/tomcat-orders/conf/tomcat-users.xml
```
