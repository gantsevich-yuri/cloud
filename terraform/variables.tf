variable "cloud_id" {
  type = string
}
variable "folder_id" {
  type = string
}
variable "token" {
  type = string
}
variable "zone" {
  type    = string
  default = "ru-central1-e"
}
variable "bucket_name" {
  type    = string
  default = "gantsevich-24122026"
}
locals {
  image_url = "https://storage.yandexcloud.net/${yandex_storage_bucket.images.bucket}/${yandex_storage_object.image.key}"
}