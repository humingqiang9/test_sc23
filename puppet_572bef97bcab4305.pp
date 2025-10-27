# Puppet manifest to install Apache web server
class apache_install {
  package { 'apache2':
    ensure => installed,
    name   => $facts['os']['family'] ? {
      'RedHat' => 'httpd',
      'Debian' => 'apache2',
      default  => 'apache2',
    },
  }

  service { 'apache2':
    ensure    => running,
    name      => $facts['os']['family'] ? {
      'RedHat' => 'httpd',
      'Debian' => 'apache2',
      default  => 'apache2',
    },
    enable    => true,
    subscribe => Package['apache2'],
  }

  # Ensure the default site is enabled (for Debian-based systems)
  exec { 'enable_apache_site':
    command     => '/usr/sbin/a2ensite default',
    onlyif      => '/bin/test -f /etc/apache2/sites-available/000-default.conf',
    subscribe   => Package['apache2'],
    notify      => Service['apache2'],
    require     => Package['apache2'],
  }
}

# Apply the class
include apache_install