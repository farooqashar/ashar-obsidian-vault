---
title: "Rclone syncs your files to cloud storage"
source: "https://rclone.org/"
author:
  - "[[Nick Craig-Wood]]"
published:
created: 2026-11-28
description: "Rclone syncs your files to cloud storage: Google Drive, S3, Swift, Dropbox, Google Cloud Storage, Azure, Box and many more."
tags:
  - "clippings"
  - "devops-practice"
---
- [About rclone](#about)
- [What can rclone do for you?](#what)
- [What features does rclone have?](#features)
- [What providers does rclone support?](#providers)
- [Download](https://rclone.org/downloads/)
- [Install](https://rclone.org/install/)

## About rclone

Rclone is a command-line program to manage files on cloud storage. It is a feature-rich alternative to cloud vendors' web storage interfaces. [Over 70 cloud storage products](#providers) support rclone including S3 object stores, business & consumer file storage services, as well as standard transfer protocols.

Rclone has powerful cloud equivalents to the unix commands rsync, cp, mv, mount, ls, ncdu, tree, rm, and cat. Rclone's familiar syntax includes shell pipeline support, and `--dry-run` protection. It is used at the command line, in scripts or via its [API](https://rclone.org/rc).

Users call rclone *"The Swiss army knife of cloud storage"*, and *"Technology indistinguishable from magic"*.

Rclone really looks after your data. It preserves timestamps and verifies checksums at all times. Transfers over limited bandwidth; intermittent connections, or subject to quota can be restarted, from the last good file transferred. You can [check](https://rclone.org/commands/rclone_check/) the integrity of your files. Where possible, rclone employs server-side transfers to minimise local bandwidth use and transfers from one provider to another without using local disk.

Virtual backends wrap local and cloud file systems to apply [encryption](https://rclone.org/crypt/), [compression](https://rclone.org/compress/), [chunking](https://rclone.org/chunker/), [hashing](https://rclone.org/hasher/) and [joining](https://rclone.org/union/).

Rclone [mounts](https://rclone.org/commands/rclone_mount/) any local, cloud or virtual filesystem as a disk on Windows, macOS, linux and FreeBSD, and also serves these over [SFTP](https://rclone.org/commands/rclone_serve_sftp/), [HTTP](https://rclone.org/commands/rclone_serve_http/), [WebDAV](https://rclone.org/commands/rclone_serve_webdav/), [FTP](https://rclone.org/commands/rclone_serve_ftp/) and [DLNA](https://rclone.org/commands/rclone_serve_dlna/).

Rclone is mature, open-source software originally inspired by rsync and written in [Go](https://golang.org/). The friendly support community is familiar with varied use cases. Official Ubuntu, Debian, Fedora, Brew and Chocolatey repos. include rclone. For the latest version [downloading from rclone.org](https://rclone.org/downloads/) is recommended.

Rclone is widely used on Linux, Windows and Mac. Third-party developers create innovative backup, restore, GUI and business process solutions using the rclone command line or API.

Rclone does the heavy lifting of communicating with cloud storage.

## What can rclone do for you?

Rclone helps you:

- Backup (and encrypt) files to cloud storage
- Restore (and decrypt) files from cloud storage
- Mirror cloud data to other cloud services or locally
- Migrate data to the cloud, or between cloud storage vendors
- Mount multiple, encrypted, cached or diverse cloud storage as a disk
- Analyse and account for data held on cloud storage using [lsf](https://rclone.org/commands/rclone_lsf/), [ljson](https://rclone.org/commands/rclone_lsjson/), [size](https://rclone.org/commands/rclone_size/), [ncdu](https://rclone.org/commands/rclone_ncdu/)
- [Union](https://rclone.org/union/) file systems together to present multiple local and/or cloud file systems as one

## Features

- Transfers
	- MD5, SHA1 hashes are checked at all times for file integrity
	- Timestamps are preserved on files
	- Operations can be restarted at any time
	- Can be to and from network, e.g. two different cloud providers
	- Can use multi-threaded downloads to local disk
- [Copy](https://rclone.org/commands/rclone_copy/) new or changed files to cloud storage
- [Sync](https://rclone.org/commands/rclone_sync/) (one way) to make a directory identical
- [Bisync](https://rclone.org/bisync/) (two way) to keep two directories in sync bidirectionally
- [Move](https://rclone.org/commands/rclone_move/) files to cloud storage deleting the local after verification
- [Check](https://rclone.org/commands/rclone_check/) hashes and for missing/extra files
- [Mount](https://rclone.org/commands/rclone_mount/) your cloud storage as a network disk
- [Serve](https://rclone.org/commands/rclone_serve/) local or remote files over [HTTP](https://rclone.org/commands/rclone_serve_http/) / [WebDav](https://rclone.org/commands/rclone_serve_webdav/) / [FTP](https://rclone.org/commands/rclone_serve_ftp/) / [SFTP](https://rclone.org/commands/rclone_serve_sftp/) / [DLNA](https://rclone.org/commands/rclone_serve_dlna/)
- Experimental [Web based GUI](https://rclone.org/gui/)

## Supported providers

(There are many others, built on standard protocols such as WebDAV or S3, that work out of the box.)

- 1Fichier [Home](https://1fichier.com/) [Config](https://rclone.org/fichier/)
- Akamai Netstorage [Home](https://www.akamai.com/us/en/products/media-delivery/netstorage.jsp) [Config](https://rclone.org/netstorage/)
- Alibaba Cloud (Aliyun) Object Storage System (OSS) [Home](https://www.alibabacloud.com/product/oss/) [Config](https://rclone.org/s3/#alibaba-oss)
- Amazon S3 [Home](https://aws.amazon.com/s3/) [Config](https://rclone.org/s3/)
- Autonomys Auto Drive [Home](https://ai3.storage/) [Config](https://rclone.org/s3/#autonomys)
- Bizfly Cloud Simple Storage [Home](https://bizflycloud.vn/) [Config](https://rclone.org/s3/#bizflycloud)
- Backblaze B2 [Home](https://www.backblaze.com/cloud-storage) [Config](https://rclone.org/b2/)
- Box [Home](https://www.box.com/) [Config](https://rclone.org/box/)
- Ceph [Home](http://ceph.com/) [Config](https://rclone.org/s3/#ceph)
- China Mobile Ecloud Elastic Object Storage (EOS) [Home](https://ecloud.10086.cn/home/product-introduction/eos/) [Config](https://rclone.org/s3/#china-mobile-ecloud-eos)
- Arvan Cloud Object Storage (AOS) [Home](https://www.arvancloud.ir/en/products/cloud-storage) [Config](https://rclone.org/s3/#arvan-cloud)
- Citrix ShareFile [Home](http://sharefile.com/) [Config](https://rclone.org/sharefile/)
- Clever Cloud Cellar [Home](https://www.clever.cloud/product/cellar-object-storage/) [Config](https://rclone.org/s3/#clever-cloud-cellar)
- Cloudflare R2 [Home](https://blog.cloudflare.com/r2-open-beta/) [Config](https://rclone.org/s3/#cloudflare-r2)
- Cloudinary [Home](https://cloudinary.com/) [Config](https://rclone.org/cloudinary/)
- Cubbit DS3 [Home](https://cubbit.io/ds3-cloud) [Config](https://rclone.org/s3/#Cubbit)
- DigitalOcean Spaces [Home](https://www.digitalocean.com/products/object-storage/) [Config](https://rclone.org/s3/#digitalocean-spaces)
- Digi Storage [Home](https://storage.rcs-rds.ro/) [Config](https://rclone.org/koofr/#digi-storage)
- dosya.dev [Home](https://dosya.dev/) [Config](https://rclone.org/dosya/)
- Dreamhost [Home](https://www.dreamhost.com/cloud/storage/) [Config](https://rclone.org/s3/#dreamhost)
- Drime [Home](https://www.drime.cloud/) [Config](https://rclone.org/drime/)
- Dropbox [Home](https://www.dropbox.com/) [Config](https://rclone.org/dropbox/)
- Enterprise File Fabric [Home](https://storagemadeeasy.com/about/) [Config](https://rclone.org/filefabric/)
- Exaba [Home](https://exaba.com/) [Config](https://rclone.org/s3/#exaba)
- Fastly Object Storage [Home](https://www.fastly.com/products/storage) [Config](https://rclone.org/s3/#fastly)
- Fastmail Files [Home](https://www.fastmail.com/) [Config](https://rclone.org/webdav/#fastmail-files)
- FileLu Cloud Storage [Home](https://filelu.com/) [Config](https://rclone.org/filelu/)
- FileLu S5 (S3-Compatible Object Storage) [Home](https://s5lu.com/) [Config](https://rclone.org/s3/#filelu-s5)
- Filen [Home](https://www.filen.io/) [Config](https://rclone.org/filen/)
- Files.com [Home](https://www.files.com/) [Config](https://rclone.org/filescom/)
- FlashBlade [Home](https://www.purestorage.com/products/unstructured-data-storage.html) [Config](https://rclone.org/s3/#pure-storage-flashblade)
- FTP [Home](https://en.wikipedia.org/wiki/File_Transfer_Protocol) [Config](https://rclone.org/ftp/)
- Gofile [Home](https://gofile.io/) [Config](https://rclone.org/gofile/)
- Google Cloud Storage [Home](https://cloud.google.com/storage/) [Config](https://rclone.org/googlecloudstorage/)
- Google Drive [Home](https://www.google.com/drive/) [Config](https://rclone.org/drive/)
- Google Photos [Home](https://www.google.com/photos/about/) [Config](https://rclone.org/googlephotos/)
- HDFS [Home](https://hadoop.apache.org/) [Config](https://rclone.org/hdfs/)
- Hetzner Object Storage [Home](https://www.hetzner.com/storage/object-storage/) [Config](https://rclone.org/s3/#hetzner)
- Hetzner Storage Box [Home](https://www.hetzner.com/storage/storage-box) [Config](https://rclone.org/sftp/#hetzner-storage-box)
- HiDrive [Home](https://www.strato.de/cloud-speicher/) [Config](https://rclone.org/hidrive/)
- Hitachi Content Platform (HCP) [Home](https://www.hitachivantara.com/en-us/products/storage/content-platform.html) [Config](https://rclone.org/s3/#hcp)
- HTTP [Home](https://en.wikipedia.org/wiki/Hypertext_Transfer_Protocol) [Config](https://rclone.org/http/)
- Huawei Drive [Home](https://cloud.huawei.com/) [Config](https://rclone.org/huaweidrive/)
- Huawei OBS [Home](https://www.huaweicloud.com/intl/en-us/product/obs.html) [Config](https://rclone.org/s3/#huawei-obs)
- iCloud Drive [Home](https://icloud.com/) [Config](https://rclone.org/iclouddrive/)
- ImageKit [Home](https://imagekit.io/) [Config](https://rclone.org/imagekit/)
- Internet Archive [Home](https://archive.org/) [Config](https://rclone.org/internetarchive/)
- Internxt [Home](https://internxt.com/) [Config](https://rclone.org/internxt/)
- Jottacloud [Home](https://www.jottacloud.com/en/) [Config](https://rclone.org/jottacloud/)
- IBM COS S3 [Home](http://www.ibm.com/cloud/object-storage) [Config](https://rclone.org/s3/#ibm-cos-s3)
- IDrive e2 [Home](https://www.idrive.com/e2/?refer=rclone) [Config](https://rclone.org/s3/#idrive-e2)
- Impossible Cloud [Home](https://www.impossiblecloud.com/) [Config](https://rclone.org/s3/#impossible-cloud)
- Infomaniak Swiss Backup (S3) [Home](https://www.infomaniak.com/en/swiss-backup/cloud-storage) [Config](https://rclone.org/s3/#infomaniak)
- Infomaniak Swiss Backup (Swift) [Home](https://www.infomaniak.com/en/swiss-backup/cloud-storage) [Config](https://rclone.org/swift)
- Intercolo Object Storage [Home](https://intercolo.de/object-storage) [Config](https://rclone.org/s3/#intercolo)
- IONOS Cloud [Home](https://cloud.ionos.com/storage/object-storage) [Config](https://rclone.org/s3/#ionos)
- kDrive [Home](https://www.infomaniak.com/en/ksuite/kdrive) [Config](https://rclone.org/kdrive/)
- Koofr [Home](https://koofr.eu/) [Config](https://rclone.org/koofr/)
- Leviia Object Storage [Home](https://www.leviia.com/object-storage) [Config](https://rclone.org/s3/#leviia)
- Liara Object Storage [Home](https://liara.ir/landing/object-storage) [Config](https://rclone.org/s3/#liara-cloud)
- Linkbox [Home](https://linkbox.to/) [Config](https://rclone.org/linkbox/)
- Linode Object Storage [Home](https://www.linode.com/products/object-storage/) [Config](https://rclone.org/s3/#linode)
- Magalu [Home](https://magalu.cloud/object-storage/) [Config](https://rclone.org/s3/#magalu)
- Mail.ru Cloud [Home](https://cloud.mail.ru/) [Config](https://rclone.org/mailru/)
- Memset Memstore [Home](https://www.memset.com/cloud/storage/) [Config](https://rclone.org/swift/)
- MEGA [Home](https://mega.nz/) [Config](https://rclone.org/mega/)
- MEGA S4 [Home](https://mega.io/objectstorage) [Config](https://rclone.org/s3/#mega)
- Memory [Home](https://rclone.org/memory/) [Config](https://rclone.org/memory/)
- Microsoft Azure Blob Storage [Home](https://azure.microsoft.com/en-us/services/storage/blobs/) [Config](https://rclone.org/azureblob/)
- Microsoft Azure Files Storage [Home](https://azure.microsoft.com/en-us/services/storage/files/) [Config](https://rclone.org/azurefiles/)
- Microsoft OneDrive [Home](https://onedrive.live.com/) [Config](https://rclone.org/onedrive/)
- Minio [Home](https://www.minio.io/) [Config](https://rclone.org/s3/#minio)
- Neon Object Storage [Home](https://neon.com/docs/storage/overview) [Config](https://rclone.org/s3/#neon)
- Nextcloud [Home](https://nextcloud.com/) [Config](https://rclone.org/webdav/#nextcloud)
- Blomp Cloud Storage [Home](https://rclone.org/swift/) [Config](https://rclone.org/swift/)
- OpenDrive [Home](https://www.opendrive.com/) [Config](https://rclone.org/opendrive/)
- OpenStack Swift [Home](https://docs.openstack.org/swift/latest/) [Config](https://rclone.org/swift/)
- Oracle Cloud Storage Swift [Home](https://docs.oracle.com/en-us/iaas/integration/doc/configure-object-storage.html) [Config](https://rclone.org/swift/)
- Oracle Object Storage [Home](https://www.oracle.com/cloud/storage/object-storage) [Config](https://rclone.org/oracleobjectstorage/)
- Outscale [Home](https://en.outscale.com/storage/outscale-object-storage/) [Config](https://rclone.org/s3/#outscale)
- OVHcloud Object Storage (Swift) [Home](https://www.ovhcloud.com/en/public-cloud/object-storage/) [Config](https://rclone.org/swift/)
- OVHcloud Object Storage (S3-compatible) [Home](https://www.ovhcloud.com/en/public-cloud/object-storage/) [Config](https://rclone.org/s3/#ovhcloud)
- ownCloud [Home](https://owncloud.org/) [Config](https://rclone.org/webdav/#owncloud)
- pCloud [Home](https://www.pcloud.com/) [Config](https://rclone.org/pcloud/)
- Petabox [Home](https://petabox.io/) [Config](https://rclone.org/s3/#petabox)
- PikPak [Home](https://mypikpak.com/) [Config](https://rclone.org/pikpak/)
- Pixeldrain [Home](https://pixeldrain.com/) [Config](https://rclone.org/pixeldrain/)
- premiumize.me [Home](https://premiumize.me/) [Config](https://rclone.org/premiumizeme/)
- put.io [Home](https://put.io/) [Config](https://rclone.org/putio/)
- Proton Drive [Home](https://proton.me/drive) [Config](https://rclone.org/protondrive/)
- QingStor [Home](https://www.qingcloud.com/products/storage) [Config](https://rclone.org/qingstor/)
- Qiniu Cloud Object Storage (Kodo) [Home](https://www.qiniu.com/en/products/kodo) [Config](https://rclone.org/s3/#qiniu)
- Quatrix by Maytech [Home](https://www.maytech.net/products/quatrix-business) [Config](https://rclone.org/quatrix/)
- Rabata Cloud Storage [Home](https://rabata.io/) [Config](https://rclone.org/s3/#Rabata)
- RackCorp Object Storage [Home](https://www.rackcorp.com/) [Config](https://rclone.org/s3/#RackCorp)
- Rackspace Cloud Files [Home](https://www.rackspace.com/cloud/files) [Config](https://rclone.org/swift/)
- Rclone Serve S3 [Home](https://rclone.org/commands/rclone_serve_s3/) [Config](https://rclone.org/s3/#rclone)
- RelAix.Storage [Home](https://www.relaix.net/) [Config](https://rclone.org/s3/#relaix)
- rsync.net [Home](https://rsync.net/products/rclone.html) [Config](https://rclone.org/sftp/#rsync-net)
- Scaleway [Home](https://www.scaleway.com/object-storage/) [Config](https://rclone.org/s3/#scaleway)
- Scality (RING / ARTESCA) [Home](https://www.scality.com/) [Config](https://rclone.org/s3/#scality)
- Seafile [Home](https://www.seafile.com/) [Config](https://rclone.org/seafile/)
- Seagate Lyve Cloud [Home](https://www.seagate.com/gb/en/services/cloud/storage/) [Config](https://rclone.org/s3/#lyve)
- SeaweedFS [Home](https://github.com/chrislusf/seaweedfs/) [Config](https://rclone.org/s3/#seaweedfs)
- Selectel [Home](https://selectel.ru/services/cloud/storage/) [Config](https://rclone.org/s3/#selectel)
- Servercore Object Storage [Home](https://servercore.com/services/object-storage/) [Config](https://rclone.org/s3/#servercore)
- SFTP [Home](https://en.wikipedia.org/wiki/SSH_File_Transfer_Protocol) [Config](https://rclone.org/sftp/)
- Shade [Home](https://shade.inc/) [Config](https://rclone.org/shade/)
- Sia [Home](https://sia.tech/) [Config](https://rclone.org/sia/)
- SMB / CIFS [Home](https://en.wikipedia.org/wiki/Server_Message_Block) [Config](https://rclone.org/smb/)
- Spectra Logic [Home](https://spectralogic.com/blackpearl-nearline-object-gateway/) [Config](https://rclone.org/s3/#spectralogic)
- Storj [Home](https://storj.io/) [Config](https://rclone.org/storj/)
- Synology [Home](https://c2.synology.com/en-global/object-storage/overview) [Config](https://rclone.org/s3/#synology-c2)
- SugarSync [Home](https://sugarsync.com/) [Config](https://rclone.org/sugarsync/)
- Tencent Cloud Object Storage (COS) [Home](https://intl.cloud.tencent.com/product/cos) [Config](https://rclone.org/s3/#tencent-cos)
- Uloz.to [Home](https://uloz.to/) [Config](https://rclone.org/ulozto/)
- US3 [Home](https://www.ucloud.cn/site/product/ufile.html) [Config](https://rclone.org/s3/#us3)
- Wasabi [Home](https://wasabi.com/) [Config](https://rclone.org/s3/#wasabi)
- WebDAV [Home](https://en.wikipedia.org/wiki/WebDAV) [Config](https://rclone.org/webdav/)
- Yandex Disk [Home](https://disk.yandex.com/) [Config](https://rclone.org/yandex/)
- Zadara Object Storage [Home](https://www.zadara.com/) [Config](https://rclone.org/s3/#zadara)
- Zero Services (ZERO-Z3) [Home](https://lp.zeroservices.eu/zero-z3/) [Config](https://rclone.org/s3/#zero-z3)
- Zoho WorkDrive [Home](https://www.zoho.com/workdrive/) [Config](https://rclone.org/zoho/)
- Zata [Home](https://zata.ai/) [Config](https://rclone.org/s3/#Zata)
- The local filesystem [Home](https://rclone.org/local/) [Config](https://rclone.org/local/)