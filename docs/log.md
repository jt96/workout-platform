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

## 2026-12-30: Chose wger as the app

- **Decision:** Run wger, an open-source workout tracker, instead of writing my own app.
- **Other options:** Build a small workout app myself.
- **Why:** I want to spend my time on infrastructure, not app code. wger has a web server, database, cache and background jobs, so it's realistic to deploy, back up and monitor. It also fits my interest in fitness.
- **Downside I'm accepting:** I depend on code I didn't write, so I need to learn how it fits together and keep up with its updates.

## 2026-12-30: What each wger container does

- **nginx:** The front door. Takes requests from the browser, passes them to the app, and serves images and styling.
- **web:** The wger app itself. Handles logins, workouts and pages.
- **db:** Postgres, the database. Stores my workouts permanently.
- **cache:** Redis. Keeps often-used data in memory so the app is faster.
- **celery:** Runs slower jobs in the background.

**Saving a workout:** browser → nginx → web → db

**Where to look first when something breaks:**

- Page won't load at all: nginx
- Page loads with an error: web
- Workouts missing or not saving: db

## 2026-12-30: Day 1 finished

- **Did:** Set up my tools, published the repo, and ran wger locally with a routine and a weight entry saved.
- **What broke:** Docker Desktop had no WSL integration setting, and GitHub blocked my first push over a private email.
- **Fix:** Updated Docker Desktop, and switched to GitHub's `noreply` address.
- **Next:** Restart wger and confirm my data is still there.

## 2026-12-30: Two AWS accounts instead of four

- **Decision:** Use a management account and one workload account that holds both dev and prod.
- **Other options:** Four accounts: management, security, dev and prod.
- **Why:** Account setup was my biggest time risk. I'd rather spend that time on restores, monitoring and break-fix drills, which matter more for support and operations roles.
- **Downside I'm accepting:** Dev and prod are less isolated, so a mistake in one could affect the other.

## 2026-12-31: Run prod only when I need it

- **Decision:** Keep the prod server off and turn it on for demos.
- **Other options:** Leave it on all the time.
- **Why:** It cuts the cost from about $40 to about $12 a month, and nobody else depends on the site.
- **Downside I'm accepting:** There's no always-on link to share, and I'll have less real uptime and monitoring data.

## 2026-12-31: Found where wger stores its data

- **Did:** Restarted wger and confirmed my routine and weight were still there.
- **Found:** The database is in the `wger-local_postgres-data` volume.
- **Learned:** Containers are replaced on restart, but volumes stay. `docker compose down -v` would delete them.
- **For week 5:** Back up `postgres-data` and `media`. The rest can be recreated.

## 2026-12-31: Read through wger's Docker Compose setup

- **Learned:** Only nginx is open to the outside. The database is reachable only by the other containers.
- **Learned:** `web` waits until `db` and `cache` pass their health checks before starting.
- **Learned:** The setup is split across files. `docker-compose.yml` includes `services/postgres.yaml`, `redis.yaml` and `powersync.yaml`.
- **Why it matters:** If wger won't start, check the health of `db` and `cache` first.

## 2027-01-01: State bucket made by hand, in the management account

- **Decision:** Create the Terraform state bucket in the console, in my `nebulops` account.
- **Other options:** Have Terraform create it and then move its own state in, or put it in the workload account.
- **Why:** It's a one-time setup, and keeping state out of the workload account protects it if something goes wrong there.
- **Downside I'm accepting:** The bucket isn't in code, so I need to write down its settings to recreate it.
- **Settings:** `us-east-1`, versioning on, public access blocked, default encryption.

## 2027-01-01: First Terraform apply

- **Did:** Connected Terraform to my S3 state bucket, then created, changed and destroyed a test parameter.
- **What broke:** I renamed the resource's label instead of its `name`. Terraform deleted and created at the same time and failed with `ParameterAlreadyExists`.
- **Fix:** Destroyed it and corrected the label and `name`. I didn't use `overwrite`, because it would have hidden the cause.
- **Learned:** The label is Terraform's nickname, and `name` is what AWS sees. Changing either one can destroy a resource, so I need to read every plan for destroys.

## 2027-01-01: Day 3 finished, week 1 done

- **Did:** Set up remote Terraform state, merged my first pull request, and deactivated a year-old admin access key.
- **Checked:** `aws sts get-caller-identity` still works with the key off, so I'm using temporary credentials.
- **To do by Jan 8:** Delete the old key in IAM and remove it from `~/.aws/credentials`.
- **Next:** Create the `workout-platform` account and set up guardrails.