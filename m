Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796841586;
	b=4H+pahfd0oI7HDDxAqbKPEbBWk8uIjjrgXqmJF44/dogIyLQElcZNLAbvNGQQmIkfI2l
	 aZvYIb+58mZiPpf39j9cvYv5OMi86c6KbsYH6iM6VJtRJEAZ/NoZVMpzp/lwsF/7/aGok
	 lVPSzYjDm7s2yYZjKskAmIORZhRo8ahjS46FABV63adFyfRPyc0YsewPd1USvUaIwiRCw
	 uQGIbXGU8pHSYTIjo28uozFQg1FWmHoI41vm9hcpiu9YolJLYoojQIddg+ufJEdWHPk5a
	 LmXlGYc7YQo79Kent9dTcSPdowi69taje0ciRCkwR70Saot6zIYjTny2n1zhTGT+MCQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841586;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UbRhOlVHXa0xj8IhIE1mTUUMB2pDJ3ptEkS95gMgkxg=;
	b=haEvkr4l5yVE8L9UDQWWHnvo1YF3sqWev12YD+/R9iCGdMP9cfrs7jxOZHWyCi/jUxaz
	 U6f9iwtueXinQz7BVLFcNs+tRSJSCoqYoj/fxHvpvkl6j1ph3lHO+G9IT/xJQQiHMGDbA
	 TtK+bCnN+aSXcMbbntY5KdJQADiX43oemj6AVdlcRNq1ZB5OL8NdWkFCsS42ueaLOJgt8
	 HLsUHbJB1wFJ1tF2g01YkOivkaqnD2+Op/5NHRWYn7llWmuwmOAJraIpWcAOJDnPatU6f
	 ZzNJIbdsFU3z5bXd9k0gy7SH0s4oJbflgIIqB7LMaJ0r0e5raRLx29FtSJYMAd1qE7Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HKNTdMQK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4848A606A31A
	for <ntfs@lists.linux.dev>; Wed,  9 Dec 2026 18:39:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HKNTdMQK
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796841586;
	b=RfUZ8FTXkEfiPEMYC9hZU1r0fgpu961w3Hlx0h6FxgYE0CUqERvopIh3zTgmA9OkWEjF
	 Jb8ekKha0oS7boVy3lQMeASbBRJoiUPiHmOPFHScW2jttL+nkhDTJoF3a+Fcgp8Lqd8Zm
	 vENGYi0YVdKEab/zk2hoPj4MC9yT8fy++Sk5q8OZ9CCljB8G6yQtZ1aw2bLXag3WXTwyj
	 NmDTydFOTsJE3lvLZ1+bjh+hLj06/Xs1nxjrR2roQMliumKJbGeutJFPglMXrNFeiebm+
	 PzdtplnfbYelUHxfHYHakG4sLPzs0InQZQjcL3FLfLj8cdto2jL5bJlUha1QRdPSS0g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796841586;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UbRhOlVHXa0xj8IhIE1mTUUMB2pDJ3ptEkS95gMgkxg=;
	b=sVBXb9vRVoxscM6WIQM1mkFbdxlKygEXG5Ues71jwPT1BrhwnFzERJ4MqY4HikAWZYxE
	 vABLl37BBdpw35/3iMM1vGVdFpnz9ERKN+RcULtljK6k5JkyGCjnXJ/gCGNLPprTBdYfG
	 bgSgYPpaZJVvxFNpCVYEFM4vtqKlaQNi2XHLX91aykFRbgvqMgtT1RGjLI9Maln4U6Pii
	 gBwHfwvRU62+bzJ+msmJ0Mb+dM9BBlltaj8GVO+l8x0LnRhEkuEdghbBuf992SRdk23uu
	 ZlxbVFIh8KAKv4alKXhNwqAbjfl7KDk33E/Uf2V31jQ4DGrB5niSemYrRWHOouPLq9g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9E7A21F0092B;
	Wed,  9 Dec 2026 18:39:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796841586;
	bh=UbRhOlVHXa0xj8IhIE1mTUUMB2pDJ3ptEkS95gMgkxg=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=HKNTdMQKLLtQD6FyNeNDK1ALS/8yETbeGm3i8Ki7B6KvlHjaVssoGVJdWkOm2X1RW
	 netYHOHVfpxeC84ej1sSm544ZdHR8ZA+uzMG2Y/zQ5ggtJbvoPg1PbMKFtkzj4t27c
	 D3QfFmf2XbTh2y7PtgeWmpnCvGYshmX9QF6CBoE3Umjsmuif+bBfBRIA5kCy05VZbY
	 vG6GeFCKqI6SAqRyPIoKrj3/qZ2IRutpX3v46wGUCfOPfFEDjRXAh/79osrn3OAIvu
	 0KFSl2uwQRThqY2Bd/BedFuMzqM+TCoFa2etVD4Ye5Js8O+bv7Qokl7VzuaeQ/bk2P
	 aKkzyja4FBs/Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 33D9D51AD2;
	Wed,  9 Dec 2026 18:39:45 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Wed, 09 Dec 2026 19:39:45 +0100
Subject: [PATCH] ntfs: keep metadata folio reads out of filesystem reclaim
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
Message-Id: <20261209-ntfs-metadata-folio-nofs-v1-1-999c43d64dc7@proton.me>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMyw7CIBBFf6WZtURA6+tXjAuggx2jg2HQNGn67
 0JdnpN7zwyCmVDg0s2Q8UtCiSuYTQdhdHxHRUNlsNoejNUnxSWKemFxgytOxfSkpDhVp3U0Z9P
 3u+O+h3p/Z4w0renr7c/y8Q8MpfXawjtB5bPjMDbVyts1zzgVWJYfBC5SFp0AAAA=
X-Change-ID: 20261208-ntfs-metadata-folio-nofs-00f191553745
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3889;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=P31EEHe/awyMWRAUUePyqkPnJVEyAWpUqkV1zpbrGnY=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmzJBQXpD371XTrOFsa98c6ShfFHvF6oncoUtbcs//3ix
 WY9n8QvHaUsDGJcDLJiiiwd/2+E+IR8+7QsTqsPZg4rE8gQBi5OAZhIATsjw4aUKXyz3GesWzen
 Z8sbFeY9tb/FvXm9jq3d2rnIesqlbwaMDP9ObQ8UcHihzbeeY9/ldUcUn99QONl0Ma5Gs3/qzv6
 P0ZwA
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
There is no reproducer. Lockdep reports the order only after reclaim has
evicted an inode whose mft record write failed. Any metadata read that
allocates a folio under an mrec_lock records the other half.

The reproducers in https://github.com/xerrni/linux-ntfs give the same
results on a lockdep kernel with and without the patch.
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

---
base-commit: dfefdcb22d581ba4606caf43720efbca72d6dd59
change-id: 20261208-ntfs-metadata-folio-nofs-00f191553745

Best regards,
--  
Ernest Borowski <ernest.borowski.git@proton.me>


