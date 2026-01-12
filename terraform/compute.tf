# resource "yandex_compute_instance_group" "app_group" {
#   scale_policy {
#     auto_scale {
#       min_zone_size = 2
#       max_zone_size = 5
#     }
#   }
# }