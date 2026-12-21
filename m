Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797836704;
	b=k3sQF2R6LccY2svEkqp8W3A3iBdyVsElzi37vLl5vrLrMPyiDPsv1EmuN7ogNQK0ppEV
	 F1dG6JBPAOCCZhrcA5RvNKlqkWPA4UmyNV7SB2waRDOrztiEi4wJ+OprupeEHN5ZQXDwT
	 6ohmh/2P8B2xER5q6CVc/unmwQsT112dLBkqqopMKfEJ4+an19mz6eWwgjJt3jo5DYOy7
	 /swmkhYWSx3zZY1mo/N+tqw3v3I/cpesYtv4xa7nPac4KvrW7ZR6R5gd/EFbIAgbo7EgU
	 gDqYQ/8RH1gx4nAVEqTwMupxTvaPH92B9N3uKVmUzn6Z/sR1U2WO0X3Lr+T7QxY9teA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797836704;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/KRQkKpi915K95PYNnqvKWGpYTTBJn3AvXf/qycHqYg=;
	b=1GXZov5HNaL4YGdjrzA5O9F30KJA9r7XWkFkpm0R0sJk5n56U1d5qAATC+vbcV7lCI7B
	 boGloYmrU4Fq/2rirQ9B0R33XOgpFI9+DSBd1ZMMoiaVPUU4bjUoJEH4frKpYV2q12xok
	 ooqETWG7Vn/90OeMjyDr6/bwAqOhOFJ3zwRD34h6T7RYSV6w5+3vO56/GW8M0pgZ/XsEE
	 UJaU766NYeXNolC9mhW3a3rN16lOT/Spv+gdew3wG3oGugt/ZRLMXX0oya7KwDKDkIyv4
	 7ucClRECfNtpQdZ11FqNhubLv9LO9iD9rOXhp8VCQzNRVIwLNCQn5uUVW1IE/wFaUrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fVQ54CQG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF0B0606A333
	for <ntfs@lists.linux.dev>; Mon, 21 Dec 2026 07:05:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fVQ54CQG
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797836704;
	b=Kw+rUdKQhNOaKmg6nVXyy8AbPFk4yobnD3+EQT8vbISCmFPQlolpLFW5DfvBQk8N6sgv
	 9HJnQ13Ilr3ZcoRhVi/Kd7g3jd8SjP1HLPDjE9OpWHYcAXPgdCeKnF9hG3NM8hFsnbkiU
	 iZR0Wmbtbd/P1gyQFbATQG4AMTRRJ7TlXNDz+HX+KJNLFLnx9zMGtcwC7X+NYJbPAwfpd
	 2eJpBCnr94U8MQSKIUX0CEnaFjhO89fj+U6N+aU/nuD/IXlMnuozV4FVGRW/Sw8O+Jopz
	 X7SHJUaoaGLr6+u1+iVdQ66UGAKfUuvXEOdeDOlpv++hy3X//dJSzxhN21vZ76vmNxQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797836704;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/KRQkKpi915K95PYNnqvKWGpYTTBJn3AvXf/qycHqYg=;
	b=ed1bozFoFHlV8K1Z2eYpec8lXazbTVFOkoNtFwLJb42SNBpRADZvtmB2BKOO47OkxKHP
	 /UibIsHjhxCJDLLt0uEfAZwK7ySfawu3tmjdT2smApc+AX4GhFhRQXkp5wINigb3DGSxN
	 urfWm9SrnVJUysbsSk6DBO4XH4zERTYjuMBARlXXLUYtlAATvb/5nbNjlnUypCCh62lYu
	 Bq2BBaa/v5aDRjHDvxXFVcGeISPtNb+DokuJzybgxOKEN0WAcGx01ESTaume/4AjFePtm
	 HHvmumT4wVtWBAE0HrDZQEmxnNeZJjGH87Um85A9k0xrW0oGYf1f/dWingHfL+1H9Og==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 091961F000DA;
	Mon, 21 Dec 2026 07:05:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797836704;
	bh=/KRQkKpi915K95PYNnqvKWGpYTTBJn3AvXf/qycHqYg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=fVQ54CQGZtutWRky3JgdY4y7oPRRQCK0P+4OSOiiygHnDm4yxxQsL30XLrIx/NqZV
	 kOD/aj4q/llIdPfEbJYC4l8HFwdXQaYOJ0NUB26nXaolfOD2K3FaeBFP6gN+U4GBTt
	 kVnTkyClLv/XCKu5+cFylZ5XCiF1Rcd/RKS+xmUlNhrxvbi+kmBR1/fER579dzGigm
	 Z1Z5SYl5h8YeDEEAhHr4svfnEzz1gEAVsZC7sPSqGZL+KsMaQDDAIHnUE3zNB/+XGt
	 UrOs2wBJDnnZ+b5T64HMVgaHUgY+Bv9zi0+cARzb7iz+QUi7k7xbmlj69fnslzBkAt
	 ZK2kyvjKwg1Kg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8F4B355FAA;
	Mon, 21 Dec 2026 07:05:03 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Mon, 21 Dec 2026 08:05:02 +0100
Subject: [PATCH v3 1/5] ntfs: keep metadata folio reads out of filesystem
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
Message-Id: <20261221-ntfs-metadata-folio-nofs-v3-1-4ba8d08cc8ed@proton.me>
References: <20261221-ntfs-metadata-folio-nofs-v3-0-4ba8d08cc8ed@proton.me>
In-Reply-To: <20261221-ntfs-metadata-folio-nofs-v3-0-4ba8d08cc8ed@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3368;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=+YYheot87AQ51KgOe/DqnBeEiYiHuZzUL9rojv88ZIE=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyN8/P8E/onqfd1+88oFAx+Gjd5f1qkga6zrovG7t88p
 xtMPoZ2lLIwiHExyIopsnT8vxHiE/Lt07I4rT6YOaxMIEMYuDgFYCJTbBkZdigdcTEJDwrZ+ufU
 groFy+O157Z2qvj+DOwSdzS9d/Z/CSPDgRwvtufKWQwydY4HDjfFvetVVJVcayuoETnFU0lE7iU
 fAA==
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


