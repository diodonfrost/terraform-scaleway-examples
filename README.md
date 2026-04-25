## Terraform introduction

Terraform is a tool for building, changing, and versioning infrastructure safely and efficiently. Terraform can manage existing and popular service providers as well as custom in-house solutions.


## Terraform versions

Each stack pins:
*   `required_version = ">= 1.0"`
*   `scaleway/scaleway ~> 2.0`

Terraform 1.x and OpenTofu both work.


## Scaleway authentification
The Scaleway provider needs to be configured with credentials before it can be used. The recommended way is to export environment variables — that keeps secrets out of the Terraform files:

```
export SCW_ACCESS_KEY="<your-access-key>"
export SCW_SECRET_KEY="<your-secret-key>"
export SCW_DEFAULT_PROJECT_ID="<your-project-id>"
export SCW_DEFAULT_ORGANIZATION_ID="<your-organization-id>"
export SCW_DEFAULT_REGION="fr-par"
export SCW_DEFAULT_ZONE="fr-par-1"
```

Alternatively, declare a `provider "scaleway"` block, but **do not commit credentials**:

```
provider "scaleway" {
  access_key      = "secret"
  secret_key      = "secret"
  project_id      = "<project-id>"
  organization_id = "<organization-id>"
  region          = "fr-par"
  zone            = "fr-par-1"
}
```

## Getting Started

Before terraform apply you must download provider plugin:

```
terraform init
```

Display plan before apply manifest
```
terraform plan
```

Apply manifest
```
terraform apply
```

Destroy stack
```
terraform destroy
```

## Documentation
[https://registry.terraform.io/providers/scaleway/scaleway/latest/docs](https://registry.terraform.io/providers/scaleway/scaleway/latest/docs)

[https://github.com/scaleway/terraform-provider-scaleway](https://github.com/scaleway/terraform-provider-scaleway)
