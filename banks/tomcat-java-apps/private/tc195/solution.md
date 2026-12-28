```bash
mkdir -p /opt/tomcat-checkout/conf
cat <<'EOF' > /opt/tomcat-checkout/conf/tomcat-users.xml
<tomcat-users>
  <role rolename="manager-script"/>
  <user username="deploy-checkout" password="CHANGE_ME" roles="manager-script"/>
</tomcat-users>
EOF
chmod 0600 /opt/tomcat-checkout/conf/tomcat-users.xml
```
