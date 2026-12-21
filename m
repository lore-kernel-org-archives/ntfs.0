Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797811788;
	b=eg9Cm1aEo7gCm3caohTpVWxENojeg41xpAcLOvkt5GrOmcFXXLMqPl4+Wexu6agD0nzV
	 uV/fq5dU/cR37cbFSQh/ZUFkCD1D3WvHadr3Y7VK5dafHcYEaDnd4jBK66D+jTAqoekWA
	 V1MTn7B/EJVO00sl5sPwZWQYEpPSQd+lnZdu8O9r77QKx58gCelgHxm5Y+b8lF7GYglkr
	 c7PFRhBV5GHDVEaRAQm+HkpvYj/64C380KbS5NUbMc6JgIBlfNKec5B4PjnRfoVUF/Qh2
	 VTxkzzP40u41nuR9enDYDn5wRfLkPY+of1mdPc/01QlhhExPF4/h5ltvr2JOTgi8m0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797811788;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/KRQkKpi915K95PYNnqvKWGpYTTBJn3AvXf/qycHqYg=;
	b=LzAYCDj8et5b7VU8Xi1REHYg4M41Ti8RO1Ab3d+4f787qDTcW7TmulFLVS7NLk9snRY2
	 udQTrDjQqQ9rKA531EKJEVmuKHfmuQjsH2HSb0/T/GZU3h5eYD1fF9tNlQ3i17d4AVE9d
	 KYtpCxtKYfvI7fYlKDKAHbFMdH/5j1nY8hKB1DFG77PHMXgxF8ZXh8so4Uiti6dNPZ0NV
	 B9yVoFmk6s4SUOyqWuu5+YIsy/dFuchMZ9beaE7vfDgr0dYsNvZ3AIxgs5W73JfLdRNxF
	 e68ilvrfyxV+veXbL5r6uyauXk6CXe/4zQsmFcd90DBNMPDYoQbV2mJO2M9JZJ37KeQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CTaMWcz8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E35D606A332
	for <ntfs@lists.linux.dev>; Mon, 21 Dec 2026 00:09:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CTaMWcz8
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797811788;
	b=CmAaQ6TpspIKmODDHxI7fq6DYJ7SFMPuk4KEqkeQbtM7kGkYADbwDM3QplskU+8ageR/
	 8vFo7MyEZ3GnciM0vEbPyEvUn/8hFC0qgcnlq/APYF4lSyQd0Uoe1FPRiwSI1SdY9DdYC
	 uzNkDiTFRivjdnLYSgy2OEe9dUY0CpwGmqj582df0uzifxj5CWcaIDmiQYVvU8A7inYfR
	 xTyk7TVYU3ukVGmg/TOiTSwPUTaQ560PphkWZq4gYWlXzhfIe0ZjeAUpp/2d375F02CgU
	 L1acicHNfYtdJ4YWv8abQYSgQpTFRz9RAY8vQZmzLSOuTmm6dXFewQqrwFlBe3bbWFw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797811788;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/KRQkKpi915K95PYNnqvKWGpYTTBJn3AvXf/qycHqYg=;
	b=t1EOaDx1yRl4cVkoSeLQrIPYp6HTmVeVt5tBDNkAoYzQleSvr/AnriRDNHxA/t82/BJm
	 L9Y3IovFWpeigToP9PGufP3BCWLwaxgBexsPtU9xN3DVwxL0Pnuby0sirRqxtn5S5nlBg
	 J/621yvURO4dRz1SMzxjRO11Q3NmWzCMJm+PdOBvsnyPN3cRkOoCa1jeqqnZ+RezB3MtE
	 WoYlgLoIBGsd7NpNdcLc7QNZZfzX1N2ozkCKM0GAhPMwt3DM70gMYcz+SSKq/HLUExi05
	 y2vFTvi3E5a2uf6Kc0YcJYWWDthfWlBCsiY4rDaDUDgYpqkooy8WNN6JMQql33DJgqA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 511071F000DA;
	Mon, 21 Dec 2026 00:09:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797811787;
	bh=/KRQkKpi915K95PYNnqvKWGpYTTBJn3AvXf/qycHqYg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=CTaMWcz8mwOQrC2Sgz0ltEKXxWAgFV8X+AVv3VSsZQtmI9uur9TIP6Y7H9LAaoW+t
	 duFFGU/csk5T4vnYZApZcjVjD2Y4K4kkOG1uF43mu6zh69l+6zIN15W+O1ppTruJPE
	 pXzQ6GXkGngzgiaJoq4qxfhsSVchn7OPIw5/A5Z143hyL09NauNH8OhRoLxfzTeIFu
	 6dZ1GgP6pK0b3wchmlHfRSAUuNiITVsnot8WGJDUjS+zQIB6k+a0paCMtoii6fNnWT
	 30wa9+TaVLT2cCvEkBA8Rr0umP4mGbK/WYin0QfkGrKk4QOZxj1dlySTIVi2E1bHBc
	 udciTJt6/J+Ww==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D2FEE55E2E;
	Mon, 21 Dec 2026 00:09:46 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Mon, 21 Dec 2026 01:09:45 +0100
Subject: [PATCH v2 1/3] ntfs: keep metadata folio reads out of filesystem
 reclaim
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261221-ntfs-metadata-folio-nofs-v2-1-ca82a275acf3@proton.me>
References: <20261221-ntfs-metadata-folio-nofs-v2-0-ca82a275acf3@proton.me>
In-Reply-To: <20261221-ntfs-metadata-folio-nofs-v2-0-ca82a275acf3@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3368;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=+YYheot87AQ51KgOe/DqnBeEiYiHuZzUL9rojv88ZIE=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyNPM+kXGlepgSD1cJ2+06W2azdOGuik9hFHYOvH/znF
 ST6Kth0lLIwiHExyIopsnT8vxHiE/Lt07I4rT6YOaxMIEMYuDgFYCLbIhj+qa1axnFNZnKpoHh1
 iP5m80qdu59t/hawa8e1dQsujjXKZvgrN9Fiusekb6/vcbFkMJ6++uLo7Q2LrdOb9uT+PKHtl87
 DBQA=
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs_read_metadata_folio() allocates the page cache folio with the gfp
mask of the mapping, which allows __GFP_FS, and ->read_folio() allocates
its bio the same way. Callers hold an inode's mrec_lock across the read,
for example __ntfs_write_inode() through map_mft_record(). Reclaim from
such an allocation can evict an unused inode, and when that inode's mft
record is still dirty after a failed write, ntfs_evict_big_inode()
commits it and takes its mrec_lock inside reclaim. The lock is then
taken both inside reclaim and around an allocation that can enter
reclaim, an order that lockdep reports as a possible deadlock.

Run the whole read in a memalloc_nofs_save() scope, so that reclaim from
its allocations does not enter the filesystem.

Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/aops.c | 44 +++++++++++++++++++++++++++++++-------------
 1 file changed, 31 insertions(+), 13 deletions(-)

diff --git a/fs/ntfs/aops.c b/fs/ntfs/aops.c
index d0d1a8402bc..6050d8ef7e3 100644
--- a/fs/ntfs/aops.c
+++ b/fs/ntfs/aops.c
@@ -7,6 +7,7 @@
  * Copyright (c) 2025 LG Electronics Co., Ltd.
  */
 
+#include <linux/sched/mm.h>
 #include <linux/swap.h>
 #include <linux/writeback.h>
 
@@ -305,19 +306,8 @@ static int ntfs_swap_activate(struct swap_info_struct *sis,
 			ntfs_read_iomap_next);
 }
 
-/**
- * ntfs_read_metadata_folio - read a metadata folio, ignoring fatal signals
- * @mapping:	address space of the metadata inode or block device
- * @index:	page cache index to read
- *
- * Like read_mapping_folio(), but the wait for the read cannot be interrupted,
- * so a fatal signal cannot fail a metadata read in the middle of an update.
- * The caller must not hold the lock of the folio at @index.
- *
- * Return: the uptodate folio with a reference held, or an ERR_PTR().
- */
-struct folio *ntfs_read_metadata_folio(struct address_space *mapping,
-				       pgoff_t index)
+static struct folio *__ntfs_read_metadata_folio(struct address_space *mapping,
+						pgoff_t index)
 {
 	struct folio *folio;
 	int err;
@@ -364,6 +354,34 @@ struct folio *ntfs_read_metadata_folio(struct address_space *mapping,
 	return folio;
 }
 
+/**
+ * ntfs_read_metadata_folio - read a metadata folio, ignoring fatal signals
+ * @mapping:	address space of the metadata inode or block device
+ * @index:	page cache index to read
+ *
+ * Like read_mapping_folio(), but the wait for the read cannot be interrupted,
+ * so a fatal signal cannot fail a metadata read in the middle of an update.
+ * The caller must not hold the lock of the folio at @index.
+ *
+ * Return: the uptodate folio with a reference held, or an ERR_PTR().
+ */
+struct folio *ntfs_read_metadata_folio(struct address_space *mapping,
+				       pgoff_t index)
+{
+	unsigned int nofs_flags;
+	struct folio *folio;
+
+	/*
+	 * Callers can hold an mrec_lock. Reclaim takes one when it evicts an
+	 * inode whose mft record is still dirty, so keep the allocations of
+	 * the read out of the filesystem.
+	 */
+	nofs_flags = memalloc_nofs_save();
+	folio = __ntfs_read_metadata_folio(mapping, index);
+	memalloc_nofs_restore(nofs_flags);
+	return folio;
+}
+
 const struct address_space_operations ntfs_aops = {
 	.read_folio		= ntfs_read_folio,
 	.readahead		= ntfs_readahead,

-- 
2.56.1


