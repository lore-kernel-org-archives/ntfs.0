Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797811788;
	b=PXodwBeUfyBK6ruw8676NKKY/J7q6ZPb0Vjk72bxzgMma/etFZUR7nfBHgrKDWtWdejP
	 LVpfaWpBMqQBm4O9P2J+DgD4aoFRRobGYv7BOT9lv8pJrNFwdzG7+i2DfwM289VhLRUoi
	 jSGtZqPUOaiUg1yyAUCFfzJpnPrfCF1/u3YUrBDqzl9G6A77lOG/f8IRZtofK9UFoGc4G
	 nfsXfiULVQj3Wggl9AfHMj8MSTCYm/pWCkcaBt+07mUtYh/ZHMjCE3UwfMjZdNrQYMQe/
	 aVu7xvgHzY31RTT3Tvoemr/Clm0RYbwmxCDFBR5s7m01qnjjijE2QFLPO7St5+acOFA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797811788;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=09kGQG/+MEY+VpVi71wO5KMOQKCMECJoivaJGZy0nS8=;
	b=Lrnt/eFfqRIXCoGFtCxlmAnCy4lEVUXMSGGplIrVpQbXyKIlDIpt71vtht6f05AX7a10
	 PCVmkRkjGSG/cjSdSZZYfxFyrbVs+V+GkWsIs7fFcJfc6QbuEP9+zwrg5p1rohgSKMG5T
	 xUVmjVEVgNsc3lJys8nqq412n08Mx5MdePtfdrJrq94Eoe4Zy59i4MO2L6/ppzHDrnffr
	 zTU9tVVgE4/RqXXydb1JJ9fmdya6+om7zoaTkZxTx6YNGeDOCmHAuLL3aIjVPIktcuwYe
	 yYnqeq8RQULc1U2yyDaNQMF+NNUwA+4nQJH5Nz868mcPK5qjGs02+RnCHwukLvnQg4Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MHaM+omv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93621606A32F
	for <ntfs@lists.linux.dev>; Mon, 21 Dec 2026 00:09:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MHaM+omv
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797811788;
	b=rmbMqTEiMsKHKh3A/sfA2Ad5yJXMgTp5zmGGCzXQyrqvif/7KOB1DfAw8Ouaaz01An8I
	 ZfRiYQxt6ahBofXl9mn8n8gTyFCBkOEZjcxgz66uZFBh9dSTUsExYnQccl6iHudbs/ifJ
	 mfeUaiJTLeYV/8+k7FxzW1rbWJFbOSUqlTFP1/7qB3AhW0x/4J97i6tcBfJxh8tzpZEfY
	 lUSJMJR4BsTmMWPFJ8+lI0KudAyjv4XGqNtY0WLRqnKc4HTFNwxO7HrAUNX9nM5I9tyHG
	 apBN2pic8iWXcp2LxrCXcEuiAk1wkiUBDl4KCOkBSyTTqFMGrHPYJm5yjMNtDp/rMSg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797811788;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=09kGQG/+MEY+VpVi71wO5KMOQKCMECJoivaJGZy0nS8=;
	b=3IvXuf+2sNAZtljolgE/U/uD6E0mD6E5iaXDEU1vQyJQ7boly33M6fLHfSNf4JHDFvfV
	 xU7BT1QjJs3Ym4bA+LYROWwYahFmy9dr9eCu/K/bTo4ceHVhyawU+k5wBUxZj7B+h5SkP
	 D38YhEkU2ubmq0uMk8D6Ljnl9k8d1EOjMU0ohs6fHR+BVTIlKf+SruQxZwPQPF1sjCWQJ
	 uJG0Dw7qy6exk0s96b5Znzi09Qus0Viu4pbYEEWgWK2wDoS2ST3rgKEMC1y2zSTzEBkBL
	 gzJZsMwBL5Bf9EQ+EfeMcwpODq6bvmTujUl+aKGZavet13RLboR4c0nX3U867jmNDgg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8B3B11F000DC;
	Mon, 21 Dec 2026 00:09:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797811788;
	bh=09kGQG/+MEY+VpVi71wO5KMOQKCMECJoivaJGZy0nS8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=MHaM+omv7GpYK4OF7H9dmFRCzupTlAdAUzvMSkuVDEwgDuGGeAMhtJt3gPTlwZcLQ
	 p8TTdCb5gN0QguKXzFlDUSRpm/CAY5nYkqnEunkIsxRmQlQh9gpX4/8LqvO1cwdhXg
	 2phwMz1IOnS6YDGWnI7Vd4dKDU23JUoWtLa1ukLSzqHvkQArbO307w+G7jgobL8Shm
	 12DPyW3z4XA6W8XWVQxyPsJ22gTIm0y6jzPgV98IVFhN6HGvVMTmSNLYoZWUWTAVSL
	 1wpzJCYsqAS1YTQcKud0F+i8N8ROLVpx2vFzUWhGivJcldnPXu3SrsG5DEAP/OHB1O
	 53RQnDaPZcnug==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 17F3C55E34;
	Mon, 21 Dec 2026 00:09:47 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Mon, 21 Dec 2026 01:09:46 +0100
Subject: [PATCH v2 2/3] ntfs: keep attribute writes out of filesystem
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
Message-Id: <20261221-ntfs-metadata-folio-nofs-v2-2-ca82a275acf3@proton.me>
References: <20261221-ntfs-metadata-folio-nofs-v2-0-ca82a275acf3@proton.me>
In-Reply-To: <20261221-ntfs-metadata-folio-nofs-v2-0-ca82a275acf3@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3023;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=0wT5tZQYozt1uJ5SV3C293FKEMAAVp1CT4RfxoNfevg=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyNPM+UHQIpuR2Ryu3Bikzr09u2fp3y+bha/kaJrB+m1
 idt7s3vKGVhEONikBVTZOn4fyPEJ+Tbp2VxWn0wc1iZQIYwcHEKwEQiPRgZ1jMePrRWqs5qavw7
 Xi8DwajCgm2XdOVPCAVGzVrxZrF9C8N/n4PrDx37J5Khd2+Nl02NtKG9MaviFLvDT9P4JvwViKv
 hAgA=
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


