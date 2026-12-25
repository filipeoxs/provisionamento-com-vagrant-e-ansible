# Provisionamento com Vagrant e Ansible

Laboratórios de infraestrutura em máquinas virtuais Ubuntu 20.04, criados com Vagrant e provisionados com Shell e Ansible.

> Ambiente de estudo. Não use em produção: há senhas de exemplo no código e as VMs ficam visíveis na rede local.

## Laboratórios

| Pasta | O que provisiona | IP |
|---|---|---|
| `ansible/` | Nó de controle com Ansible, inventário e playbooks | 192.168.1.100 |
| `zabbix/` | Zabbix 6.4 com MySQL e Apache | 192.168.1.3 |
| `matomo/` | Matomo com Apache, PHP 7.4 e MySQL | 192.168.1.2 |
| `nginx/` | Nginx por role do Ansible, mais script de registro de login | 192.168.1.4 |
| `docker/` | VM base, sem Docker instalado | 192.168.1.5 |
| `apache/` | VM base, sem Apache instalado | 192.168.1.6 |
| `jenkis/` | VM base, sem Jenkins instalado | 192.168.1.1 |

## Requisitos

- [Vagrant](https://developer.hashicorp.com/vagrant/install)
- [VirtualBox](https://www.virtualbox.org/wiki/Downloads)
- Rede local `192.168.1.0/24`, ou ajuste o IP no `Vagrantfile`

## Como usar

```bash
git clone https://github.com/filipeoxs/provisionamento-com-vagrant-e-ansible.git
cd provisionamento-com-vagrant-e-ansible/zabbix
vagrant up
```

| Comando | Uso |
|---|---|
| `vagrant ssh` | Acessar a VM |
| `vagrant provision` | Aplicar de novo o provisionamento |
| `vagrant reload` | Reiniciar após mudar o `Vagrantfile` |
| `vagrant destroy` | Remover a VM |

Para testar a comunicação a partir do nó de controle:

```bash
ansible -i /etc/ansible/hosts all -u vagrant -k -m ping
```

## Limitações conhecidas

- `nginx/`: o script de login roda em laço contínuo e impede o `vagrant up` de terminar.
- `matomo/`: o provisionamento tem um erro de digitação (`sudp`) e os comandos do MySQL usam `-p`, que pede senha.
- `jenkis/`: usa `192.168.1.1`, que costuma ser o endereço do roteador.
- `ansible/playbooks/`: os playbooks de Zabbix e de cópia de chaves são rascunhos.

## Licença

Veja [LICENSE](LICENSE).
