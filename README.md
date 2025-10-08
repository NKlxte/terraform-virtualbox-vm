# 🖥️ Terraform + VirtualBox + Vagrant — Ubuntu Bionic64 VM
Ce projet montre comment déployer une machine virtuelle **Ubuntu 18.04 (bionic64)** localement à l’aide de **Terraform** et **Vagrant**, avec **VirtualBox** comme hyperviseur.

## 🚀 Objectif
Automatiser la création d’une VM Ubuntu via Terraform ou Vagrant, pour expérimenter l’infrastructure as code (IaC) en local.

## 🧩 Prérequis
Avant de commencer, assurez-vous d’avoir installé les outils suivants :
| Outil | Version minimale | Vérification |
|-------|------------------|---------------|
| [VirtualBox](https://www.virtualbox.org/wiki/Downloads) | 6.1+ | `virtualbox --help` |
| [Vagrant](https://developer.hashicorp.com/vagrant/downloads) | 2.3+ | `vagrant -v` |
| [Terraform](https://developer.hashicorp.com/terraform/downloads) | 1.3+ | `terraform -v` |
| Git | — | `git --version` |

## 🏗️ Structure du projet

terraform-virtualbox-vm/
├── main.tf                  # Configuration Terraform pour la VM
├── Vagrantfile              # Configuration Vagrant pour la même VM
├── .gitignore               # Fichiers ignorés par Git
└── ubuntu-bionic-18.04-cloudimg-console.log

## ⚙️ Déploiement avec Vagrant

1️⃣ Initialiser la VM

```bash
vagrant up

2️⃣ Se connecter à la VM
```bash
vagrant halt    # stoppe la VM
vagrant destroy # supprime la VM

☁️ Déploiement avec Terraform

1️⃣ Initialiser Terraform
```bash
terraform init

2️⃣ Vérifier le plan d’exécution
```bash
terraform plan

3️⃣ Appliquer la configuration
```bash
terraform Apply

💡 Tapez yes quand Terraform demande confirmation.

4️⃣ Détruire la VM
```bash
terraform destroy

🧠 Notes

L’image utilisée est Ubuntu/Bionic64, compatible VirtualBox.

Si vous rencontrez une erreur de téléchargement, assurez-vous que l’image .box est bien présente localement ou accessible via Vagrant Cloud.

Vous pouvez modifier la taille mémoire, CPU ou le nom de la VM dans main.tf ou Vagrantfile.

🔧 Dépannage

Erreur : unsupported scheme file
➡️ Terraform ne peut pas lire le fichier .box directement depuis le disque. Utilisez un serveur local ou préférez Vagrant.

Erreur : hostname should only contain letters...
➡️ Le nom d’hôte dans le Vagrantfile doit commencer par une lettre ou un chiffre :

```ruby
config.vm.hostname = "ubuntu-vm"

Erreur : exit status 2 lors du déploiement Terraform
➡️ Le fichier .box est probablement corrompu. Téléchargez-le de nouveau :

```bash
vagrant box add ubuntu/bionic64




✨ Auteur

👤 NKlxte
📦 https://github.com/NKlxte/terraform-virtualbox-vm

📜 Licence
Projet open-source sous licence MIT.
