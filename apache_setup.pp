# Puppet manifest to install Apache web server

class apache_setup {
  package { 'apache2':
    ensure => installed,
    name   => $facts['os']['family'] ? {
      'RedHat' => 'httpd',
      'Debian' => 'apache2',
      default  => 'apache2',
    },
  }

  service { 'apache2':
    ensure  => running,
    name    => $facts['os']['family'] ? {
      'RedHat' => 'httpd',
      'Debian' => 'apache2',
      default  => 'apache2',
    },
    enable  => true,
    require => Package['apache2'],
  }

  # Basic configuration file
  file { '/etc/apache2/apache2.conf':
    ensure  => file,
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    content => "# Managed by Puppet\nIncludeOptional /etc/apache2/conf-available/*.conf\n",
    require => Package['apache2'],
    notify  => Service['apache2'],
  }
}

# Apply the class
include apache_setup