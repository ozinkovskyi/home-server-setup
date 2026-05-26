# Initial setup

## Hardware unboxing → working server

Tested on Ubuntu Server 24.04 LTS.

### 1. Install Ubuntu

USB stick install, encrypted root partition. SSH only — no GUI.

### 2. Tailscale

Join the tailnet first; from then on you can SSH from anywhere.

```bash
sudo tailscale up
```

### 3. Disable SSH on public interface

After tailscale is working:

```
# /etc/ssh/sshd_config
ListenAddress 100.x.x.x  # your tailscale IP
```

Now SSH only works inside the tailnet. Zero public attack surface.

### 4. Run install script

```bash
git clone https://github.com/ozinkovskyi/home-server-setup.git ~/homelab
cd ~/homelab
sudo ./scripts/install-prereqs.sh
```

### 5. Copy env file examples

```bash
cp envs/immich.env.example envs/immich.env
cp envs/paperless.env.example envs/paperless.env
cp envs/grafana.env.example envs/grafana.env
# Edit each to set real passwords
```

### 6. Start everything

```bash
docker compose up -d
```

Services start, but you'll need to do per-service first-run setup (create admin users, etc.) — each service's docs cover this.

### 7. Configure backup

```bash
sudo mkdir -p /etc/homelab
sudo cp envs/backup.env.example /etc/homelab/backup.env
# Edit /etc/homelab/backup.env with B2 credentials + restic password

restic init  # initialize the B2 repository
sudo crontab -e
# Add: 0 3 * * * /home/me/homelab/scripts/backup.sh >> /var/log/homelab-backup.log 2>&1
```

### 8. Monitor

Open Grafana at `http://grafana.tailnet:8006`, import the Node Exporter + cAdvisor dashboards (IDs 1860 and 14282).

## Time budget

A fresh setup takes about 4 hours: 1h OS install + tailscale, 1h docker-compose + first-boot service setup, 1h backup configuration + first restore drill, 1h "fix the things that broke".

If it's taking longer than that, you're customizing — that's fine, but be honest with yourself about whether the customization is delivering value vs. scratching an itch.
