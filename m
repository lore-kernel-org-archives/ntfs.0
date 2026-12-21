Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797882710;
	b=mGR4J+RXGkcz/nFz8ZCTHPdxJNYjiIiI81+lXRmqh+FhzFZBbZzaNJDJ9hQDo6cqiimH
	 TsiRZuP0HTSLhbzLpw25WNOqWsydNEKNpqVKcMc1oknu59/RdmifbLN1Nv6C+Bd2jY1xm
	 uTtCzyIgWKw24Oe4b8Djihh21Z8iqNsRORuF6vrzEHPA3hqFL+cuIogYIBrnjGfNm4up1
	 U511FatWhB4Z11TIr1VQdRPPq9OVP73h27J/6wXzSLKyxxZEC1oLO32vP4BWef86CuCEq
	 lC5OSGGCcrmwoLkx3iQdzfyOcNI/NS5DCZv6K9b3NPs/ROuWFrR5kaI2DtAW3ceVNPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797882710;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CVF5zOtJ9s31uDddLcutv4i+0Tnx+weO8aZnlIPieDA=;
	b=oNTBbHyGY8/v5stWRg5oNEzhH3IUszPIWMHZnMTuS3Jmd2C1y8yTwnyL8Vyee+u+mi2X
	 z6o5qOt+UBES2IzJOnXkkkgzamXdUnAreMWh4/gfNL6YSOGzVUHkrKJ+F4uMxdXqT2yuy
	 wPJpuW+kRoL0nZw1Skk5KBgMJIezdIBBvnw/Reyr/pfEU3OMWlFkfpYLoZYuJQAJMeMlx
	 hXCE9jTfzcTIzeZPsKy2I89UtLOVmQ4pPDbgy8BfEfXLUB+OBRKHA4oFfmN60W5jf2Y/W
	 K9KMhZMygC9I9ILS7qsVq9uvlp6rUkPkkZ1OGWNgLDE0OODrgcO3sKlgpFL32VaaGAg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IsFMDMZM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29079606A31A
	for <ntfs@lists.linux.dev>; Mon, 21 Dec 2026 19:51:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IsFMDMZM
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797882710;
	b=g5LsLN2rXM83/XBkwYeS9eCuVK8de/s5lLWtAH9pe7ZcPSvc8rfiWoZc2yov/j6Md5De
	 MwMbfM37xd67dVAGUezLSS7i6Zey9NyRjfBB355LG2N5iXHE3zknRaTPBNJNEvhBXN11Q
	 DiKt7IsS+VeqXdNM6nrJITVe2JrYQgSGj6xRgRmXAuTfclcrtroFiSVp0zXjJyVpC248W
	 8PFYTKB8M5PZSJkQi0BQDc/QkWHq4FKCXOz8ZSsLyKdy+k8eUCRTirYUBNMZ/k8jtI/RD
	 k+zjE2dU0eklx+A1XdVnqkdhS3MAfv0LnTGXhEBDAve32gEuLisC8RxK+f8V8YgLm/A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797882710;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CVF5zOtJ9s31uDddLcutv4i+0Tnx+weO8aZnlIPieDA=;
	b=RjdusxE90lDT3Zgt5RJzXbedQ3fqNTZSSiR8hiGB8bF6xjPCNIzH4P8QcPOPIpzFy8G5
	 qvtmD1So8VpVdeRAdmNGNRm/ohK6J0H9SM2HF5h75EAzWp5kAO3p29SVqtbDDRHqbuvm8
	 T01B5pdL1l5+d19wsF8Uj8E/K8jutKhRu4GwZ6yS+TX9Et3gd+TH2XLH2cp1PyrcAOGN7
	 +UosyAcMHTo19eRTNv948AV0RBPJYYw0rZMu1jRqGDm8c+yE6zCwKKnNQX86O7VQOIOAe
	 3BszUCymVSKOaa6zWgnQ/tWydWgpgJzMT9mU+7IH8UFOxoOVgX0LvyxVwPZZBXvJ5AA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 766181F000DA;
	Mon, 21 Dec 2026 19:51:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797882709;
	bh=CVF5zOtJ9s31uDddLcutv4i+0Tnx+weO8aZnlIPieDA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=IsFMDMZMJveFrjqEkfuJpNcu4/+7y+LEoXjbkq/T0g682XQeQCZi6wpDf8cvOIU9X
	 wUAREuJyxkFummAb0GdMNqAlIKnm+NFsg051rXrq19cgHHyhYMsyqnQGGOvqw4+ZFN
	 usPLhBZN/PM9h7q7B3zNAYqAEvql9+mcFOkMapyzwUsSEJKtE8d6vdSZLF4QmgF9ux
	 NW1fE7h6sl6yIjcw3ALe2V9m8dGjqb/0e2QfBv7fSjTcKk67SMHvIJHM8huXwx0d74
	 21GJNvIorlM4SpXT2qpwAFEJIags8+/3HHwg4eyGjdSKm+NqSz+HNANGU3GE4ZjfeE
	 8nPyqlC9Ay/gA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0447256424;
	Mon, 21 Dec 2026 19:51:49 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Mon, 21 Dec 2026 20:51:47 +0100
Subject: [PATCH v5 1/5] ntfs: keep metadata folio reads out of filesystem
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
Message-Id: <20261221-ntfs-metadata-folio-nofs-v5-1-208eacbbb9fa@proton.me>
References: <20261221-ntfs-metadata-folio-nofs-v5-0-208eacbbb9fa@proton.me>
In-Reply-To: <20261221-ntfs-metadata-folio-nofs-v5-0-208eacbbb9fa@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3036;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=HM3uhQhym2M+dJXndhvu2A9iUWl5kQvMNVZItzJnqZc=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmzN5uCLt4Iubf3qERdT+MU2/6n9O8uE6r839l2J/fhTP
 EDnt0pgRykLgxgXg6yYIkvH/xshPiHfPi2L0+qDmcPKBDKEgYtTACZivZ7hv/c2a54fJ9m35n92
 OxLkx5hW90hRVPvrtwVnEk6zuGr5P2D4pzQ10f34VVuzhP0GIlfP6kwP/i4b+CZ5ee3uu5dmHJ1
 whRMA
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs_read_metadata_folio() runs with an mrec_lock held, for example
under map_mft_record(), but allocates the folio and the bio with
__GFP_FS. Reclaim from such an allocation can evict an inode whose mft
record is still dirty after a failed write, and ntfs_evict_big_inode()
then takes the mrec_lock of that inode. lockdep reports this lock order
as a possible deadlock.

Run the read in a memalloc_nofs_save() scope.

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


