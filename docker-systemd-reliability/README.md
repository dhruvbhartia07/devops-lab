# docker-systemd-reliability

This experiment tries to answer a simple question:

> If Docker packages the app and systemd keeps it running is that enough?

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

I have attached the Dockerfile with the code, so you can build from scratch if dont want to use existing setup.

### Start the experiment

```bash
chmod 744 setup.sh
./setup.sh up
```

This will:

* create a systemd service
* run the container
* ensure it restarts on failure

Note: The script uses a pre-built image for demo, if you have custom image, you can use as below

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
* After few attempts it will crash and auto restart.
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

(Linked write-up: <add-blog-link-here>)

---

## Notes

* Safe to run multiple times
* `down` cleans everything created by `up`
