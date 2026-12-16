# custom profile for sonic switches
#
# example alias hash in hieradata (this is not merged):
# profile::network::sonic::aliases:
#  'll': 'ls -l --color=auto'
#  'puppet': 'puppet agent -t'
#
class profile::network::sonic(
  Boolean $enable_scripts = false,
  Boolean $manage_aliases = false,
  Hash $aliases = {}
) {

  # enable custom sonic script to take down and up endpoint ports etc
  if $enable_scripts {
    include ::network::config_db::scripts
  }

  if $manage_aliases {
    file { '/etc/profile.d/sonic_aliases.sh':
      ensure  => file,
      owner   => 'root',
      group   => 'root',
      mode    => '0644',
      content => template("${module_name}/network/bash_sonic_aliases.erb"),
    }
  }
}
