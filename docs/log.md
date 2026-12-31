# Project log

## 2026-12-30: Chose the workout platform project

- **Decision:** Build and run a self-hosted workout tracker (wger) on AWS.
- **Other options:** Old School RuneScape projects, such as a Grand Exchange price tracker.
- **Why:** It's a DevOps project that matches my interest in fitness. The price tracker relied on the OSRS Wiki's API, which I understand is already getting heavy traffic from AI-built plugins, and I didn't want to add to that.
- **Downside I'm accepting:** I didn't create wger itself. My work is the infrastructure, automation and documentation around it.

## 2026-12-30: No Kubernetes in version 1

- **Decision:** Run wger with Docker Compose on one Linux server.
- **Other options:** Kubernetes.
- **Why:** Learning Kubernetes doesn't fit in my timeframe.
- **Downside I'm accepting:** I won't get Kubernetes experience from this version, and some job postings ask for it.

## 2026-12-30: Six weeks instead of four

- **Decision:** Plan for six weeks at about 2.5 hours a day.
- **Other options:** The original four-week plan.
- **Why:** The four-week plan didn't set aside time to learn tools that are new to me, like Ansible, Caddy and OIDC.
- **Downside I'm accepting:** It takes two more weeks to finish.

## 2026-12-30: Day 1 setup
- **Did:** Set up WSL, Docker, Terraform, Ansible and the AWS CLI. Took down my old AWS project.
- **What broke:** Docker Desktop had no WSL integration setting.
- **Fix:** Updated Docker Desktop, then `docker run hello-world` worked in Ubuntu.