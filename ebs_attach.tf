resource "aws_volume_attachment" "DemoProdVolumeAttch" {
  count       = var.env == "Dev" ? 1 : 3
  device_name = "/dev/sdh"
  volume_id   = element(aws_ebs_volume.DemoProdVolume.*.id, count.index)
  instance_id = element(aws_instance.DemoProdPublicInstance.*.id, count.index)
}
