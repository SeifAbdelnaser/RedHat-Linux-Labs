# RedHat-Linux-Labs

## Lab 11 - Bash Control Flow & File Archiving

### Task 1: Conditions & Loops

1- Service Status Sweep: Create a script named `check_services.sh` that loops through a fixed list of service names (`sshd`, `firewalld`, `chronyd`) using a `for` loop. Inside the loop, use an `if` condition with `systemctl is-active --quiet` to print `"<service>: active"` if running or `"<service>: not active"` otherwise.

Script: [check_service.sh](scripts/check_service.sh)

![Task 1](../assets/Lab11/task1.png)

2- File Wait Check: Create a script named `wait_for_file.sh` that checks for `/tmp/ready.flag` every 1 second up to 5 times using a `while` loop. Use an `if` condition to print `"File detected"` and exit immediately if the file exists (`-f`), or print `"Attempt <n>: still waiting"` otherwise.

Script: [wait_for_file.sh](scripts/wait_for_file.sh)

![Task 2](../assets/Lab11/task2.png)

3- Log File Backup: Create a script named `backup_logs.sh` that loops over all log files inside `/var/log` (`for file in /var/log/*.log`) using a `for` loop. Inside the loop, use an `if` condition to check if the file is non-empty (`-s`): if it is non-empty, copy it into `/tmp/log_backup` and print `"Backed up: <file>"`; otherwise, print `"Skipped empty: <file>"`. (Create `/tmp/log_backup` at the start of the script using `mkdir -p`.)

Script: [backup_logs.sh](scripts/backup_logs.sh)

![Task 3](../assets/Lab11/task3.png)

-----------------------------------------------------------------------------------------------------------------------------------------

### Task 2: Archive, Inspect & Extract

1- Create & Compare Archives: Compress `/tmp/log_backup` into three separate archive files using gzip (`/tmp/backup.tar.gz`), bzip2 (`/tmp/backup.tar.bz2`), and xz (`/tmp/backup.tar.xz`), then inspect their sizes using `ls -lh`.

![Task 4](../assets/Lab11/task4.png)

2- Inspect Archive Contents: List the contents of `/tmp/backup.tar.gz` without extracting it.

![Task 5](../assets/Lab11/task5.png)

3- Extract to Another Path: Create a directory named `/tmp/restored_logs`, extract `/tmp/backup.tar.gz` into it using `-C`, and list `/tmp/restored_logs` using `ls -la` to verify the extracted files.

![Task 6](../assets/Lab11/task6.png)

