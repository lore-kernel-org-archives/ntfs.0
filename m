Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797840842;
	b=ESZPsHrcjbeLvJEXb4EmrjRELnofqtSv8zpNK2zHwZWaiMdvn1lWdUWajKy7WNPewzKn
	 gcu6sdF9Z8r8Z9hbqYQh/NniI2i8OLkPOAwDU//jcEryjl6UJcASKLK7QZNPq/jpJYSr9
	 3rJKZ+QT1GzXbqju1p+R0HAsLoOBMx6Z2aLssrdfCx7F1li2pOILIhLhIwM+FM48K1fm0
	 6jK93ou8v7O1naV3VRaG80898mgqaQyZhZmdDLaYRLM9eBepA75X62wWziDFZ8z8UP0as
	 gd6mHuCfvQDfwxVqtyhD5YhVyxTRYoKurub7IagKQ6k8uKaBphI4OzkUaSnSLFwrZ4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840842;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CVF5zOtJ9s31uDddLcutv4i+0Tnx+weO8aZnlIPieDA=;
	b=eywSij000o9RKyK3omtx8886IKWiYmLC+aDMKrcUoa+lsKhtpXVf6p5w4dsqIsXLYv4H
	 G99q/70a5HT5o4vVnTq2QCEE8RxUggSXCA841C2/3WkcX++EOykNNcON/SuT0nkDwNYPC
	 uwUaPKHEGC4k1dWPgQvKKAGBR8oVujxVIIsX6lkG+UYsa0UxydbBdOfQPtaEECHNr+cIf
	 EBNLsNVEiB8taS88LUT+Pn6NGqotR3hCpGkDa1BZlWXV1WGbS8A7tkJ/CGEOpX4Bopzw7
	 gK5QrPzASDa+jS92D47jv6fVg8755M0jIPRyJN0SADzzBHs/u/qlstrqOMGfXxTQOQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j2Tbwual;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A559606A339
	for <ntfs@lists.linux.dev>; Mon, 21 Dec 2026 08:14:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j2Tbwual
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797840841;
	b=rbP/EMDDl2xbiRuuTGhd/tb3+UBYIqsZPTgcwEtzQaFIYtbni9+TZtkHelcuCpzqknPv
	 CF7rqzXeY2t/QZGVupCTsxmAyrig/GUiO+SE9hQNSpJZ5FUAQ6Qr2tbjDwOF2R8K7hqQ3
	 YhCzG+oBeCz+Zj/Mpn84M+Xu0u1u759cbIBVm2zd5ayNOfUpHXGILcKDIOBgkZ3rvJ827
	 hkOJ+0b7bGGNgsP6SCYD2VzCnnbrUO3rrQStUgpXjVRWRsMKSACkEnOizkXvJ5tGbIs5I
	 cfLEohXjb1Vd+rSDsKj1QQ5FBtzAx9GWz/i6B/6a/Yal0rrYvXhA5y0vknhALRbjZGA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797840841;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CVF5zOtJ9s31uDddLcutv4i+0Tnx+weO8aZnlIPieDA=;
	b=uv/fdlWrdFfu68sflgfO/MAy4K7l6vP/6ksRWZcPJJJi8QaH9KqYlNkQxL/bReKThH9H
	 IzVQZeTsFHHlrAJ09/TqG/ptrWQLT0DKAi8qimV2hmPTw3qBJGOaRH3ZnfxBBbHlaU7lf
	 3MfUriuKcCfCdUjTQvp1YeMUNXyb0oObssyUicsH99vJCfumTAO114uAC36/Dxl0sLujl
	 x9HHQaKACub54Jx2YnUP+qr9sec21UzKER5PERZdVwd91vQGe2lMke3cJ8hTN5Yu6bFFT
	 /30PiFEViGxWw6Gr9CS5Z4nLhFEvYAav1W5yOLf/jfwxP/o8/tbT/SxNXsyzJPugS/A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 98D541F000DC;
	Mon, 21 Dec 2026 08:13:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797840841;
	bh=CVF5zOtJ9s31uDddLcutv4i+0Tnx+weO8aZnlIPieDA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=j2Tbwual7/LjMMrBujWO3FgqlrbRTClBO73va0l/PkA7r4eK8cF4IaNdBBNwKmJov
	 U7vuBG2v/yHyf9oRKGkfbhjfFWYC8K5pUBczACWSwungzKHeBduqnOwMmi6+le0Et/
	 xN336N5K1AROqv36HuTaBTx+OueFb2WOiAKxmyzLhYkEtkg9EZWXbNFxScwexLQIts
	 bhlVCN0gQJNeqxY6pnXBt5UQ4MSOZNZbFQlbQ/Du8o+JYkeSrtVviL9ypVmHjKN6wT
	 9eCh5S5ZdQeywgbgYD8LiZCid2FUEn2ywWnsc+8suJnwud4Yr92BaH6CHOxfcRxcSa
	 nhtLTxN7aXLQQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2C86756086;
	Mon, 21 Dec 2026 08:13:59 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Mon, 21 Dec 2026 09:13:57 +0100
Subject: [PATCH v4 1/5] ntfs: keep metadata folio reads out of filesystem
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
Message-Id: <20261221-ntfs-metadata-folio-nofs-v4-1-39397c0bd435@proton.me>
References: <20261221-ntfs-metadata-folio-nofs-v4-0-39397c0bd435@proton.me>
In-Reply-To: <20261221-ntfs-metadata-folio-nofs-v4-0-39397c0bd435@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3036;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=HM3uhQhym2M+dJXndhvu2A9iUWl5kQvMNVZItzJnqZc=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyN+0crV999ufODXbbWa4f6v16/N6yx4u+uXPHszLVPV
 U5HVof+7ChlYRDjYpAVU2Tp+H8jxCfk26dlcVp9MHNYmUCGMHBxCsBEQn4x/K+81rXn+P85jDd0
 UsMLN1kWaZ25/Eq28+TfU9Jx0tNm1AsxMtzJTb/zOqH3pH/V0jTZBm/Dm6bMxX+Vj+/vMdN6mhm
 ymxcA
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


