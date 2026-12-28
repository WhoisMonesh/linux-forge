# Fix Apache Invalid Directive Syntax (chat)

`apachectl configtest` fails on `/etc/apache2/sites-enabled/fixsyn-chat.conf` due to invalid directive **`BROKEN_DIRECTIVE on`**. Replace it with **`ServerSignature Off`**.
