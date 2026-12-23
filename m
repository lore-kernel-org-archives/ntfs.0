Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798010093;
	b=GR81gdTp3f+4HP9yVn7VhD7PALq7pmTieZfKiRKrEgz0XKp743eTzdIu9phoSBv5jJ3v
	 IqQ1PvJKgeRmYIcWE8YxKP1fDbZ/n247Fy5gKc9vi5rnMSBFvCC7aZYfSd4+t4eYy2lyD
	 B44u3xf8DOGHAZTThXQ/xdGJLCltH5SEJix8zR7rQGNc2p7z9mQgSkGKJZnmxNh8m7WcF
	 viTz0WkVY3tpc1wjhP3/OHCR0TF5rkafNZc0cRiRTgbvgEHWIF9y2DdBNLY3cr9+oWY4h
	 ZEzu++vjUQ+Nrb+BdGcp4l2eCGJHjuMAegjilqazpJQRp5ZxgUkWrxnf4ymC8BQDC+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798010093;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5zBDU/OR1DyOw3lsuEgW/JjgKrCjjP8lQbymlYdLwho=;
	b=vsWEfe1sEVG/aiQCTYqkYIX+rFgcKY8tH0ppBdkepQfs07IQJAf4dywdpgzkIply+CQ3
	 1VU3fuZgUi9Ithd96lX8uYQuqHjNqacxghEatjb5Fc943kmj3CN0BgUlofAg4viMigA5b
	 /YZID1IjUFhwpBVSthibXzzZ2ut1osLFj4osuAqciTkztpHkukjzELYMxsAqY6Zxf7Ta1
	 pwqweZ7+KzrVhBzgMa2AVPDRTcN/z83VxRabuCjkDNPC6ZoyaWXbTSzTjUJP6kdhmulL6
	 DxoLeHyRSq9rG53tQ19lUZwXT1LsUD3WN57plpbO6GnBOKqdaIUvT2Trkf6dNjUtOug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jtpHnot5;
	arc=none smtp.remote-ip=91.218.175.163
Received: from mta0.migadu.com (out-163.mta0.migadu.com [91.218.175.163])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94A0E606A31A
	for <ntfs@lists.linux.dev>; Wed, 23 Dec 2026 07:14:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94A0E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jtpHnot5
X-Envelope-To: ntfs@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=Bni5MQVDch+CCshl6ttaOze1UrD2Qhg2cgAhsCdx88A=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798010090; v=1; x=1798614890;
 b=jtpHnot5wQmPCHTwE9CLLLDSLnNVun+flx6IjM8T2TahTEC1WiQIRNpL7GuW+RnGKDR9qFUF
 RFHUJc/ayGgu9omJXTKFvpd9YROmMGv9dfC4h1AhhDS9iQUrfjxuba0Uo1l3FbE2cOUokaFSa29
 NFlGBEjbwL96HAXz/kEdRcHE=
X-Envelope-To: ntfs@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 29a34c61ae79e195;
	Wed, 23 Dec 2026 07:14:50 +0000
X-Mizu-Trace-ID: 29a34c61ae79e195
X-Migadu-Flow: FLOW_OUT
From: baolin.liu@linux.dev
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v4 06/10] ntfs: serialize compression changes with file access
Date: Wed, 23 Dec 2026 15:14:20 +0800
Message-ID: <20261223071424.2567274-7-baolin.liu@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261223071424.2567274-1-baolin.liu@linux.dev>
References: <20261223071424.2567274-1-baolin.liu@linux.dev>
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
index 63c705a01d..b29b9f51b5 100644
--- a/fs/ntfs/ea.c
+++ b/fs/ntfs/ea.c
@@ -959,9 +959,16 @@ static int ntfs_setxattr(const struct xattr_handler *handler,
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
index b666c283f6..40ad460148 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -739,11 +739,12 @@ ssize_t ntfs_file_read_iter(struct kiocb *iocb, struct iov_iter *to)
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
@@ -1097,15 +1098,17 @@ ssize_t ntfs_file_write_iter(struct kiocb *iocb, struct iov_iter *from)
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
@@ -1214,7 +1217,7 @@ static vm_fault_t ntfs_filemap_page_mkwrite(struct vm_fault *vmf)
 	int err;
 	vm_fault_t ret;
 
-	if (NInoWofCompressed(NTFS_I(inode)))
+	if (NInoWofCompressed(NTFS_I(inode)) || NInoCompressed(NTFS_I(inode)))
 		return VM_FAULT_SIGBUS;
 
 	sb_start_pagefault(inode->i_sb);
@@ -1234,7 +1237,11 @@ static vm_fault_t ntfs_filemap_page_mkwrite(struct vm_fault *vmf)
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

