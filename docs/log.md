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

## 2026-12-30: Kept my email private in Git commits

- **Decision:** Use GitHub's `noreply` address for commits.
- **Other options:** Turn off GitHub's email protection, or make my email public.
- **Why:** GitHub blocked my first push (error GH007) because the commit contained my private email and the repo is public. I set the `noreply` address, amended the commit and pushed again.
- **Downside I'm accepting:** I need to set this address on any other computer I use, or the push could be blocked again.

## 2026-12-30: SSH instead of HTTPS for GitHub

- **Decision:** Connect to GitHub with an SSH key.
- **Other options:** HTTPS, signed in through the GitHub CLI.
- **Why:** I already had an SSH key on my GitHub account, and I prefer it for pushing.
- **Downside I'm accepting:** I have to keep the private key safe and set up a key on each computer I use.