```bash
mkdir -p /opt/tomcat-erp/conf
cat <<'EOF' > /opt/tomcat-erp/conf/tomcat-users.xml
<tomcat-users>
  <role rolename="manager-script"/>
  <user username="deploy-erp" password="CHANGE_ME" roles="manager-script"/>
</tomcat-users>
EOF
chmod 0600 /opt/tomcat-erp/conf/tomcat-users.xml
```
