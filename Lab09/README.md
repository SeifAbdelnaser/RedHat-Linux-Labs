## Lab 09 - Job Scheduling, Tuned, and Firewalld

### Task 1: The `at` Command

1- Schedule a one-time job to run 3 minutes from now that appends date to `/tmp/q1.log`, then remove that scheduled job before it runs:
`at now + 3 minutes`  `date >> /tmp/q1.log` 

2- Schedule a one-time job to run today at 22:00 that appends uptime to `/tmp/q2.log`:
 `at 22:00`  `uptime >> /tmp/q2.log`

![Task 1 Output](../assets/Lab09/task1.png)

-----------------------------------------------------------------------------------------------------------------

### Task 2: The `cron` Job

1- Schedule a cron job to run every 5 minutes that appends date to `/tmp/q3.log`:
 `crontab -e`   ` */5 * * * * date >> /tmp/q3.log`

2- Schedule a cron job to run every day at 09:30 AM that appends uptime to `/tmp/q4.log`
`crontab -e`   `30 9 * * * uptime >> /tmp/q4.log`

3- Schedule a cron job to run at 14:00 every Monday and Friday that appends whoami to `/tmp/q5.log`
`crontab -e`    `0 14 * * 1,5 whoami >> /tmp/q5.log`

![Task 2 Output](../assets/Lab09/task2.png)

------------------------------------------------------------------------------------------------

### Task 3: `tuned` Service

1- Check if the tuned service is active and enabled on the system, and display the currently active tuning profile: `systemctl status tuned` and `tuned-adm active`

2- List all available tuned profiles on the system, view the system's recommended profile, and apply that recommended profile:
 `tuned-adm list` and `tuned-adm recommend`

![Task 3 Output](../assets/Lab09/task3.png)

---------------------------------------------------------------------------------------------------------

### Task 4: `firewalld` Service

1- Install the Apache web server package (`httpd`):
 `sudo dnf install -y httpd`

2- Create a file at `/var/www/html/index.html` containing the text: `Default Web Server Lab`
`sudo vi /var/www/html/index.html`

![Task 4 Output](../assets/Lab09/task4.png)

3- Start and enable the `httpd` service to run on boot:
 `systemctl enable --now httpd`

4- Check the current default zone in `firewalld`:
 `sudo firewall-cmd --get-default-zone`

5- List the services and ports currently allowed in the default zone:
 `sudo firewall-cmd --list-all`

![Task 5 Output](../assets/Lab09/task5.png)

6- Open a web browser on a different machine and try to access `http://<YOUR_SERVER_IP>`. Observe whether the page loads or is blocked.


7- Permanently add the `http` service to the default zone:
 `sudo firewall-cmd --permanent --add-service=http --zone=public`

8- Reload the firewall to apply the new rule:
 `sudo firewall-cmd --reload`

9- Verify that `http` appears in the active allowed services list of the default zone:
 `sudo firewall-cmd --list-all`

![Task 6 Output](../assets/Lab09/task6.png)

10- Refresh the web browser on the different machine and verify that the page loads and displays: `Default Web Server Lab`

![Task 7 Output](../assets/Lab09/task7.png)

11- Permanently remove the `http` service from the default zone:
 `sudo firewall-cmd --permanent --remove-service=http --zone=public`

![Task 8 Output](../assets/Lab09/task8.png)

12- Reload the firewall and verify from the other machine that access to `http://<YOUR_SERVER_IP>` is blocked again:
 `sudo firewall-cmd --reload`

![Task 9 Output](../assets/Lab09/task9.png)


