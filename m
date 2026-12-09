Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816475;
	b=AVIV8HiVkun71aaRvAe9367QSaEMn86EawSS2NDFjBqmAWSdaMEUlVi9ui2qgwvmlkYl
	 QoDRs4c+rEhbIWdghLGFY/0hCSObe8b95/5ZoyeGWjQsYweRfE+XCUEvJvJs7vPkn+iM/
	 01ZrQ0YWZ7x2I9GX59d0F9k2m+bQQyxPXoQ4pJH85KZgEMRcJyehaQHd4Fiu87OBlK68i
	 FPERV4Io4HMAkEYtNUkAToHNwzF+6yyjDKIKk7jEuPv7KhdLdI75QaOmro7KLYIT/5iF3
	 e8duMs044YE2gesjqh6KfYWkYFTx8NphVQFpsP4xAQsP4pu3v/CoErJuK1/oTemZWQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816475;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZRxPA+vdYQqAsHLR7uE18nSERCzJ7Sw3fDcoYP+RpDw=;
	b=cTAed29oQYCdyOycpjvO8mgaFjiXojh5VvNzcrt/8B1vE5JKH+RJ3QNrh3ujenbeaqDy
	 jh+hW0S+ZAoehDxugP+S2YQZLLXcejtTLNSRN/cox/lNOltFe//JZuxODLR10RF2auQLc
	 Su1OjA9/uU3+cLoh9kpgwpn8JZO14iNNS11AmZnKnAQD0bKHuWiXcXFWomiVO+npFQM2r
	 duuZG6pDSCRT/n3e1aiGETp1tvd/58+nZLeR1tmsWqZENIcnpQCXii8oLll2hL4XnGh8K
	 KB5q4/o0tKknNb+efAQ13zAvAUupXK0LZi7PHFyEOZW+A+XrOkS4Hqa50+8MR8R5AbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cCJyTuoz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3465E606A31D
	for <ntfs@lists.linux.dev>; Wed,  9 Dec 2026 11:41:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cCJyTuoz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDEC61F00936;
	Wed,  9 Dec 2026 11:41:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796816474;
	bh=ZRxPA+vdYQqAsHLR7uE18nSERCzJ7Sw3fDcoYP+RpDw=;
	h=From:To:Cc:Subject:Date;
	b=cCJyTuozBiQaYy7kxWdlpYJXrB6Q0PpAnjdZiAMlz5MPAbw4Zci3ywc0FKdanuel5
	 G0ndq1REBddonUeizRMnh+pt++mcK4gqF4B31PHPqU7Q184ML3FrUwMAMPDgodVqLU
	 fRDPQoJUUbF6O0S64cACXU2A/j3QFDfd4WdrsAkhivtnqDsnopJnHQh3M5MlKAgkyw
	 rQ2Hx8+sWqF88TEkEcfImz1Ga1MiHWnFfLv4sLYt5hVy6QkiWG2mL2NxUT7MFYe7nz
	 +s4QJMVqluPWZOwr16JVQ+TBXbPThrQZQ2FingI4/R29OepMsS6+MvKw8c7mdeKN37
	 zhQRjQ92I1b5Q==
From: Namjae Jeon <linkinjeon@kernel.org>
To: hyc.lee@gmail.com
Cc: liubaolin12138@163.com,
	liubaolin@kylinos.cn,
	ntfs@lists.linux.dev,
	Namjae Jeon <linkinjeon@kernel.org>,
	Guikun Yang <yangguikun19@qq.com>
Subject: [PATCH] ntfs: fix mrec_lock recursion in resident buffered writes
Date: Wed,  9 Dec 2026 20:41:10 +0900
Message-Id: <20261209114110.6133-1-linkinjeon@kernel.org>
X-Mailer: git-send-email 2.25.1
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Resident write mappings hold mrec_lock across the iomap iteration.
When iomap faults in a source buffer mapped from the same file, the
resident read path tries to take that mutex again and lockdep reports
recursive locking.

Describe the inline extent using the inode's data size and defer
mapping the MFT record to ->get_folio(). Acquire mrec_lock after iomap
prefaults the source and acquires the folio lock, matching the read
path's lock order. The atomic copy runs with page faults disabled.
Keep the record locked through the inline update and release it from
->put_folio() before unlocking the folio.

Fixes: d9e00c457d4a ("ntfs: serialize resident iomap reads with mrec_lock")
Reported-by: Guikun Yang <yangguikun19@qq.com>
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
---
 fs/ntfs/file.c  |   7 +--
 fs/ntfs/iomap.c | 135 +++++++++++++++++++++++++++++++++---------------
 fs/ntfs/iomap.h |   2 +-
 3 files changed, 96 insertions(+), 48 deletions(-)

diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index 31ff35176e05..92858110a581 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -798,9 +798,7 @@ static ssize_t ntfs_dio_write_iter(struct kiocb *iocb, struct iov_iter *from,
 		 */
 		inode_dio_wait(file_inode(iocb->ki_filp));
 
-		written = iomap_file_buffered_write(iocb, from,
-				ntfs_write_iomap_next, &ntfs_iomap_folio_ops,
-				NULL);
+		written = ntfs_file_buffered_write(iocb, from);
 		if (written < 0) {
 			ret = written;
 			goto out;
@@ -1159,8 +1157,7 @@ ssize_t ntfs_file_write_iter(struct kiocb *iocb, struct iov_iter *from)
 		ret = ntfs_dio_write_iter(iocb, from, end > old_init_size ?
 					  IOMAP_DIO_FORCE_WAIT : 0);
 	else
-		ret = iomap_file_buffered_write(iocb, from, ntfs_write_iomap_next,
-				&ntfs_iomap_folio_ops, NULL);
+		ret = ntfs_file_buffered_write(iocb, from);
 out:
 	if (ret < count && ret != -EIOCBQUEUED)
 		ntfs_write_rollback(iocb, ret, pos, end, old_init_size,
diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
index 8124c5f62700..616a40a7925a 100644
--- a/fs/ntfs/iomap.c
+++ b/fs/ntfs/iomap.c
@@ -660,23 +660,22 @@ static int ntfs_write_da_iomap_begin_non_resident(struct inode *inode,
 	return err;
 }
 
-static int ntfs_write_iomap_begin_resident(struct inode *inode, loff_t offset,
+/* On success the caller holds mrec_lock while using inline_data. */
+static int ntfs_map_resident_data_for_write(struct inode *inode,
 		struct iomap *iomap)
 {
 	struct ntfs_inode *ni = NTFS_I(inode);
-	struct ntfs_inode *mrec_ni = ntfs_inode_is_named_stream(ni) ?
-			ntfs_base_inode(ni) : ni;
+	struct ntfs_inode *base_ni = ntfs_base_inode(ni);
+	struct ntfs_attr_search_ctx *ctx;
 	struct attr_record *a;
-	struct ntfs_attr_search_ctx *ctx = NULL;
 	u32 attr_len;
-	int err = 0;
-	char *kattr;
+	int err;
 
-	ctx = ntfs_attr_get_search_ctx(mrec_ni, NULL);
+	mutex_lock(&base_ni->mrec_lock);
+	ctx = ntfs_attr_get_search_ctx(base_ni, NULL);
 	if (IS_ERR(ctx)) {
 		err = PTR_ERR(ctx);
-		ctx = NULL;
-		goto out;
+		goto unlock;
 	}
 
 	err = ntfs_attr_lookup(ni->type, ni->name, ni->name_len,
@@ -684,30 +683,75 @@ static int ntfs_write_iomap_begin_resident(struct inode *inode, loff_t offset,
 	if (err) {
 		if (err == -ENOENT)
 			err = -EIO;
-		goto out;
+		goto put_ctx;
 	}
 
 	a = ctx->attr;
-	/* The total length of the attribute value. */
+	if (a->non_resident) {
+		err = -EIO;
+		goto put_ctx;
+	}
 	attr_len = le32_to_cpu(a->data.resident.value_length);
-	kattr = (u8 *)a + le16_to_cpu(a->data.resident.value_offset);
+	if (!attr_len || (iomap->length && attr_len != iomap->length)) {
+		err = -EIO;
+		goto put_ctx;
+	}
 
 	iomap->type = IOMAP_INLINE;
-	iomap->inline_data = kattr;
+	iomap->inline_data = (u8 *)a + le16_to_cpu(a->data.resident.value_offset);
 	iomap->offset = 0;
 	iomap->length = attr_len;
-	iomap->private = mrec_ni;
 
-out:
-	if (ctx)
-		ntfs_attr_put_search_ctx(ctx);
-
-	if (err)
-		mutex_unlock(&mrec_ni->mrec_lock);
+	/* Writeback takes mrec_lock before writing the record. */
+	mark_mft_record_dirty(ctx->ntfs_ino);
+put_ctx:
+	ntfs_attr_put_search_ctx(ctx);
+	if (!err)
+		return 0;
+unlock:
+	mutex_unlock(&base_ni->mrec_lock);
 
 	return err;
 }
 
+static struct folio *ntfs_resident_write_get_folio(struct iomap_iter *iter,
+		loff_t pos, unsigned int len)
+{
+	struct folio *folio = iomap_get_folio(iter, pos, len);
+	int err;
+
+	if (IS_ERR(folio))
+		return folio;
+
+	/*
+	 * iomap prefaults the source before this callback and copies with
+	 * faults disabled afterwards.
+	 * Take mrec_lock after the folio lock, as on the read path.
+	 */
+	err = ntfs_map_resident_data_for_write(iter->inode, &iter->iomap);
+	if (err) {
+		folio_unlock(folio);
+		folio_put(folio);
+		return ERR_PTR(err);
+	}
+	return folio;
+}
+
+static void ntfs_resident_write_put_folio(struct inode *inode, loff_t pos,
+		unsigned int copied, struct folio *folio)
+{
+	struct ntfs_inode *base_ni = ntfs_base_inode(NTFS_I(inode));
+
+	mutex_unlock(&base_ni->mrec_lock);
+	folio_unlock(folio);
+	folio_put(folio);
+}
+
+static const struct iomap_write_ops ntfs_resident_write_ops = {
+	.get_folio = ntfs_resident_write_get_folio,
+	.put_folio = ntfs_resident_write_put_folio,
+};
+
 static int ntfs_write_iomap_begin_non_resident(struct inode *inode, loff_t offset,
 					       loff_t length, unsigned int flags,
 					       struct iomap *iomap, int ntfs_iomap_flags)
@@ -733,19 +777,24 @@ static int __ntfs_write_iomap_begin(struct inode *inode, loff_t offset,
 				    struct iomap *iomap, int ntfs_iomap_flags)
 {
 	struct ntfs_inode *ni = NTFS_I(inode);
-	struct ntfs_inode *mrec_ni;
 
 	if (NVolShutdown(ni->vol))
 		return -EIO;
 
-	if (!NInoNonResident(ni)) {
-		mrec_ni = ntfs_inode_is_named_stream(ni) ?
-				ntfs_base_inode(ni) : ni;
-		mutex_lock(&mrec_ni->mrec_lock);
-		return ntfs_write_iomap_begin_resident(inode, offset, iomap);
+	if (NInoNonResident(ni))
+		return ntfs_write_iomap_begin_non_resident(inode, offset, length,
+				flags, iomap, ntfs_iomap_flags);
+
+	if (ntfs_iomap_flags & NTFS_IOMAP_FLAGS_BEGIN) {
+		/* Map the resident data later, in ->get_folio(). */
+		if (offset >= ni->data_size)
+			return -EIO;
+		iomap->type = IOMAP_INLINE;
+		iomap->offset = 0;
+		iomap->length = ni->data_size;
+		return 0;
 	}
-	return  ntfs_write_iomap_begin_non_resident(inode, offset, length, flags,
-						    iomap, ntfs_iomap_flags);
+	return ntfs_map_resident_data_for_write(inode, iomap);
 }
 
 static int ntfs_write_iomap_begin(struct inode *inode, loff_t offset,
@@ -756,30 +805,32 @@ static int ntfs_write_iomap_begin(struct inode *inode, loff_t offset,
 			NTFS_IOMAP_FLAGS_BEGIN);
 }
 
-static int ntfs_write_iomap_end_resident(struct inode *inode, loff_t pos,
-					 loff_t length, ssize_t written,
-					 unsigned int flags, struct iomap *iomap)
-{
-	struct ntfs_inode *base_ni = iomap->private;
+static DEFINE_IOMAP_ITER_NEXT(ntfs_write_iomap_next, ntfs_write_iomap_begin);
 
-	mark_mft_record_dirty(base_ni);
-	mutex_unlock(&base_ni->mrec_lock);
-	return written;
+ssize_t ntfs_file_buffered_write(struct kiocb *iocb, struct iov_iter *from)
+{
+	const struct iomap_write_ops *ops = &ntfs_iomap_folio_ops;
+	struct inode *inode = file_inode(iocb->ki_filp);
+
+	/* The inode lock serializes changes to residency. */
+	if (!NInoNonResident(NTFS_I(inode)))
+		ops = &ntfs_resident_write_ops;
+	return iomap_file_buffered_write(iocb, from, ntfs_write_iomap_next, ops,
+					 NULL);
 }
 
 static int ntfs_write_iomap_end(struct inode *inode, loff_t pos, loff_t length,
 				ssize_t written, unsigned int flags,
 				struct iomap *iomap)
 {
-	if (iomap->type == IOMAP_INLINE)
-		return ntfs_write_iomap_end_resident(inode, pos, length,
-						     written, flags, iomap);
+	if (iomap->type == IOMAP_INLINE) {
+		struct ntfs_inode *base_ni = ntfs_base_inode(NTFS_I(inode));
+
+		mutex_unlock(&base_ni->mrec_lock);
+	}
 	return written;
 }
 
-DEFINE_IOMAP_ITER_NEXT_END(ntfs_write_iomap_next, ntfs_write_iomap_begin,
-		ntfs_write_iomap_end);
-
 static int ntfs_page_mkwrite_iomap_begin(struct inode *inode, loff_t offset,
 				  loff_t length, unsigned int flags,
 				  struct iomap *iomap, struct iomap *srcmap)
diff --git a/fs/ntfs/iomap.h b/fs/ntfs/iomap.h
index fec8b907c48f..726bd3e5f0f1 100644
--- a/fs/ntfs/iomap.h
+++ b/fs/ntfs/iomap.h
@@ -12,12 +12,12 @@
 #include "volume.h"
 #include "inode.h"
 
-DECLARE_IOMAP_ITER_NEXT(ntfs_write_iomap_next);
 DECLARE_IOMAP_ITER_NEXT(ntfs_read_iomap_next);
 DECLARE_IOMAP_ITER_NEXT(ntfs_seek_iomap_next);
 DECLARE_IOMAP_ITER_NEXT(ntfs_page_mkwrite_iomap_next);
 DECLARE_IOMAP_ITER_NEXT(ntfs_dio_iomap_next);
 extern const struct iomap_writeback_ops ntfs_writeback_ops;
 extern const struct iomap_write_ops ntfs_iomap_folio_ops;
+ssize_t ntfs_file_buffered_write(struct kiocb *iocb, struct iov_iter *from);
 extern int ntfs_dio_zero_range(struct inode *inode, loff_t offset, loff_t length);
 #endif /* _LINUX_NTFS_IOMAP_H */
-- 
2.34.1

