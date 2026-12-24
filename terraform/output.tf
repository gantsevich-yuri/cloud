output "image_url" {
  value = local.image_url
}

output "nlb_ip" {
  value = one(flatten([
    for l in yandex_lb_network_load_balancer.lamp.listener :
    [for a in l.external_address_spec : a.address]
  ]))
}