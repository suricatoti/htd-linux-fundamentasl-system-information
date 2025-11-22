FROM docker.io/parrotsec/core:latest

# 1. Instalar pacotes
RUN apt-get update && apt-get install -y \
    openssh-server iproute2 net-tools nano vim sudo man-db gcc

# 2. Configurar SSH
RUN mkdir -p /var/run/sshd
RUN sed -i 's/#PermitRootLogin prohibit-password/PermitRootLogin yes/' /etc/ssh/sshd_config

# 3. Criar usuário "dome-scout" com a nova senha
# Usuário: dome-scout
# Senha:   Oper@tion_Sh3ll!
RUN useradd -m -s /bin/bash dome-scout && \
    echo "dome-scout:Oper@tion_Sh3ll!" | chpasswd

# 4. Garantir diretório de mail
RUN mkdir -p /var/mail

# --- TRUQUE 1: Falsificar a Versão do Kernel (CORRIGIDO) ---
# O comando uname é renomeado
RUN mv /bin/uname /bin/uname_original
RUN echo '#!/bin/bash' > /bin/uname && \
    echo 'if [ "$1" == "-r" ]; then' >> /bin/uname && \
    echo '    echo "4.15.0"' >> /bin/uname && \
    echo '    exit 0' >> /bin/uname && \
    echo 'else' >> /bin/uname && \
    echo '    /bin/uname_original "$@"' >> /bin/uname && \
    echo 'fi' >> /bin/uname
RUN chmod +x /bin/uname
# -----------------------------------------------------------

# 5. Copiar script
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

EXPOSE 22
ENTRYPOINT ["/entrypoint.sh"]
