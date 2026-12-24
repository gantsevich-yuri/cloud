resource "yandex_iam_service_account" "ig" {
  name = "ig-sa"
}

resource "yandex_resourcemanager_folder_iam_member" "ig" {
  for_each = toset([
    "compute.editor",
    "vpc.user",
    "vpc.publicAdmin",
    "load-balancer.editor"
  ])

  folder_id = var.folder_id
  role      = each.value
  member    = "serviceAccount:${yandex_iam_service_account.ig.id}"
}