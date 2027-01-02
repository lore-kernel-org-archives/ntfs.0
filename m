Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798895672;
	b=xl3YHbaAnzOX8UU3VxOLuhRA7zM20wE7ZA6qKYF5JDYyxY4y3l7PGDDGCSBQD8qjJv8C
	 WbJ96pCGIQbgbxx4+YidH0W6jjy2Sv5NXGKjuF0od+HlSQyEEaSiIuffhHuUn3Ah7zHvX
	 XM/88PDD8nvqd1vNpQQ+sP+FMJm45y4Sd9pYG2NeEtn0OAjyaB3IzjeZvjvPkkgx4ZK0+
	 /6/oOnHRxFcIkSkz34HmnT8NeV6QxwpT2CPLZ1uKgCdSTUJRkKmzYnwcbf4ezDvWwk5bV
	 xMe0rMmDSRZYE3jK7dwpH+bBxauoVeNgAvoElHBAokFM+D03fz7TXhTeid7BqmzfSqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798895672;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cqbcEbVhM7mVbv1SN4uzKYmdpHtAt9+m0TlAWur1oNI=;
	b=NzzpgVKkXp0TwRBphnHEC0ai3ghGC8iEdB98FOX8dNZ2IMhfIGljxdLSqirEZ1+OTWty
	 thKroOxRAXGvLgFLSdkdiDIgFqM0QxRQwmG/O/xIY0uZ1Z+GSSDZuZlFuiUdMf3Da2akj
	 9QDbVUqG6rCsKbcFFuzjKmWRylFX9Cst53q9qbfwHmElOu6qZA5x7Hdyuc3+zur9ZQNUq
	 pFAGV8YQvYDpUI5+QW7MhYnnrRl4u0EPFD1OlSStTTHFoA/pHq7soAUS24im+mbwM0VEt
	 BIKa1Rb5isIBuvDG1UmGDHq2D87SvIUclxemTBXIxAHD+VuIqy/WeR/ZzKrXAFnO/Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="T/jvHdK0";
	arc=none smtp.remote-ip=95.215.58.220
Received: from out-220.mta1.migadu.com (out-220.mta1.migadu.com [95.215.58.220])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0930B606A31F
	for <ntfs@lists.linux.dev>; Sat,  2 Jan 2027 13:14:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0930B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=T/jvHdK0
X-Envelope-To: ntfs@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=LKwtbI2UpJ0bK3Upz57F3Tu9SrAOm8TKXJD7j8wrKiI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798895669; v=1; x=1799500469;
 b=T/jvHdK0FgbQ24wlJ6LZXoUTykrDJoR6VTFGjJuwIJgWEkeF36eS9UYpK9ZFUhZK7If6FtTy
 /hw+IDfQY0O2O8DVS4Vi6epEtViBUaxYxZLijbk6ULzL+MM2uVOhLEOZvTJkBZOhpBNqtI8V/k+
 50mqvunk9/z0b5iKD4JPlLq4=
X-Envelope-To: ntfs@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 46833bd8b0821a5d;
	Sat, 02 Jan 2027 13:14:29 +0000
X-Mizu-Trace-ID: 46833bd8b0821a5d
X-Migadu-Flow: FLOW_OUT
From: baolin.liu@linux.dev
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v7 5/9] ntfs: serialize compression changes with file access
Date: Sat,  2 Jan 2027 21:13:46 +0800
Message-ID: <20270102131350.4075350-6-baolin.liu@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102131350.4075350-1-baolin.liu@linux.dev>
References: <20270102131350.4075350-1-baolin.liu@linux.dev>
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
Check whether direct I/O is allowed under the inode lock, and fail a
write fault on a compressed file before the timestamps are updated.
Existing VMAs can still read; mmap of a compressed file stays
unsupported. The folio order limits of the mapping are left alone.

Fixes: fc053f05ca28 ("ntfs: add reparse and ea operations")
Signed-off-by: Baolin Liu <liubaolin@kylinos.cn>
---
 fs/ntfs/ea.c   |  7 +++++++
 fs/ntfs/file.c | 19 +++++++++++--------
 2 files changed, 18 insertions(+), 8 deletions(-)

diff --git a/fs/ntfs/ea.c b/fs/ntfs/ea.c
index f0ae55a83b..4162a8d68c 100644
--- a/fs/ntfs/ea.c
+++ b/fs/ntfs/ea.c
@@ -969,9 +969,16 @@ static int ntfs_setxattr(const struct xattr_handler *handler,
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
index a2a5fe1779..f7cb7fc846 100644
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
@@ -1137,9 +1138,6 @@ ssize_t ntfs_file_write_iter(struct kiocb *iocb, struct iov_iter *from)
 		return -EOPNOTSUPP;
 	}
 
-	if (NInoCompressed(ni) && iocb->ki_flags & IOCB_DIRECT)
-		return -EOPNOTSUPP;
-
 	if (iocb->ki_flags & IOCB_NOWAIT) {
 		if (!inode_trylock(vi))
 			return -EAGAIN;
@@ -1147,6 +1145,11 @@ ssize_t ntfs_file_write_iter(struct kiocb *iocb, struct iov_iter *from)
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
@@ -1278,7 +1281,7 @@ static vm_fault_t ntfs_filemap_page_mkwrite(struct vm_fault *vmf)
 	int err;
 	vm_fault_t ret;
 
-	if (NInoWofCompressed(NTFS_I(inode)))
+	if (NInoWofCompressed(NTFS_I(inode)) || NInoCompressed(NTFS_I(inode)))
 		return VM_FAULT_SIGBUS;
 
 	sb_start_pagefault(inode->i_sb);
-- 
2.53.0

