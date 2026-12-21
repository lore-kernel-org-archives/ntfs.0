Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797836705;
	b=VcEF/3KGQNyD6LEw10V+BFJCoko/y48waG8M5iTcEnFo/M7rVUpK7IDuBGBBF6xzSDft
	 6Ecbey1JzDzuXYmhKEA1d8IQipKjz0fsB3+I1D4QwDeN0Odme2KsFIlYYQsnv/T/qd/81
	 56J4gYH7OiOIiQ8h1j2cMvp3UeCFEhwGNVLaw2YFfm9/BN9iG87C0QacpQ8Hdy4Rhco8V
	 C8aCzuSUGA0JwZz56ETCVgG85/HKFZ/8oXKMJWAUxxKzc7lHBkuWrktg6KXXQ5FFOu0KG
	 wBObEMAkGjQCLRCwt+X3QDPBdns+xpPgEa4MPuoleZUNjlAndT0RprfF89ICZ1ilOEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797836705;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=34TxJ+3llmpkOYk8irJNdIKhPSDhdY1GVu259D6cGgE=;
	b=OVXt6OXAR3yFdKtIM2gdB77/IIAkjxLTxb59przzm7P9DcVOx2IPhGDdAAbK/6PBfmeO
	 KSWVYnyHmH4lDj3+QQUOV6u959+Y/3Z1Qk7ab81FOTaJhzb79Fmsmy26nGjAAZtuvp+9d
	 f3XVoh6liybNbv/jhKPpf91bV+Us5NiHrLzkLvMiF0lKF6uxD4rSZeV+zhAqMdFCYfnzf
	 aIKLIQUDHy8iTxT3HqPV4G+UUhBbIOIwk3Bn8jrjUqVXgPklzboJpZJiRPzvMXG9h0cSJ
	 q7+spMuj0r7V8Vo9+2c3et0+f3ICXCTMK/nV1klY0FFxo+gkJuEoIhSNBfGjVSMNRjw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rm5GPd6P;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 240F3606A31A
	for <ntfs@lists.linux.dev>; Mon, 21 Dec 2026 07:05:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rm5GPd6P
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797836704;
	b=lNorH3dLIVdyEHRF61E8i5NfY/rJo9INAS1CB41W0/5u4i762Rd609cD0R4IlZoTu/ke
	 69et3exjbloDeQO7DyJhO/wllHXCzobuhiwUexegBTXB8M2Mo+Yukl9Y2B3FflshKKLVn
	 dV5xKKUkv8u1ZGk1dFYqa+rf1cSHol+jC6vQVgBj843ihdmPFm7miRP41Zjsz6I625pIk
	 lOf6UX/gNDSvrQhheQk/c8Z031I+DW7vbcHMGhCiPFKIE+2fIknBzUt9goU6ZGdEyrxue
	 wBjYim6cDBqjMGPwIgop/n8b906b6ZLOjUpQY1nn9ZBGMHwyLcGOBQ07tckd7d2Vdxw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797836704;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=34TxJ+3llmpkOYk8irJNdIKhPSDhdY1GVu259D6cGgE=;
	b=pZ3PoJ2MAD62RUrcRpI/N9pOhibD9KHK6gzMWIR8gsuHtWyvsvH7RfVyTvBVHw0EF6O5
	 hefyRz2fQm0mP+yMoVfpGcgykzQxunrdg46yAuHLJxPEVAQgPCU69Q5oRmL/LsrTmND5g
	 Z+oHjZcKM8lrTF3CwAWHj3UbXv2T5SNmZDw4cuDSEUd0HP1CJqJe2NLyAvR4S1VTS2YOg
	 iIIAHOMJB9ElWjfn6vPCNBGTl9iUge24sYVhw2Ip/sRBxie36bYZ5MV8P5hmiiYcB123w
	 qPE90FrQE1o3mYjkNQNBxVwlpyQG0bH7dI+VQXNRIbrrf87sffHJF2LVgNsBOHw+O9A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3C2EB1F000DB;
	Mon, 21 Dec 2026 07:05:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797836704;
	bh=34TxJ+3llmpkOYk8irJNdIKhPSDhdY1GVu259D6cGgE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Rm5GPd6PEhLtW2ezR62/JAX4y+zhpmYHLYVugk5R1YE9l8JSPF5iL2YGDqjeTfiy7
	 HTgNWMsY5hHfl3gyOnEpJDxeHixFtT2jEaIxj4UVqQEl2YKzHHlixgoF5E6IpNyks3
	 BEXOox9SvEZ3hobjfMi0lDWnlzV2pTFVH41C+6mAbGI51znO7fqlrj3wfUkTxXeAV3
	 xDl6c63X7nB6hPLijqydGvugX2KOgumtt+8EfP3C6Ori2Y/d10jElznEe2hvwMRKBC
	 DkQ2hN0NZKI4v5jvDvxYFSfJlDkkzDLLPF0xCbsNi6HAG62cS//eD6vhi0P6ObetW7
	 jNIYVlzuKQB7Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C2AAA55FA6;
	Mon, 21 Dec 2026 07:05:03 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Mon, 21 Dec 2026 08:05:03 +0100
Subject: [PATCH v3 2/5] ntfs: keep attribute writes out of filesystem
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
Message-Id: <20261221-ntfs-metadata-folio-nofs-v3-2-4ba8d08cc8ed@proton.me>
References: <20261221-ntfs-metadata-folio-nofs-v3-0-4ba8d08cc8ed@proton.me>
In-Reply-To: <20261221-ntfs-metadata-folio-nofs-v3-0-4ba8d08cc8ed@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3078;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=O0Cxbn4SnQo5Ttpzto9pgj6djtxAHAF3bgaSk4KlY8c=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyN8/PW/lYJqJhZ0KKneSdY6vKJztP8m3ulupikehct3
 3D6sKZfRykLgxgXg6yYIkvH/xshPiHfPi2L0+qDmcPKBDKEgYtTACbybzkjw7avSRNvBTIIfrD2
 d5OJ6Ml8x3Go73VavkpRrOu+py4/KxgZFmulLbpya+c/gf6pq37dYj1xj41Z+sZOJ7n51SdZ/64
 v4QcA
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs_inode_attr_pwrite() writes an attribute through its page cache and
allocates the folios with the gfp mask of the mapping, which allows
__GFP_FS. Most callers hold the mrec_lock of the inode that owns
the attribute; __ntfs_create() and __ntfs_link(), for example, hold
the directory's mrec_lock while ntfs_ie_add() writes an index block.
Reclaim from such an allocation can evict an unused inode whose mft
record is still dirty after a failed write and take that inode's
mrec_lock inside reclaim. This is the same mrec_lock -> fs_reclaim ->
mrec_lock cycle that "ntfs: keep metadata folio reads out of filesystem
reclaim" removes for metadata reads.

Run the whole write in a memalloc_nofs_save() scope.

Fixes: af0db57d4293 ("ntfs: update inode operations")
Reported-by: Baolin Liu <liubaolin12138@163.com>
Link: https://lore.kernel.org/all/377e2874-b139-4bb4-8b2b-fbaf2b4b3843@163.com/
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/inode.c | 32 +++++++++++++++++++++++++++++++-
 1 file changed, 31 insertions(+), 1 deletion(-)

diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
index e2618ef8426..2034954f45c 100644
--- a/fs/ntfs/inode.c
+++ b/fs/ntfs/inode.c
@@ -9,6 +9,7 @@
 #include <linux/writeback.h>
 #include <linux/seq_file.h>
 #include <linux/mm.h>
+#include <linux/sched/mm.h>
 
 #include "lcnalloc.h"
 #include "time.h"
@@ -4117,7 +4118,8 @@ static s64 __ntfs_inode_non_resident_attr_pwrite(struct inode *vi,
 	return ret ? ret : written;
 }
 
-s64 ntfs_inode_attr_pwrite(struct inode *vi, s64 pos, s64 count, u8 *buf, bool sync)
+static s64 __ntfs_inode_attr_pwrite(struct inode *vi, s64 pos, s64 count,
+				    u8 *buf, bool sync)
 {
 	struct ntfs_inode *ni = NTFS_I(vi);
 	struct ntfs_inode *base_ni = ni->ext.base_ntfs_ino;
@@ -4221,6 +4223,34 @@ s64 ntfs_inode_attr_pwrite(struct inode *vi, s64 pos, s64 count, u8 *buf, bool s
 	return ret;
 }
 
+/**
+ * ntfs_inode_attr_pwrite - write to an attribute through its page cache
+ * @vi:		attribute inode to write to
+ * @pos:	byte offset in the attribute
+ * @count:	number of bytes to write
+ * @buf:	data to write
+ * @sync:	write the data back before returning
+ *
+ * Return: the number of bytes written, or a negative error code.
+ */
+s64 ntfs_inode_attr_pwrite(struct inode *vi, s64 pos, s64 count, u8 *buf, bool sync)
+{
+	unsigned int nofs_flags;
+	s64 ret;
+
+	/*
+	 * Callers can hold the mrec_lock of the inode the attribute belongs
+	 * to, for example of a directory while ntfs_ie_add() writes an index
+	 * block. Reclaim takes an mrec_lock when it evicts an inode whose mft
+	 * record is still dirty, so keep the page cache allocations of the
+	 * write out of the filesystem.
+	 */
+	nofs_flags = memalloc_nofs_save();
+	ret = __ntfs_inode_attr_pwrite(vi, pos, count, buf, sync);
+	memalloc_nofs_restore(nofs_flags);
+	return ret;
+}
+
 struct folio *ntfs_get_locked_folio(struct address_space *mapping,
 		pgoff_t index, pgoff_t end_index, struct file_ra_state *ra)
 {

-- 
2.56.1


