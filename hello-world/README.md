# Azure Hello World Web Application

This project deploys a simple "Hello World" web application using Azure App Service with the Docker image `nginxdemos/hello` from DockerHub. The Terraform state is managed in an Azure Storage account.

It also sets up both an authentication record and a CNAME for the app in Cloudflare


## Project Structure

```
azure-hello-world
├── modules
│   └── webapp
│       ├── main.tf          # Main configuration for the Azure App Service
│       ├── variables.tf     # Input variables for the web app module
│       └── outputs.tf       # Outputs of the web app module
├── scripts
│   └── setup-terraform-backend.sh  # Script to create Azure Storage Account for Terraform state
├── main.tf                   # Root configuration file for the Terraform project
├── variables.tf              # Input variables for the root module
├── outputs.tf                # Outputs for the root module
├── providers.tf              # Azure provider configuration
├── backend.tf                # Backend configuration for Terraform state management
└── README.md                 # Documentation for the project
```

## Prerequisites

- Terraform installed on your local machine.
- An Azure account with sufficient permissions to create resources.

## Setup Instructions

1. **Clone the Repository**
   Clone this repository to your local machine.

2. **Run the Setup Script**
   Navigate to the `scripts` directory and run the setup script to create the Azure Storage Account for managing the Terraform state.

   ```bash
   cd scripts
   chmod +x setup-terraform-backend.sh
   ./setup-terraform-backend.sh
   ```

3. **Configure Variables**
   Update the `variables.tf` file in the root directory if you need to change any default values.

4. **Initialize Terraform**
   Navigate back to the root directory and initialize Terraform.

   ```bash
   cd ..
   terraform init
   ```

5. **Plan the Deployment**
   Run the following command to see the resources that will be created.

   ```bash
   terraform plan
   ```

6. **Apply the Configuration**
   Deploy the application by running:

   ```bash
   terraform apply
   ```

7. **Access the Application**
   After the deployment is complete, you can access the "Hello World" application using the URL provided in the output.

## Cleanup

To remove all resources created by Terraform, run:

```bash
terraform destroy
```

## License

This project is licensed under the MIT License.
