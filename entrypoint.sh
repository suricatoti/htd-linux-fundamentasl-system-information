#!/bin/bash

# Inicia o serviço SSH
service ssh start

# Cria o arquivo de email para a Questão 3
if [ ! -f /var/mail/htd-student ]; then
    touch /var/mail/htd-student
    chown htd-student:htd-student /var/mail/htd-student
    chmod 600 /var/mail/htd-student
fi

# Mantém o container rodando
tail -f /dev/null
