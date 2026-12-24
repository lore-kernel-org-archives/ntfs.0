Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.26
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798130463;
	b=oGHJVWvnbYzbA2YrgjkLx1K29jCKJYUCkEjIUtMe6py/I5o1mJ+S1TkJPLGQEqt57BA+
	 K2xW1efLVU5/D79/BF/SCijztyTvsUAixBCzddsiu1LYBBlDD7FbHCk51KwFN+5Tv+Uvs
	 mQT22x747Dw8iD+ZzXKNOvGrQB1L7apwTLZ2wefxA5O93UKOmzXMLKqzBBJyeNIxZLUmx
	 jiSFoohsBkNHw9S8+A0sCPdE8TcsJLNnsr+5LMzajrMNcVr+cmaHazU83qbH+DRG/X0j7
	 4E4gZVMNNzzX19o2sEPpOHTYyigUYDaxL84FrWtYArKDRIkN/mAwq5o4cionCDb+sVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798130463;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XUC6r1vB+eejqghiCftTwf8f/74SiIry726BAYofOQw=;
	b=kWezo51dQ/9lQG+gk7u9VUBo0UgabVmNllNaSYEkiT7YRYFoyrUJrxGX5+9kTqfoqbkv
	 AeghT5zEu7FPk2RewHCUBNokDsToOliSqMNLQ5m3Yx2IFfq+J/W8fvI6q+VlsT63ootlp
	 OGQzgs2qRHWJVm3Wx5pQmEo34tUTUjh7FLzk/EybZ6l91uhNtRk+WDaRPKyd8fUyL0n/Z
	 G4qxGNQ8NXtZdXt6JAk8PGYmgP12Yc/ddT+KYt1Gl/qflZZq+4VP8C4QEUdWlV4eRoqEt
	 4676WcmkHT7T9MwIiJWrxu6xJlUqaBIPfJ/9HNPvlGd3MdVarydgK7sDnO3rGTbYBtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VWixKqCQ;
	arc=none smtp.remote-ip=91.218.175.26
Received: from out-26.mta0.migadu.com (out-26.mta0.migadu.com [91.218.175.26])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDB24606A31A
	for <ntfs@lists.linux.dev>; Thu, 24 Dec 2026 16:41:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDB24606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VWixKqCQ
X-Envelope-To: ntfs@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=m1wl4e6v/FfmtJWvJBj0jGDL8ap/adTeqFNjNfpUBiQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798130461; v=1; x=1798735261;
 b=VWixKqCQJ8MpOlbCnjgRfziVqx99LpJXkZMx/3Eb5uVcDRdBfaLXg73IoJVIXjioLaNscnuA
 soAZxiUg+jm6HPIfygrDdIlTMS3HfSagRk83gLD+6X0RhleHlh3J9KZ4jE7CHjUUAHL8LJH8QO2
 /XjwTe/Q8sZcMwn513WWntHA=
X-Envelope-To: ntfs@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id e02c61907224a7ae;
	Thu, 24 Dec 2026 16:41:00 +0000
X-Mizu-Trace-ID: e02c61907224a7ae
X-Migadu-Flow: FLOW_OUT
From: baolin.liu@linux.dev
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v5 06/10] ntfs: serialize compression changes with file access
Date: Fri, 25 Dec 2026 00:39:52 +0800
Message-ID: <20261224163956.715504-7-baolin.liu@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224163956.715504-1-baolin.liu@linux.dev>
References: <20261224163956.715504-1-baolin.liu@linux.dev>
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

An empty file can change native compression through system.ntfs_attrib
or system.ntfs_attrib_be while a VMA still references its page cache.
Serialize the update with faults using the mapping invalidate lock.
Discard cached data only when the data stream's compression state changes;
the standard-information flags can disagree with that state.

Check direct-I/O eligibility under the inode lock. Reject write faults
on compressed files before updating timestamps, and recheck under the
invalidate lock for concurrent transitions. Retained VMAs can still read;
new mmap requests for compressed files remain unsupported.

Keep the mapping's folio-order limits unchanged after initialization.

Fixes: fc053f05ca28 ("ntfs: add reparse and ea operations")

Signed-off-by: Baolin Liu <liubaolin@kylinos.cn>
---
 fs/ntfs/ea.c   |  7 +++++++
 fs/ntfs/file.c | 25 ++++++++++++++++---------
 2 files changed, 23 insertions(+), 9 deletions(-)

diff --git a/fs/ntfs/ea.c b/fs/ntfs/ea.c
index c3066941f3..472da02457 100644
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
index b40eccd1ae..e1b077d320 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -750,11 +750,12 @@ ssize_t ntfs_file_read_iter(struct kiocb *iocb, struct iov_iter *to)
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
@@ -1109,15 +1110,17 @@ ssize_t ntfs_file_write_iter(struct kiocb *iocb, struct iov_iter *from)
 		return -EOPNOTSUPP;
 	}
 
-	if (NInoCompressed(ni) && iocb->ki_flags & IOCB_DIRECT)
-		return -EOPNOTSUPP;
-
 	if (iocb->ki_flags & IOCB_NOWAIT) {
 		if (!inode_trylock(vi))
 			return -EAGAIN;
 	} else
 		inode_lock(vi);
 
+	if (NInoCompressed(ni) && iocb->ki_flags & IOCB_DIRECT) {
+		ret = -EOPNOTSUPP;
+		goto out_lock;
+	}
+
 	ret = generic_write_checks(iocb, from);
 	if (ret <= 0)
 		goto out_lock;
@@ -1226,7 +1229,7 @@ static vm_fault_t ntfs_filemap_page_mkwrite(struct vm_fault *vmf)
 	int err;
 	vm_fault_t ret;
 
-	if (NInoWofCompressed(NTFS_I(inode)))
+	if (NInoWofCompressed(NTFS_I(inode)) || NInoCompressed(NTFS_I(inode)))
 		return VM_FAULT_SIGBUS;
 
 	sb_start_pagefault(inode->i_sb);
@@ -1246,7 +1249,11 @@ static vm_fault_t ntfs_filemap_page_mkwrite(struct vm_fault *vmf)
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

