# __generated__ by Terraform
# Please review these resources and move them into your main configuration files.

# __generated__ by Terraform from "6820c7e9f818911bf3e0bd827158c8265d7b3a9a97d00ad760fbe47d38189400"
resource "docker_container" "legacy-two" {
  attach                                      = null
  cgroup_parent                               = null
  cgroupns_mode                               = null
  command                                     = ["nginx", "-g", "daemon off;"]
  container_read_refresh_timeout_milliseconds = null
  cpu_period                                  = null
  cpu_quota                                   = null
  cpu_set                                     = null
  cpu_shares                                  = 0
  cpus                                        = null
  destroy_grace_seconds                       = null
  dns                                         = []
  dns_opts                                    = []
  dns_search                                  = []
  domainname                                  = null
  entrypoint                                  = ["/docker-entrypoint.sh"]
  gpus                                        = null
  group_add                                   = []
  hostname                                    = "6820c7e9f818"
  image                                       = "nginx:latest"
  init                                        = false
  ipc_mode                                    = "private"
  log_driver                                  = "local"
  log_opts                                    = {}
  logs                                        = null
  max_retry_count                             = 0
  memory                                      = 0
  memory_reservation                          = 0
  memory_swap                                 = 0
  must_run                                    = null
  name                                        = "legacy-two"
  network_mode                                = "bridge"
  pid_mode                                    = null
  privileged                                  = false
  publish_all_ports                           = false
  read_only                                   = false
  remove_volumes                              = null
  restart                                     = "no"
  rm                                          = false
  runtime                                     = "runc"
  security_opts                               = []
  shm_size                                    = 64
  start                                       = null
  stdin_open                                  = false
  stop_signal                                 = "SIGQUIT"
  stop_timeout                                = 0
  storage_opts                                = {}
  sysctls                                     = {}
  tmpfs                                       = {}
  tty                                         = false
  user                                        = null
  userns_mode                                 = null
  wait                                        = null
  wait_timeout                                = null
  working_dir                                 = null
  ports {
    external = 8082
    internal = 80
    ip       = "0.0.0.0"
    protocol = "tcp"
  }
  ports {
    external = 8082
    internal = 80
    ip       = "::"
    protocol = "tcp"
  }
   lifecycle {
    ignore_changes = [env]
  }
}
