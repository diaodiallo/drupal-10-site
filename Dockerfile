FROM drupal:10

# Installer SSH
RUN apt update && apt install -y openssh-server && mkdir /var/run/sshd

# Configurer SSH pour permettre le login
RUN echo "PermitRootLogin yes" >> /etc/ssh/sshd_config
RUN echo "PasswordAuthentication yes" >> /etc/ssh/sshd_config

# Créer un utilisateur SSH
RUN useradd -m -s /bin/bash docker && echo "docker:docker" | chpasswd

# Exposer le port SSH
EXPOSE 22

# Démarrer SSH en arrière-plan et Apache en premier plan
CMD service ssh start && apache2-foreground
