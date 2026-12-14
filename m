Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.96
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797233352;
	b=w3URn4Iwth4zk1kIvcQ5c1hBLYiAC6WC0UdhMXs5Z6s1iOA5Qe+GnfXRjwWiovwAAud/
	 ItbzHtz18/RLKRTRD+tlqABNa4K3Mh0VXWnHaCttwCg3qY1GVDwPHLuf95xzymjzuG0r6
	 xHZniYvdXEAHxg9ua00yXRx+UyqqcXl0xtRfVDC6XAWqIZ5hciCWc6V3jC3g0PzJLvGBa
	 dPdsw4lEIxkk2F0OJCFcAYy61K930s+o0ozD6In+M/bDnZfQefar1utE20OXS3hb1zm+q
	 5t+HG82QVTAtztjsM9hLdJDMElPN1TmnyZI2dEt72ZdZAOhJ9dLoo/KRDRmsq4Gp1bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233352;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QFXNZZtVgT8rDQitcK/CFnk28SgFXBBLJ2XIjH6bo5I=;
	b=IRJZRfmWTgNNzVMxz0Us2CaPIlkVt7dPs3uYIvCH2/XNssRjkcKs1lIfr+pe41mli4oV
	 zDeDt2K1uuq1ftK6vPu/8RXAqrIj30NoapU0lFoD0HA+1GpBpycl9x6p8FwL3OXq8RRjC
	 Bny/omMxjBr7ANifl9gdx0xE5kOWfV3FXrBMkpfhVjoL1v2ZsHOW8kgkuM39iIey2mT30
	 jYPmaG8gGZLuLy2kG52UnrK3vRxasWnA88tI2IR8HyNVlPLddZDBBKvdNMgwN9ok38aCT
	 hLoXvOJmS1Ten1eL4S9Whyy9rFU3oays6jO61JatuYgXrYuRyLEJQ5bMR5J5XByxjSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=BfQzmu7X;
	arc=none smtp.remote-ip=95.215.58.96
Received: from mta1.migadu.com (out-96.mta1.migadu.com [95.215.58.96])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D543B60A6F50
	for <ntfs@lists.linux.dev>; Mon, 14 Dec 2026 07:29:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D543B60A6F50
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=BfQzmu7X
X-Envelope-To: ntfs@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=l5KNg6X6cAK97HCAbDRwgYfJmKJV5Y/9GTrh2/VY4CY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797233349; v=1; x=1797838149;
 b=BfQzmu7XZCehfo+kh2TfG0hd6JpVpE+EMg8VCsSB6XS146mROAJ4izzbTxFMMnR/6jpv4GoJ
 F9A0ZQkZKa5vREuajbhjaKMoUx8nGVypdVWgogW3K9eAPJahKD7SLstNjm6ez+/TPqB0yn4tPYv
 G5LIjiuqfNL+44Gz9KNtZfr4=
X-Envelope-To: ntfs@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id bf92849e912ec139;
	Mon, 14 Dec 2026 07:29:09 +0000
X-Mizu-Trace-ID: bf92849e912ec139
X-Migadu-Flow: FLOW_OUT
From: baolin.liu@linux.dev
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v2 6/9] ntfs: serialize compression changes with file access
Date: Mon, 14 Dec 2026 15:28:15 +0800
Message-ID: <20261214072818.1026045-7-baolin.liu@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261214072818.1026045-1-baolin.liu@linux.dev>
References: <20261214072818.1026045-1-baolin.liu@linux.dev>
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

Link: https://sashiko.dev/#/patchset/20261203040352.1161120-1-liubaolin12138%40163.com
Signed-off-by: Baolin Liu <liubaolin@kylinos.cn>
---
 fs/ntfs/ea.c   |  7 +++++++
 fs/ntfs/file.c | 25 ++++++++++++++++---------
 2 files changed, 23 insertions(+), 9 deletions(-)

diff --git a/fs/ntfs/ea.c b/fs/ntfs/ea.c
index 64c9f81b7c..0b0b060527 100644
--- a/fs/ntfs/ea.c
+++ b/fs/ntfs/ea.c
@@ -950,9 +950,16 @@ static int ntfs_setxattr(const struct xattr_handler *handler,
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

