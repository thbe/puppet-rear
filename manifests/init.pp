# Class: rear
# ===========================
#
# This module install Relax and Recover (REAR) on the local node.
#
# Parameters
# ----------
#
# Document parameters here.
#
# * `output`
#   Backup method that is used
#   Default value is ISO
#
# * `output_url`
#   Backup target that is used for backup method
#   Default value is 'nfs://192.168.0.1/srv/rear'
#
# * `backup`
#   Backup method that is used
#   Default value is NETFS
#
# * `backup_url`
#   Backup target that is used for backup method
#   Default value is 'nfs://192.168.0.1/srv/rear'
#
# * `backup_schedule`
#   Backup frequency (daily, weekly or monthly)
#   Default value is none
#
# * `ssh_root_password`
#   Password that could be used to log into the recover live image as root
#   Default value is 'Recover!N0W'
#
# * `url_with_domain`
#   Rear use only hostname for backup directory, if set to true it will use the domain name as well
#   Default value is false
#
# Variables
# ----------
#
# No additonal variables are required for this module
#
# Examples
# --------
#
# @example
#    class { 'rear':
#      output_url => 'nfs://192.168.100.1/backup/rear',
#      backup_url => 'nfs://192.168.100.1/backup/rear',
#      backup_schedule => 'weekly'
#    }
#
# Authors
# -------
#
# Thomas Bendler <project@bendler-net.de>
#
# Copyright
# ---------
#
# Copyright 2016 Thomas Bendler, unless otherwise noted.
#
class rear (
  String $output            = $rear::params::output,
  String $output_url        = $rear::params::output_url,
  String $backup            = $rear::params::backup,
  String $backup_url        = $rear::params::backup_url,
  String $backup_schedule   = $rear::params::backup_schedule,
  String $ssh_root_password = $rear::params::ssh_root_password,
  Boolean $url_with_domain  = $rear::params::url_with_domain
) inherits rear::params {


  if $backup_schedule != 'none' {
    if $backup_schedule != 'daily' {
      if $backup_schedule != 'weekly' {
        if $backup_schedule != 'monthly' {
          $backup_schedule = $rear::params::backup_schedule
          warning('Not supported backup schedule, switch back to none!')
        }
      }
    }
  }

  # Start workflow
  if $rear::params::linux {
    class{ 'rear::install': }
    -> class{ 'rear::config': }
    ~> class{ 'rear::service': }
    -> Class['rear']
  }
  else {
    warning('The current operating system is not supported!')
  }
}
