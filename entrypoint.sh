#!/bin/bash

# Inicia o serviço SSH
service ssh start

# Garante que a pasta de mail existe
if [ ! -d /var/mail ]; then
    mkdir -p /var/mail
fi

# Cria o arquivo de email para o novo usuário 'dome-scout'
if [ ! -f /var/mail/dome-scout ]; then
    touch /var/mail/dome-scout
    chown dome-scout:dome-scout /var/mail/dome-scout
    chmod 600 /var/mail/dome-scout
fi

# Mantém o container rodando
tail -f /dev/null
