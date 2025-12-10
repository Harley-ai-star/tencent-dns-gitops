terraform {
  required_providers {
    tencentcloud = {
      source  = "tencentcloudstack/tencentcloud"
      version = "~> 1.81.0"  # 2025 年最新版
    }
  }
}

provider "tencentcloud" {
  secret_id  = "AKIDfLo5FNPJD3VqxwmT2UnuqcCeuxmMisqa"
  secret_key = "fAD8qRtCKNF6oJdpnX6SedO0QdcPbifQ"
  region     = "ap-guangzhou"  # 广州地域，改成你的
}

resource "tencentcloud_dnspod_record" "www_a" {  # CNS 专用资源类型
  domain     = "devtunnel.ngnet.com.cn"  # 直接用域名，自动找 Zone ID
  sub_domain = "www"
  record_type = "A"
  record_line = "默认"
  value = "192.168.1.1"
  ttl  = 600
}
