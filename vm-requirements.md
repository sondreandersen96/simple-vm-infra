
Vurder å ikke kjøre root.


`sudo apt update`

- Git:
  - `sudo apt install git-all`

- SSH:
  - `ssh-keygen -t ed25519 -C "your_email@example.com"`
  - start ssh agent: `eval "$(ssh-agent -s)"`
  - add key: `ssh-add ~/.ssh/id_ed25519`

- Docker:
  - Install docker engine: https://docs.docker.com/engine/install/ubuntu/#install-using-the-repository
  - Install the Docker Compose plugin: https://docs.docker.com/compose/install/linux/

- Stop Apache webserver (if ubuntu system)
  - `sudo systemctl stop apache2` --- Stop the server
  - `sudo apt-get purge -y apache2*` --- Uninstall the Apache2 server

- Create folder for letsencrypt:
  - `mkdir -p letsencrypt`: https://doc.traefik.io/traefik/expose/docker/#generate-certificates-with-lets-encrypt

- Må opprette `.env` fil med passord til postgres: `DB_PASSWORD=`

- Java JDK
  - `sudo apt install openjdk-21-jdk`



