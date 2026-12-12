resource "unifi_firewall_group" "this" {
  for_each = var.firewall_groups

  name    = each.value.name
  type    = each.value.type
  members = each.value.members
}
