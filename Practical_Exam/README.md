# RedHat-Linux-Labs

## Mid-Course Practical Exam - RHCSA Admin 1

### Task 1: Configure YUM/DNF Repositories (External & EPEL)

a- Install the extra packages repository (EPEL) from the official remote repository or your network source: `sudo dnf install -y epel-release`

b- Ensure the EPEL repository is enabled, and verify its functionality by listing available packages from it: `sudo dnf repolist enabled`  `sudo dnf list available --enablerepo=epel`

![Task 1 Output](../assets/Midterm/task1.png)

--------------------------------------------------------------------------

### Task 2: Linux Networking Configuration

a- Configure the primary network interface (`ens160`) to use a static IPv4 address (`192.168.10.50/24`), Gateway (`192.168.10.1`), and DNS Server (`8.8.8.8`): `sudo nmcli connection modify "ens160" ipv4.addresses 192.168.10.50/24 ipv4.gateway 192.168.10.1 ipv4.dns 8.8.8.8 ipv4.method manual`

b- Ensure the connection profile is active and the settings persist across system reboots: `sudo nmcli connection modify "ens160" connection.autoconnect yes`  `sudo nmcli connection up "ens160"`

![Task 2 Output](../assets/Midterm/task2.png)

--------------------------------------------------------------------------

### Task 3: User Account & Password Policy

a- Create a user account named `alies` with User ID `1326`: `sudo useradd -u 1326 alies`

b- Configure the local password policy so that all newly created user passwords expire after 20 days: `sudo sed -i 's/^PASS_MAX_DAYS.*/PASS_MAX_DAYS   20/' /etc/login.defs`

![Task 3 Output](../assets/Midterm/task3.png)

--------------------------------------------------------------------------

### Task 4: Configure Sudo Privileges

a- Create a group named `admin`: `sudo groupadd admin`

b- Configure sudo privileges for the group `admin` such that all members can run any administrative command without password prompt: `echo "%admin ALL=(ALL) NOPASSWD: ALL" | sudo tee /etc/sudoers.d/admin`  `sudo chmod 0440 /etc/sudoers.d/admin`

![Task 4 Output](../assets/Midterm/task4.png)

--------------------------------------------------------------------------

### Task 5: File Permissions & Access Control (UMASK)

a- Configure the default permissions for the user `natasha` so that all newly created files have `-r--r--r--` (`0444`) and newly created directories have `dr-xr-xr-x` (`0555`) permissions by default: `echo "umask 0222" | sudo tee -a /home/natasha/.bashrc /home/natasha/.bash_profile`

![Task 5 Output](../assets/Midterm/task5.png)

--------------------------------------------------------------------------

### Task 6: File Search & Text Extraction

a- Locate all files owned by user `sarah` across the system and copy them to `/root/find.user`: `sudo mkdir -p /root/find.user`  `sudo find / -user sarah -type f -exec cp -p {} /root/find.user/ \; 2>/dev/null`

b- Search for the string `home` inside `/etc/passwd` and save the matching lines to `/root/search.txt`: `sudo grep "home" /etc/passwd | sudo tee /root/search.txt`

![Task 6 Output](../assets/Midterm/task6.png)

--------------------------------------------------------------------------

### Task 7: Systemd Services Management

a- Install the `httpd` package from your configured repository: `sudo dnf install -y httpd`

b- Configure the `httpd` service to start automatically at system boot: `sudo systemctl enable --now httpd`

c- Verify that the service is currently running and active: `systemctl is-active httpd`  `systemctl is-enabled httpd`

![Task 7 Output](../assets/Midterm/task7.png)

--------------------------------------------------------------------------

### Task 8: User Environment & MOTD / Message of the Day

a- Configure the login profile for the user `alies` so that whenever `alies` logs into the system, the message `"Welcome to Advantage Pro"` is displayed on the terminal screen: `echo 'echo "Welcome to Advantage Pro"' | sudo tee -a /home/alies/.bash_profile`

![Task 8 Output](../assets/Midterm/task8.png)

--------------------------------------------------------------------------

### Task 9: Package Inspection & Local Installation

a- Download the `tree` package (without installing it) into the current directory using `dnf`: `dnf download tree`

b- Try to install the downloaded rpm package using `rpm` and observe the dependency error, then successfully install it using `dnf` with local resolution: `sudo rpm -ivh tree-*.rpm`  `sudo dnf install -y ./tree-*.rpm`

![Task 9 Output](../assets/Midterm/task9.png)
