# docker-systemd-reliability

This experiment tries to answer a simple question:

> If Docker packages the app and systemd keeps it running.. is that enough?

---

## What this does

* Runs an unstable containerized Node.js app
* Uses systemd to keep it running
* Lets you observe behavior when the app crashes

---

## Prerequisites

* Docker installed
* systemd-based system (Linux VM / local machine)

---

## Usage

The repo also includes a Dockerfile, so you can build the image yourself if you don't want to use the pre-built one.

### Start the experiment

```bash
curl -O https://raw.githubusercontent.com/dhruvbhartia07/devops-lab/refs/heads/main/docker-systemd-reliability/setup.sh
chmod +x setup.sh
./setup.sh up
```

This will:

* create a systemd service
* run the container
* ensure it restarts on failure

Note: The script uses a pre-built image by default.
You can pass a custom image:

```bash
./setup.sh up <image-name>
```

Eg:
```bash
./setup.sh up nginx:latest
```

---

### Stop and clean up

```bash
./setup.sh down
```

This will:

* stop and disable the service
* remove the container
* clean up systemd config

---

## What to observe

* Access the app on: http://localhost:3000
* After a few attempts, the app will crash and auto-restart.
* Check logs:

```bash
journalctl -u node-app-container -f
```

Watch how systemd handles restarts.

---

## Why this exists

This experiment is part of understanding:

> Where Docker + systemd works well
> and where it starts to fall short

(Linked write-up: [I used to think Docker + systemd was enough](https://blog.dhruvbhartia.com/i-used-to-think-docker-systemd-was-enough))

---

## Notes

* Safe to run multiple times
* `down` cleans everything created by `up`
