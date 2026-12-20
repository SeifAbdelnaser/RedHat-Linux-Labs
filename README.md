# Red Hat Enterprise Linux Labs — RHCSA-level practice

Hands-on Red Hat Enterprise Linux labs I worked through on a RHEL 10 virtual machine. Each lab records the commands I ran and the output I got, in the order I ran them.

## What is in here

| Lab | Topic | What it demonstrates |
|---|---|---|
| 04 | Users and groups | Creating, renaming and modifying users and groups; UID/GID assignment; primary vs supplementary membership; verifying against /etc/passwd and /etc/group |
| 05 | Passwords and permissions | Password aging and account expiry with chage; shared-directory ownership; symbolic vs octal permissions; testing access as another user |
| 06 | Services and packages | dnf installs, the full systemctl lifecycle, a real port-80 conflict between nginx and httpd, service masking, and journalctl to find the cause |
| 07 | Processes and SSH | Job control and process signals (SIGSTOP, SIGCONT, SIGKILL); key-based SSH login for a new local user |
| 08 | Networking and repos | Interface and gateway discovery, a static IP with nmtui, DNS configuration, a hand-written repo file, and installing from a single repo |
| 09 | Scheduling, tuning, firewall | at and cron jobs; tuned profiles; opening and closing firewalld, with proof from a second machine |
| 10 | Bash scripting | Variables, conditional execution, functions, argument guards, and a small set of system-information scripts |
| 11 | Bash control flow | for and while loops with conditionals, log backup per file, and archive creation compared across compression formats |

## The three I would point at first

**Diagnosing a port conflict (Lab 06).** httpd would not start because nginx already held port 80. The lab keeps the failure, the journalctl output that names the cause, and the failover.

**Firewall before and after (Lab 09).** Opening http on firewalld, proving it from a second machine, closing it again, and proving it is blocked.

**Loops and archives (Lab 11).** A for loop over services, a while loop waiting for a file to appear, and tar with gzip, bzip2 and xz compared by size.

## Environment

- RHEL 10 guest on VMware Workstation, reached over SSH from the host
- ens160 on a host-only 192.168.111.0/24 network: DHCP first, static .22 from Lab 08 onward
- GNOME Terminal, bash, nano

## Notes

- Labs 01–03 covered installation, filesystem layout and basic navigation, and are not documented here.

## More of my work

[Cloud-Native Infrastructure on Microsoft Azure](https://github.com/SeifAbdelnaser/Cloud-Native-Infrastructure-on-Microsoft-Azure-Final-Graduation-Project) - Windows Server 2022 and Ubuntu Server on Azure with Active Directory, Nginx reverse proxy, Docker, Samba file services and automated backups.

## License

MIT
