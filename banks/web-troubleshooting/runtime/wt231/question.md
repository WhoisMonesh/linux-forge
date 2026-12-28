# Fix Apache SSL Disabled Flag (forms)

HTTPS fails on `forms.internal` because **`SSLEngine off`** is set in `/etc/apache2/sites-enabled/fixssl-forms.conf`. Change it to **`SSLEngine on`**.
