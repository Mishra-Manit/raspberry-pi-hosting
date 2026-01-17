# Raspberry Pi Hosting for Scribe Backend

my render bill for hosting scribe was $25 a month. with a raspberry pi, its $0 :)

runs the scribe backend on my raspberry pi using systemd services. two services: web server (uvicorn) and celery worker for async tasks.

## first time setup

ssh into your pi and run these:

```bash
# install stuff
sudo apt update && sudo apt install -y python3 python3-venv redis-server git

# clone the repo
cd ~
git clone <your-repo-url> scribe-backend
cd scribe-backend

# setup python
python3 -m venv venv
source venv/bin/activate
pip install -r requirements.txt

# add your .env file
nano .env  # paste your env vars

# copy service files
sudo cp scribe-web.service /etc/systemd/system/
sudo cp scribe-worker.service /etc/systemd/system/

# enable and start
sudo systemctl daemon-reload
sudo systemctl enable scribe-web scribe-worker
sudo systemctl start scribe-web scribe-worker
```

## deploying updates

just run the deploy script:

```bash
./deploy.sh
```

this stops services, pulls latest code, installs deps, and restarts everything.

## useful commands

```bash
# check status
sudo systemctl status scribe-web scribe-worker

# view logs
sudo journalctl -u scribe-web -f
sudo journalctl -u scribe-worker -f

# restart manually
sudo systemctl restart scribe-web scribe-worker
```