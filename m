Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797944356;
	b=pIpRyemokb4zJL8E221agQKiBxNQPYi0/MqLnQzEPAVOM4VDO32nElCFvIVQ1aHF+Kf8
	 Z7geweA89Ni/seavgpO6GvEyiswdyskB+crEB5Ihl9za1fz+DQgjK+X5/N8oE9SCrPqJy
	 l1Lk/zC1Y8fRy9Ekc2hx2DXw/ktwRvK3636RcupvIZ8uoaTTMDY1+B56JggYBkYguoEgB
	 Le7KU6ltt3AGtbo41JmyzEQuIC94PRgPNpLfdYzjDWTYCc6F768ATwNKJwbJlGDkFGRtM
	 eDXyPwf2i025hk76o29EsLlcQuYfHGHxi4/h9DLjHIIurzNLTEn613SZuYZvSESkDlg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944356;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Jawcdn2XWgTIGaJ1iwgKTd6w/7DxdR85sFcJ/GYmXbA=;
	b=WCOFLil8Q/feGOs9eX3BuQGOamzqzAmTA6taaPt3HUrVWBI/g8mmjQ1GpS+CPkL0mmM4
	 hHeWIaYuAQmOWQuNOZwZpqxZeJp8KV90UrcXfxSejJ5Ap9EBmomDRUN2RZ3syjIiQmBvy
	 8G/5EC7LZk9GpMckkczdkwfzImexD4YU6ODPaHC2pVhs6lfswh8c0+EaPOW1NILSaYTnm
	 f9HvGYF514ZhUdAoei1QcseAKube1l1TyhgCE9pByMyr66l9pLtipq2Wh9OiwEQksJRSc
	 wQBmL/1fENsbe4+TPdbRjplzL+Vae6YgeLLzCGKV0DvwWUIivrOZ9k+0wdBuU2vBLFA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hevnDdfE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A43E606A338
	for <ntfs@lists.linux.dev>; Tue, 22 Dec 2026 12:59:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hevnDdfE
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797944356;
	b=yoP2K1jguEhZOo6Uz7vXerBwEtx4XTreISMuOwzNHCX3lYfQwyHEVwyHfunUCrjVL5VD
	 l+kQPa+9qjMBYd/bCW+sP0+uinaRsMUdavuZPPCDEk4VxM/gBpADAU2LwByw0bsV4NdyS
	 dmXStKg9xxuNVSBDMHioI3NjwQZi3ObXJJkcdGIvnbmsA+v7xBDqQAoF0CvDhRPwGBQ9Y
	 qMSnABQigR+JHZxJ7QJo1lRxGOMNNCCvEKNSJQs4pdYD0Zi9KbVE6XHPioS/S6yeaQwic
	 YH52IBFwwDI/L+k95GdtYKb0GDiBJGoE7nrjG5JK/ungdj0viAor81HUV45DPPCWOFw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797944356;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Jawcdn2XWgTIGaJ1iwgKTd6w/7DxdR85sFcJ/GYmXbA=;
	b=ytDW9v5hI9NhIxdxprMTM9x3IRLtxuBe/pyL+xf9CA25JLKh9amVCbrX3dbEddgCfUlW
	 Tihz9BlNXBSMMf8UP4lKnCdr2jWpVoCKpzmY1pFFxgZK8Ee7I6EIIv1iooAsa6hXXx8cM
	 3qAEHIcLjMaCXbPlbYuTLwCas/W3mKKXEYayNPCNhuBPA0HX8CG7NNig0p64sCiulbqyk
	 9IV18UCRk/gSHyp/f7n9sNfVFvUHydsiwDSydNtqY+WI3tjn1hamlIo9EFMtk2qV79Xm5
	 XudB/42RX4FODQ2srSsWizlpHH3dFH5MM8gBTdPf6093WooGnZdlKsd9er3tleS0T2g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B400E1F000DB;
	Tue, 22 Dec 2026 12:59:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797944356;
	bh=Jawcdn2XWgTIGaJ1iwgKTd6w/7DxdR85sFcJ/GYmXbA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hevnDdfEsNIUBInZ6Z5m1Q5LiIxv+oFb0dJtMYfemQptoIfTh9do40Ah/xCewGavB
	 na8YAVfE39agGZe9U3dHXuaO2PnJWvLZJAA5+fWnJozyFvCsDlcTATTzZIRjSsU4SH
	 G47ak18OO7i6SoO+SKuwYvm+wiazui/v9y6dk9omA5vDMAlB3gzkzhNNi6N2mLwAUZ
	 sceD6le9APnW23J1fikLOxuqfhAK8td0y7WwZzjT8+8aFLLNZH695CQ1fLKBuuL+Nh
	 OjqjE0kkURNc905A4EAXtLSshBSVdQiqF9PPjXq+C53qt981T5bbRJ++ZdxRqntVFb
	 gQUBbqrBhdG3A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3FFAD567BE;
	Tue, 22 Dec 2026 12:59:15 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 13:59:13 +0100
Subject: [PATCH v6 2/9] ntfs: keep attribute writes out of filesystem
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
Message-Id: <20261222-ntfs-metadata-folio-nofs-v6-2-47e4585bdaf1@proton.me>
References: <20261222-ntfs-metadata-folio-nofs-v6-0-47e4585bdaf1@proton.me>
In-Reply-To: <20261222-ntfs-metadata-folio-nofs-v6-0-47e4585bdaf1@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, Baolin Liu <liubaolin@kylinos.cn>, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2779;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=VRCe0ENJL+He0LHCJkhgShbQOF7OmOjjAi4Mz/Fz5Ts=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmytEoUVe1+svyh+xNrp3beGTYKvFl597B556XlIlGB6Q
 O3/Fy9fdZSyMIhxMciKKbJ0/L8R4hPy7dOyOK0+mDmsTCBDGLg4BWAiFo8Z/lf9FavcqSOn+nz/
 Ym3B6PQs0bszVdi2XA1/eEsmXP6TOC/Df7/2DWkMl7+tmPv5mm37/GiR+Mn7WzOvRfwtre5oCtF
 W4AEA
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs_inode_attr_pwrite() allocates page cache folios with __GFP_FS, and
most callers hold an mrec_lock. __ntfs_create() and __ntfs_link(),
for example, hold the directory's mrec_lock while ntfs_ie_add() writes
an index block. Reclaim can then take the mrec_lock of an inode that
it evicts.

Run the write in a memalloc_nofs_save() scope.

Fixes: af0db57d4293 ("ntfs: update inode operations")
Reported-by: Baolin Liu <liubaolin12138@163.com>
Link: https://lore.kernel.org/all/377e2874-b139-4bb4-8b2b-fbaf2b4b3843@163.com/
Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/inode.c | 32 +++++++++++++++++++++++++++++++-
 1 file changed, 31 insertions(+), 1 deletion(-)

diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
index e2618ef8426..40327e18c01 100644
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
+ * @sync:	write the data of a non-resident attribute back before returning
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


