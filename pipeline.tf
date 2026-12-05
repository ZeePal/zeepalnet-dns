data "google_client_config" "config" {}

module "pipeline" {
  source = "../terraform-google-cloudbuild-verify-gpg"

  source_build_template = yamldecode(file("cloudbuild.yaml"))
  verify_state_bucket   = "${data.google_client_config.config.project}-cloudbuild-verify-state"

  github = {
    owner = "ZeePal"
    name  = "zeepalnet-dns"
    push = {
      branch = "^master$"
    }
  }
}
