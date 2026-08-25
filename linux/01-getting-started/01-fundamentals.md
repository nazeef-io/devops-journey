# Linux over windows

### Effectiviness

- **Free & open source**: Linux doesn't require expences lincencing fees, making it a cost effective choice for a companies.
- **Lower Maintenace Cost**: Linux is stable and require minimal maintenance, reducing operation expences.

### Performace & Effeciency
- **Better Resource Utilization**:Linux is light wieght and consume fewer system resources compare to windows.
- **High Scalability**: Linux can scale from small embedded systems to enterprise data centers without performace degradation.

### Security & Reliability
- **Less velnerable to Malware**: Linux has strong user privilege separation, making it more secure against viruses and Malware. 
- **Frequent and Transparent Updates**: Regular security patches ensuring system stability without require frequent reboots.
- **High Stability**: Linux can run for years without crashes, ensuring better uptime and reliability.





pwd                    # print working directory
ls -la /etc             # -l long listing, -a show hidden (dotfiles)
cd /var/log && ls        # navigate + list
tree -L 2 /etc          # visualize 2 levels deep (install: sudo apt install tree / sudo yum install tree)
file /etc/passwd        # identify file type
stat /etc/passwd        # detailed metadata: size, timestamps, inode