# Usamos o caminho completo do docker.io para o Podman reconhecer
FROM docker.io/parrotsec/core:latest

# 1. Atualizar e instalar pacotes
RUN apt-get update && apt-get install -y \
    openssh-server \
    iproute2 \
    net-tools \
    nano     vim \
    sudo \
    man-db

# 2. Configurar SSH
RUN mkdir -p /var/run/sshd
RUN sed -i 's/#PermitRootLogin prohibit-password/PermitRootLogin yes/' /etc/ssh/sshd_config

# 3. Criar usuario htd-student com shell Bash
RUN useradd -m -s /bin/bash htd-student && \
    echo "htd-student:HTD_@cademy_stdnt!" | chpasswd

# 4. Garantir diretorio de email
RUN mkdir -p /var/mail

# 5. Copiar script e dar permissao
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

# 6. Expor porta e definir entrada
EXPOSE 22
ENTRYPOINT ["/entrypoint.sh"]
