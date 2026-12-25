# Registra cada login interativo no syslog da VM.
# Instalado em /etc/profile.d, é carregado pelo shell de login do usuário.
# Consulta: sudo grep quemlogou /var/log/syslog
logger -t quemlogou "Usuário $(id -un) fez login"
