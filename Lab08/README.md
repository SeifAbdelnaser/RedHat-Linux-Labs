# RedHat-Linux-Labs

## Lab 08 - Network Configuration and Package Management

### Section 1: Network Configuration

1- Find active interface and default gateway: `ip a`

![Task 1 Output](../assets/Lab08/task1.png)

2- Open nmtui and create a new profile named "network-lab": `nmtui`

3- Configure static IP ending in `.22/24` 

4- Set DNS server to `8.8.8.8`.

![Task 2 Output](../assets/Lab08/task2.png)

5- Activate the "network-lab" connection via the nmtui menu.

![Task 3 Output](../assets/Lab08/task3.png)

6- Verify new IP address from the command line: `ip addr show ens160`

![Task 4 Output](../assets/Lab08/task4.png)

-----------------------------------------------------------------------------------------

### Section 2: Package Management (Manual Repository)

1- Create the repository file: `sudo nano /etc/yum.repos.d/epel.repo`

2- Manually add EPEL 10 repository configuration:
`[epel]
name=EPEL 10 Repository
baseurl=https://dl.fedoraproject.org/pub/epel/10/Everything/x86_64/
enabled=1
gpgcheck=0`


3- Ensure the repository is enabled and GPG check is disabled. 


![Task 5 Output](../assets/Lab08/task5.png)


4- Install the 7zip package while disabling all other repositories during the installation process.
`sudo dnf install --disablerepo="*" --enablerepo="epel" 7zip -y`

![Task 6 Output](../assets/Lab08/task6.png)

5- Verify the installation by running the 7zz command.`7z --help` `7z` 

![Task 7 Output](../assets/Lab08/task7.png)

------------------------------------------------------------------------------------------------------------------------
