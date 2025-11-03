# Chef Recipe to Configure Firewall Rules
#
# This recipe configures firewall rules using the iptables or ufw resources
# depending on the platform.

# Recipe: firewall_config

# For Ubuntu/Debian systems using ufw
case node['platform_family']
when 'debian'
  # Enable ufw
  execute 'enable-ufw' do
    command 'ufw --force enable'
    not_if 'ufw status | grep -q "Status: active"'
    action :run
  end

  # Allow SSH
  execute 'allow-ssh' do
    command 'ufw allow ssh'
    not_if 'ufw status | grep -q "22/tcp.*ALLOW"'
    action :run
  end

  # Allow HTTP
  execute 'allow-http' do
    command 'ufw allow http'
    not_if 'ufw status | grep -q "80/tcp.*ALLOW"'
    action :run
  end

  # Allow HTTPS
  execute 'allow-https' do
    command 'ufw allow https'
    not_if 'ufw status | grep -q "443/tcp.*ALLOW"'
    action :run
  end

  # Deny all other incoming connections by default
  execute 'deny-incoming' do
    command 'ufw default deny incoming'
    action :run
  end

  # Allow all outgoing connections by default
  execute 'allow-outgoing' do
    command 'ufw default allow outgoing'
    action :run
  end

when 'rhel', 'fedora'
  # For RHEL/CentOS/Fedora systems using iptables
  %w[iptables ip6tables].each do |table|
    # Enable and start iptables service
    service table do
      action [:enable, :start]
    end

    # Allow SSH
    execute "allow-ssh-#{table}" do
      command "iptables -A INPUT -p tcp --dport 22 -j ACCEPT"
      not_if "iptables -C INPUT -p tcp --dport 22 -j ACCEPT 2>/dev/null || exit 0"
      action :run
    end

    # Allow HTTP
    execute "allow-http-#{table}" do
      command "iptables -A INPUT -p tcp --dport 80 -j ACCEPT"
      not_if "iptables -C INPUT -p tcp --dport 80 -j ACCEPT 2>/dev/null || exit 0"
      action :run
    end

    # Allow HTTPS
    execute "allow-https-#{table}" do
      command "iptables -A INPUT -p tcp --dport 443 -j ACCEPT"
      not_if "iptables -C INPUT -p tcp --dport 443 -j ACCEPT 2>/dev/null || exit 0"
      action :run
    end

    # Allow loopback traffic
    execute "allow-loopback-#{table}" do
      command "iptables -A INPUT -i lo -j ACCEPT"
      not_if "iptables -C INPUT -i lo -j ACCEPT 2>/dev/null || exit 0"
      action :run
    end

    # Allow established connections
    execute "allow-established-#{table}" do
      command "iptables -A INPUT -m state --state ESTABLISHED,RELATED -j ACCEPT"
      not_if "iptables -C INPUT -m state --state ESTABLISHED,RELATED -j ACCEPT 2>/dev/null || exit 0"
      action :run
    end
  end
end

# Log completion
log 'Firewall rules configured successfully' do
  level :info
end