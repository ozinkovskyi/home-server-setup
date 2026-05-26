# What I'd do differently if starting over

## 1. ZFS, not ext4

I chose ext4 + manual snapshots. Migrating to ZFS would be a multi-day project now (need to evacuate the server's data). ZFS would have given:
- Cheap snapshots
- Easier rollback after a bad container update
- Built-in send/receive for incremental remote backups

If you're setting up new: ZFS. The complexity surface is real but it's worth it for a long-lived homelab.

## 2. Single tailscale subnet router, not direct connections per service

I started with each service exposed at `service.tailnet`. Worked, but cleaning up DNS got annoying. Subnet router would have meant one tailscale node serves all internal services via local DNS — easier to maintain.

Not retrofitting because the current setup works and DNS isn't actively painful.

## 3. Don't host email

Tried for a month. Removed. Hosting your own email at home means:
- Static IPv4 + reverse DNS setup
- Spam filter maintenance
- SPF/DKIM/DMARC configuration
- Inbox deliverability constantly threatened by being on a residential IP

Just use Fastmail / Proton / etc. The $5/month is worth not maintaining this.

## 4. Backup BEFORE first service

I added backup configuration late — after I had a month of Vaultwarden + Paperless data. If I'd done backup first, I would have caught the first restore failure (turns out I'd mis-typed the B2 path) before there was data to lose.

Sequence: bootstrap host → tailscale → backup pipeline + restore drill → THEN services.

## 5. Document state changes as PRs

Each big change to the homelab is a commit on this repo. But initially I made changes interactively, then back-filled the docker-compose change days later. That gap is where things break — someone (me-in-the-future) follows the docs from git and the system disagrees.

Now: docs and config change together, in the same commit, and I verify by following the new docs on a clean VM at least once per quarter.

## 6. Stop adding services

This is the hardest one. The self-hosting subreddit has 500+ services I could add. Almost all are tempting. Almost none would deliver real value.

My current rule: a new service must replace something I already pay for, OR solve a real frustration I've had ≥ 3 times. "Looks cool" no longer makes the cut.
