# RedHat-Linux-Labs

## Lab 10 - Bash Scripting Essentials

Task 1: Basic Shell Scripts

1- System Snapshot: Create a script named sys_snapshot.sh that prints the current date and time, the current logged-in user, and the system uptime on separate lines:

Script: [sys_snapshot.sh](scripts/sys_snapshot.sh)

![Task 1 Output](../assets/Lab10/task1.png)


2- Disk & Memory Check: Create a script named resources.sh that displays human-readable disk usage for / and current memory usage:

Script: [resources.sh](scripts/resources.sh)

![Task 2 Output](../assets/Lab10/task2.png)

3- Log File Setup: Create a script named init_lab.sh that creates a directory named lab_output in the current path and writes "Lab started" into lab_output/status.txt:

Script: [init_lab.sh](scripts/init_lab.sh)

![Task 3 Output](../assets/Lab10/task3.png)

----------------------------------------------------------------------------------------------------------------------------------------------

Task 2: Conditional Execution (&& and ||)

1- Directory Creation Check: Write a command or short script that tries to create a directory called /tmp/test_dir, prints "Directory ready" if it succeeds, or prints "Failed to create directory" if it fails:

Script: [creation_check.sh](scripts/creation_check.sh)

![Task 4 Output](../assets/Lab10/task4.png)

2- File Access Test: Write a one-line command sequence that checks if /etc/hosts can be listed with ls -l /etc/hosts, prints "Hosts file is accessible" on success, and prints "Hosts file is missing or inaccessible" on failure:

Script: [Access_test.sh](scripts/Access_test.sh)

![Task 5 Output](../assets/Lab10/task5.png)

3- Command Availability Check: Write a command sequence that checks if systemctl is available (which systemctl), prints "systemd is present" if found, or prints "systemd not found" if not found:

Script: [Availability-check.sh](scripts/Availability-check.sh)

![Task 6 Output](../assets/Lab10/task6.png)

----------------------------------------------------------------------------------------------------------------------------------------------
Task 3: Variables & Functions

1- User Info Summary: Create a script named user_info.sh that stores the current user ($USER), hostname ($(hostname)), and working directory ($(pwd)) in variables, then prints a clear summary using those variables:

Script: [user_info.sh](scripts/user_info.sh)

![Task 7 Output](../assets/Lab10/task7.png)

2- File Backup Function: Write a script with a function named backup_file that accepts one argument (a file path). If the argument is provided, copy the file to /tmp with .bak appended to its name; if no argument is given, print a clear error message explaining how to run the script:

Script: [backup_file.sh](scripts/backup_file.sh)

![Task 8 Output](../assets/Lab10/task8.png)

3- Service Health Check: Write a script containing a function named check_service that takes a service name as an argument, checks its active status with systemctl is-active --quiet "$1", and uses && and || to print whether the service is active or inactive/failed:

Script: [health_check.sh](scripts/health_check.sh)

![Task 9 Output](../assets/Lab10/task9.png)
