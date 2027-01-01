Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798799710;
	b=ow2syGYkij9U0cJ10voWWwa3qNCu5+XROSEoSo0s7fr3gt8VT9eyh7cDxruffA9K7wQB
	 5W1Le92usv6jlEBSCRshjTBI3EPTsIwWNFim/3Qb+pKmvCoKFqK1dGshLfdPIp6tw/v6X
	 AgWObfGiinw2qwN9sZ4hohfLjduJqtboFNPscMi2uHvmCJLYy6V8KL1ZneaEkh/rlBadJ
	 vgGQXKV1fKkTKotnHIsLkb2Jso90tJApLL4d+QT7NAqGnAJERYl3Qqo3x7ZRHlA2b4+VV
	 sC83UqVOrufc5u8FnHMnEzlzBa8OnQhj1p27QLJwcJElM66PQobiusBnfPmjnpM++lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798799710;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Bzz96VY2xJ/FdAlfgUAu1oZQA7iH+Sqi9YoobyTt9RE=;
	b=LQ7XRu4XVlusc5wP2dsVxALAnfRPO0TTQbbYhChM89dJcK6ssFHEtvTvDamgDXBMXNZw
	 4EQyfo9tp8CnzpTyWUetpbB25BL7U3eFmI9t+OiUiHGMdRIZeUTpDv4SCKDA7ch3CzVXp
	 /agOt0PNyb9cww38Lc7foza+7krCVWKOU87f9n76avtmuVbABAUWjMLFAZ3BeF/hXeZI2
	 /W6qz2xYDXTvuCzDftA2jWguKaxQpDEo7uNkSdxknpk1UZM6fdIGfKg0PWAf5FyE5sDNE
	 5Pj9H8r/pFL4ZiLj5TNPEJXwbamixvSfp/t2+aKLRsmWO73A8FkxaMuujcriHQOk79g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TIxECmAv;
	arc=none smtp.remote-ip=91.218.175.20
Received: from out-20.mta0.migadu.com (out-20.mta0.migadu.com [91.218.175.20])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 811D3606A31F
	for <ntfs@lists.linux.dev>; Fri,  1 Jan 2027 10:35:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 811D3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TIxECmAv
X-Envelope-To: ntfs@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=L0MQK7AQFB0XEDvWSDNsrYcmU7tIPJHoN8+VTY9b/8M=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798799706; v=1; x=1799404506;
 b=TIxECmAvOwHAwNd6qyZnnc7WDSavhnOgNq4RABwswXOn/mORCOUbzPN5kuifsBs8RvV9/62d
 dOjJ7ERy1gU1ka1rkK/yovm2UGD29Gbxw7o4nUYyaReMQKEI4qQGeTryyPfkwYrKpNNoQETKH4N
 cPRX05kTmDw6dSa6DpDQ6H14=
X-Envelope-To: ntfs@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 39f9f0d82bdfae2e;
	Fri, 01 Jan 2027 10:35:06 +0000
X-Mizu-Trace-ID: 39f9f0d82bdfae2e
X-Migadu-Flow: FLOW_OUT
From: baolin.liu@linux.dev
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v6 06/10] ntfs: serialize compression changes with file access
Date: Fri,  1 Jan 2027 18:34:23 +0800
Message-ID: <20270101103427.3388463-7-baolin.liu@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270101103427.3388463-1-baolin.liu@linux.dev>
References: <20270101103427.3388463-1-baolin.liu@linux.dev>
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

From: Baolin Liu <liubaolin@kylinos.cn>

system.ntfs_attrib and system.ntfs_attrib_be can change the native
compression of a file that still has VMAs on its page cache, and the
change was not serialized with page faults on it.

Hold the mapping invalidate lock while the attribute changes, and drop
the page cache when the compression state of the data stream changed.
Check whether direct I/O is allowed under the inode lock. A write fault
on a compressed file fails with SIGBUS before timestamps are updated,
and the check is repeated under the invalidate lock. Existing VMAs can
still read; mmap of a compressed file stays unsupported. The folio order
limits of the mapping are left alone.

Fixes: fc053f05ca28 ("ntfs: add reparse and ea operations")
Signed-off-by: Baolin Liu <liubaolin@kylinos.cn>
---
 fs/ntfs/ea.c   |  7 +++++++
 fs/ntfs/file.c | 25 ++++++++++++++++---------
 2 files changed, 23 insertions(+), 9 deletions(-)

diff --git a/fs/ntfs/ea.c b/fs/ntfs/ea.c
index 442404be6a..c67f613f65 100644
--- a/fs/ntfs/ea.c
+++ b/fs/ntfs/ea.c
@@ -960,9 +960,16 @@ static int ntfs_setxattr(const struct xattr_handler *handler,
 			goto out;
 
 		if (S_ISREG(inode->i_mode)) {
+			bool was_compressed;
+
+			filemap_invalidate_lock(inode->i_mapping);
+			was_compressed = NInoCompressed(ni);
 			mutex_lock(&ni->mrec_lock);
 			err = ntfs_new_attr_flags(ni, fattr);
 			mutex_unlock(&ni->mrec_lock);
+			if (!err && was_compressed != NInoCompressed(ni))
+				truncate_pagecache(inode, 0);
+			filemap_invalidate_unlock(inode->i_mapping);
 			if (err)
 				goto out;
 		}
diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index 3999da7d29..8d9ab35ed4 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -771,11 +771,12 @@ ssize_t ntfs_file_read_iter(struct kiocb *iocb, struct iov_iter *to)
 	if (NVolShutdown(NTFS_SB(sb)))
 		return -EIO;
 
-	if ((NInoCompressed(NTFS_I(vi)) || NInoWofCompressed(NTFS_I(vi)) ||
-	     NInoEncrypted(NTFS_I(vi))) && iocb->ki_flags & IOCB_DIRECT)
-		return -EOPNOTSUPP;
-
 	inode_lock_shared(vi);
+	if ((NInoCompressed(NTFS_I(vi)) || NInoWofCompressed(NTFS_I(vi)) ||
+	     NInoEncrypted(NTFS_I(vi))) && iocb->ki_flags & IOCB_DIRECT) {
+		ret = -EOPNOTSUPP;
+		goto inode_unlock;
+	}
 
 	if (iocb->ki_flags & IOCB_DIRECT) {
 		size_t count = iov_iter_count(to);
@@ -1145,9 +1146,6 @@ ssize_t ntfs_file_write_iter(struct kiocb *iocb, struct iov_iter *from)
 		return -EOPNOTSUPP;
 	}
 
-	if (NInoCompressed(ni) && iocb->ki_flags & IOCB_DIRECT)
-		return -EOPNOTSUPP;
-
 	if (iocb->ki_flags & IOCB_NOWAIT) {
 		if (!inode_trylock(vi))
 			return -EAGAIN;
@@ -1155,6 +1153,11 @@ ssize_t ntfs_file_write_iter(struct kiocb *iocb, struct iov_iter *from)
 		inode_lock(vi);
 
 retry:
+	if (NInoCompressed(ni) && iocb->ki_flags & IOCB_DIRECT) {
+		ret = -EOPNOTSUPP;
+		goto out_lock;
+	}
+
 	ret = generic_write_checks(iocb, from);
 	if (ret <= 0)
 		goto out_lock;
@@ -1277,7 +1280,7 @@ static vm_fault_t ntfs_filemap_page_mkwrite(struct vm_fault *vmf)
 	int err;
 	vm_fault_t ret;
 
-	if (NInoWofCompressed(NTFS_I(inode)))
+	if (NInoWofCompressed(NTFS_I(inode)) || NInoCompressed(NTFS_I(inode)))
 		return VM_FAULT_SIGBUS;
 
 	sb_start_pagefault(inode->i_sb);
@@ -1297,7 +1300,11 @@ static vm_fault_t ntfs_filemap_page_mkwrite(struct vm_fault *vmf)
 	 * exclusively while invalidating pagecache and changing extents.
 	 */
 	filemap_invalidate_lock_shared(mapping);
-	ret = iomap_page_mkwrite(vmf, ntfs_page_mkwrite_iomap_next, NULL);
+	/* A mapping created before an empty file was made compressed survives. */
+	if (NInoCompressed(NTFS_I(inode)))
+		ret = VM_FAULT_SIGBUS;
+	else
+		ret = iomap_page_mkwrite(vmf, ntfs_page_mkwrite_iomap_next, NULL);
 	filemap_invalidate_unlock_shared(mapping);
 	sb_end_pagefault(inode->i_sb);
 	return ret;
-- 
2.53.0

