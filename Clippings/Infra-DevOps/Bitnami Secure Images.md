---
title: "Bitnami Secure Images"
source: "https://bitnami.com/"
author:
published:
created: 2026-11-28
description: "Confidence, control and visibility of your software supply chain security with production-ready open source software delivered continuously in hardened images"
tags:
  - "clippings"
  - "containers"
  - "devops-practice"
---
## Bitnami Secure Images at-a-glance

![](https://bitnami.com/documents/20322638/20344926/container.svg/1f0c4707-02c0-2e7f-b7f2-899bdfb80d3f?version=1.0&t=1751540708717)

Access thousands of hardened, minimal CVE images of 350+ open source applications for Kubernetes and VMs

![](https://bitnami.com/documents/20322638/20344926/defense-secure.svg/c8d7112a-056e-47c0-577b-f5a7606671b3?version=1.0&t=1751540776571)

Stay more secure and compliant with continuously built images updated within hours of upstream patches

![](https://bitnami.com/documents/20322638/20344926/response-and-remediation.svg/2c4e7082-1341-e8a9-7eb0-2f13328b87de?version=1.0&t=1751540914552)

Triage security vulnerabilities faster, with transparency into CVE risks using industry standard Vulnerability Exploitability Exchange (VEX)

![](https://bitnami.com/documents/20322638/20344926/fixed-function-device-lockdown.svg/a650b251-9893-94d1-c940-24f38ba771b1?version=1.0&t=1751540896417)

Comprehensive software bill of materials, SLSA 3 supply chain attestation signatures, anti-virus scans, reports through API for integration with existing enterprise security tools

![](https://bitnami.com/documents/20322638/20344926/app-design.svg/51243a85-a79f-8df5-3027-f74ce00f4621?version=1.0&t=1751540851031)

Support for building customized images

![](https://bitnami.com/documents/20322638/20344926/security-shield.svg/471adb52-8069-83f1-34fc-30c68b1b612c?version=1.0&t=1751540872220)

Minimal attack surface OS Base (Photon) that is easy to extend using industry standard package format

<table><thead><tr><th rowspan="2">Application</th><th colspan="8">Bitnami Secure Images</th></tr><tr><th>Size AMD (MBs)</th><th>Package Count</th><th>Average CVE Count</th><th>KEV Reports</th><th>VEX Statements</th><th>CVE Scan Results</th><th>Software Bill of Materials</th><th>FIPS, STIG, FedRAMP</th></tr></thead><tbody><tr><td>.NET</td><td>68.22</td><td>36</td><td>0</td><td></td><td></td><td></td><td></td><td></td></tr><tr><td>Java</td><td>101.57</td><td>48</td><td>0</td><td></td><td></td><td></td><td></td><td></td></tr><tr><td>MariaDB</td><td>18.84</td><td>29</td><td>0</td><td></td><td></td><td></td><td></td><td></td></tr><tr><td>Node.js</td><td>48.99</td><td>30</td><td>0</td><td></td><td></td><td></td><td></td><td></td></tr><tr><td>Python</td><td>20.03</td><td>46</td><td>0</td><td></td><td></td><td></td><td></td><td></td></tr><tr><td>Ruby</td><td>28.71</td><td>321</td><td>0</td><td></td><td></td><td></td><td></td><td></td></tr></tbody></table>

*Table showing examples of popular Bitnami applications and associated size, package counts, average CVE counts, and included features and support for security and compliance standards.*

## Frequently Asked Questions

Developers can access a portion of Bitnami Secure Images for non-production use cases. Free images are only available in the latest tag. See our Dockerhub for a list of what’s free. For access to all the images/applications in the catalog, along with many other benefits, you can purchase Bitnami Secure Images. Bitnami Secure Images allows you to use open source software application components in mission-critical projects and production environments in a secure, sustainable and compliant manner.

Applications from Bitnami Secure Images are platform-agnostic and can be deployed on any OCI-compliant Kubernetes environments, on any OCI-compliant container runtime and as VMs on VMware infrastructure. We test the applications in our catalog across all major Kubernetes platforms including Tanzu Kubernetes Grid Integrated, Google Kubernetes Engine, Amazon Elastic Container Service, Azure Kubernetes Service and Red Hat OpenShift, so that you can confidently deploy them on any platform of your choice.

[View our verification matrix](https://docs.vmware.com/en/VMware-Tanzu-Application-Catalog/services/main/GUID-concepts-index.html#verification-matrix)

All container images, Helm charts and virtual machines available in the catalog are continuously verified to ensure they include the latest dependencies and minimal CVEs. New versions are only released after they meet specific conditions. This ensures that only relevant updates are delivered to customer registries.

**Container images**  
A new container is triggered as long it fulfills any of the following cases:

- A fix for a critical CVE is detected in the OS package
- An upstream update in the main component of the container is detected
- There are changes in the configuration scripts such as feature improvements or bug fixes
- Every 30 days if a new version of the container was not released within that period

**Helm charts**  
A new Helm chart is triggered as long as it fulfills any of the following cases:

- A new Helm chart is released in Bitnami Secure Images
- A new feature or fix for an existing application is merged to the catalog
- A new version of the main container is triggered that fixes a critical CVE
- Indirectly when there is an upstream update in the main container
- Every 30 days if a new version of the chart was not released within that period

**Virtual machines**  
A new VM is triggered as long it fulfills any of the following cases:

- An upstream update in the main component of the VM is detected
- A critical security fix is available
- Every 30 days if a new version of the application was not released within that period

Bitnami Secure Images implements the following policies:

- Bitnami Secure Images triggers a release of a new Helm chart when a new version of the main server or application is detected. For example, if the system automatically detects a new version of MariaDB, the Bitnami Secure Images pipeline automatically releases a new container with that version and also releases the corresponding Helm chart if it passes all tests. That way, Bitnami Secure Images ensures that the application version released is always the latest stable one and has the latest security fixes.
- Bitnami Secure Images triggers a release of a new chart when a package that includes a fix for a CVE from the distribution in any of the containers that it includes is detected. The system scans all our containers and releases new images daily with the latest available system packages. Once the pipeline detects there is a new package that fixes a CVE, our team triggers the release of a new Helm chart to point to the latest container images.
- The Bitnami Secure Images team monitors different CVE feeds—such as Heartbleed or Shellshock—to fix the most critical issues as soon as possible. Once a critical issue is detected in any of the catalog charts included in Bitnami Secure Images, a new solution is released. Bitnami Secure Images provides updates in less than 48 business hours.

[Contact us](https://go-vmware.broadcom.com/contact-us) to purchase Bitnami Secure Images today!

## Software supply chain security pioneers for highly regulated industries

Since 2007, Bitnami has revolutionized open-source software deployment, providing prepackaged application stacks that simplify application development and delivery.

Bitnami is trusted by millions of developers. With more than 500 million monthly docker pulls, Bitnami has positioned itself as a mature and reliable partner. Its extensive catalog, robust security practices and continuous innovation set it apart in the software supply chain security industry. Bitnami's enduring commitment to excellence ensures developers can build with confidence, supported by a proven industry pioneer.

![](https://bitnami.com/documents/20322638/0/bitnami-timeline.svg/a3e0e468-9346-9cef-f017-0f262ffde3ee?version=1.0&t=1751541912893)