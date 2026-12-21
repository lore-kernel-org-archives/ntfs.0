Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797882710;
	b=jhm2pA4qpj+Abe9dYi0mkC9hoYsc0kC/RHMVnb7gVTwC8XKJ/+aH50gUDPOMy4+w3xZ+
	 OkAlWHhIKfLj++PUWW3Q28UYlSK2q4fIRmeAIGzC9NVr2HVbPr2c57EDS3MOJl4hfIVgq
	 GforloH2ED5QiOkZ7QY98cGxRBySjauvX1oad6h6YApHh7uCHbi7H16BqOZWrpG9yFkuu
	 Mcqj12EQQktKDvMovYW6fYSPbQScnrfT/tvXQI1Vg1I2DLbglx0yGhr6PF6zQNn5v3ltn
	 Fe8S5ErdEm8wxuALkfOWQIZ8MobkE6rAG2n5Oyt658uJIyZ5CvIOKUVUKusmsFEpkDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797882710;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=a/RACfEweCYZC54fl9oeBrRQUdPKAyKQ4yMKLp7vF04=;
	b=HuvLK/hp/anffKkhMpkjvcKT7vyszI9kejRQYvfUn2YrIchFJJTSEEGDvVQTKy2RdSob
	 oi+FyxBq9AD9KH2rt8t47qppejOhxVc0B86ACDQQXr6lGJNz5sSpZOPPy7yaW03BCcuLP
	 ynaqeTXX3Xuiq2ZwTYokjYEIhMJPAJ19uhH2DnSDRrFUfIKQpyctf+TIThFXA3XTJD/ZE
	 WNsY3tzvdcMbqZQTDA6plnoQTXE9mPB7ra6BlfydfJTgnqu3CstvkXwhFwbeozONgRXzu
	 kgW8eMhN24+uM92eilg35oiUYjS9ymrG2pJNbh0cIq5m7gG5kDfABuoTQ+pMUg87Zyg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XV1WqnT6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87B2C606A31A
	for <ntfs@lists.linux.dev>; Mon, 21 Dec 2026 19:51:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XV1WqnT6
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797882710;
	b=2K7l/aGNBeJEOAYGA1s/01Ld+2wizXK4OpXstksDTrBpojdeYYYszNuFekIqz1Cb5svN
	 f9OkhivT5kY6tpyquyCYW7O1VOTE6LMS2Wm+3Kp96OHs3C9MRxsv4Zwn9+wxPY16x1DcQ
	 DWoT4bsXkoGiEa5EsPFGuZpJhJILK5iVXru4Qu7Lm/j6pogNE7OJd0iOQ7tRDk64A2bYO
	 1+PFfdZXLalscvZM5ZYgg+lWK0kokIg3aBd4PrBBX+3Ao62JJI+FN4TaZy9xibX+6Kse+
	 KAbqdjdoDjxoAJ2fiqPL/JwGYKYBzxP4pzYwXVb59eIWLvsY1mTXaV9IX1W31YDbcOw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797882710;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=a/RACfEweCYZC54fl9oeBrRQUdPKAyKQ4yMKLp7vF04=;
	b=S+nWOhwTvh9T/uzdZ3Ztk+U+utNFH0q0kWJ6tWJ/hnj9IOsG6vrNhl659oHeRJVVlyG8
	 uK0D12qVxNxYm2sMv9JhF2dMSiDkt0AR8+W6qEmf+5godxYgqFtxzHnpbKzg++zelrN52
	 FfSlke1E/1/4JnUfxXJDxA/EZRC6p1hTU1elO6RwEEmsZoo3Msz7/hrl5XHCUPJH2FoO8
	 6Tfy7N9owBKIDy24zuREKE/7YSwkBV8iNduf6Yrn9iHZqlxXjA7jcAzWECxSu63zkh040
	 JQLB01jvWJoh4Y9f5XaDrxayNvUXlT9rjTMz4RCeah6RIU66hVHSoiRJ3oR1fp3g5ew==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B3E8C1F000DB;
	Mon, 21 Dec 2026 19:51:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797882710;
	bh=a/RACfEweCYZC54fl9oeBrRQUdPKAyKQ4yMKLp7vF04=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=XV1WqnT6T8mwmIVkkSnZSSMK7rN0yXTssvyaZiose6uIw/zV4r7atrv09RwhGvBF4
	 4WuwDZfyVN1/mUsGuGEtBh4ufHxoMQj9pvLYkyRuIJWXARGmyjR3UGW1aK8hUMsHBo
	 pCxnYXmnjaGz1cKMHbtSBtNkj0V0DaIfdWTTYVu+wLFVmdBqo4M4iXXW/zHLXsplrI
	 htv99Me64qlWMAUJg/e7yihtcsCHgAFSl+2VTsI17HUe68xDbzFt9B/1znWR2wy+1h
	 7fuiOE+rglLlqlquYziembwy8AtcbyamDcJGBXo4BDQUa3DaJo0rh5SWDLalLRNwjp
	 TXSqmNNf2Jeag==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4241D5642C;
	Mon, 21 Dec 2026 19:51:49 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Mon, 21 Dec 2026 20:51:48 +0100
Subject: [PATCH v5 2/5] ntfs: keep attribute writes out of filesystem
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
Message-Id: <20261221-ntfs-metadata-folio-nofs-v5-2-208eacbbb9fa@proton.me>
References: <20261221-ntfs-metadata-folio-nofs-v5-0-208eacbbb9fa@proton.me>
In-Reply-To: <20261221-ntfs-metadata-folio-nofs-v5-0-208eacbbb9fa@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2703;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=671pdGtjEVKVAlrcB2KsUusEJRV1ijYmygZNtCJFNTY=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmzN5uCatUdlE8+wzP70RD5r+pHD5adt54imfp31jTndc
 qH2vOKcjlIWBjEuBlkxRZaO/zdCfEK+fVoWp9UHM4eVCWQIAxenAEzE/C4jw2/3YmbBL+H7t966
 GjD9badfpnnN6q8HN3v5Kr7ec+TO538M/yNsPiqFi8df7/ZxP3Dd+Jvwh882JSGtW933X66Ya/P
 UlRkA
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


