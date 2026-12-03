Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796270843;
	b=f2GrX3CmtKRHXk1AX7/i4T+9/4hDSUKcYVmL0hLxMxuNcdPvR3dZbxGAApRuEzET7NEH
	 0nXejiu7Hu6a8zr7WQAfvf66WqDS8+M6lN36Y9i93zFlbcWQWjPmjZeDJK2MUFykYhic0
	 99whO3GfIiCk96yZZVsRm/pcjFfpMgWxAejqqkCg+jUTHY5C2U+2s+ozITps3jLPBybX7
	 c4LcAoihVOrU6Hi5S83BIWF4UbOj0iD7dXEyD2ICDLj61VSFrnGKSwu6SK/41mg7pnkG6
	 sfP8RteLK7/DWlbiZ21PC+0Rllja1cN8rRx+Cy1yHpLthV2T17yf4I8tC6sTXvdnx+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796270843;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=2NRw+QVAAUewOVLpXEqYnLEWXxD3N938jiPK9QjL5jE=;
	b=QDU1xnvZqeVcWl7YsqnnCHjxpMoxEl1baykhoxxS533RKCUSd9x+gCJQVbifxudvcSui
	 6hdGFM3uEvTHqHykauTe/95LH+a2REDUXRSvyF9TpkfB21j25l8oWFy0eGN7WwPBajBKI
	 lb0y7zYyFq+vCTAkFhSJQBCK0eDg/gAFMEG5CsAqWsogaPjK45NKpltw5mZ4LudOdSOLs
	 mkBgGBIRwKUDcULSriTQ5sehggFrp+cQI+/TGNT6DWQk8Qd/ELLV9srj2ipTwAganGVE+
	 oQgicK6ZJnv6/dvAL/iJw50pKDX94f0lvjn0kZrssw6DOzC1OSv113jYSM1T1FmJ5Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=qP9JnoSa;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B796606A32C
	for <ntfs@lists.linux.dev>; Thu,  3 Dec 2026 04:07:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B796606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=qP9JnoSa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=2N
	Rw+QVAAUewOVLpXEqYnLEWXxD3N938jiPK9QjL5jE=; b=qP9JnoSatobdxhRgx7
	cFbbasQgpE2tj9HUbmX4xN2X2cyyOVjFNmxuP+A0CHj9d1m3FviNxY4ChaQF6Dz+
	o1a4LzIi6oeieytUeVdXqRqQin/mUT8gNtpLG6SdjDl/EzbSxUIMyz7Z3d36eKBw
	KaCgRhfzM/0AF3/g2+TlKGJbE=
Received: from liubaolin-ROG-Strix-G713PV-G713PV (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wD33yfs6hBrK9w8MA--.17535S3;
	Thu, 03 Dec 2026 12:07:10 +0800 (CST)
From: Baolin Liu <liubaolin12138@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v1 09/13] ntfs: serialize compression changes with file access
Date: Thu,  3 Dec 2026 12:03:48 +0800
Message-ID: <20261203040352.1161120-10-liubaolin12138@163.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203040352.1161120-1-liubaolin12138@163.com>
References: <20261203040352.1161120-1-liubaolin12138@163.com>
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
X-CM-TRANSID:_____wD33yfs6hBrK9w8MA--.17535S3
X-Coremail-Antispam: 1Uf129KBjvJXoWxZryxuFy8Cr43uryDCF45KFg_yoW5Kr1Dpr
	ZIkFy5Kr4xX347WrZ2kr4DXa15uw18G3y8Zry5G3W8A3WkGrn3Ka18tFn2qF4rJFyfA3yD
	WF4UtFWDGrWYv3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j7xhdUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6g7Un2sQ6u4YrwAA3n

From: Baolin Liu <liubaolin@kylinos.cn>

An empty file can change native compression through system.ntfs_attrib
or system.ntfs_attrib_be while a VMA still references its page cache.
Serialize the attribute update with faults using the mapping invalidate
lock, and discard the old cache after a successful compression change.

Check direct-I/O eligibility under the inode lock so compression cannot
change between the check and the operation. Return SIGBUS for writes
through shared writable VMAs retained across compression enablement;
iomap must not write compressed data. Retained VMAs can still read, while
new mmap requests for compressed files remain unsupported.

Keep the mapping's folio-order limits unchanged after initialization.

Fixes: fc053f05ca28 ("ntfs: add reparse and ea operations")
Signed-off-by: Baolin Liu <liubaolin@kylinos.cn>
---
 fs/ntfs/ea.c   |  7 +++++++
 fs/ntfs/file.c | 23 +++++++++++++++--------
 2 files changed, 22 insertions(+), 8 deletions(-)

diff --git a/fs/ntfs/ea.c b/fs/ntfs/ea.c
index 08a053be3e30..3f88baa8ff15 100644
--- a/fs/ntfs/ea.c
+++ b/fs/ntfs/ea.c
@@ -950,9 +950,16 @@ static int ntfs_setxattr(const struct xattr_handler *handler,
 			goto out;
 
 		if (S_ISREG(inode->i_mode)) {
+			bool compression_changed = (ni->flags ^ fattr) &
+						   FILE_ATTR_COMPRESSED;
+
+			filemap_invalidate_lock(inode->i_mapping);
 			mutex_lock(&ni->mrec_lock);
 			err = ntfs_new_attr_flags(ni, fattr);
 			mutex_unlock(&ni->mrec_lock);
+			if (!err && compression_changed)
+				truncate_pagecache(inode, 0);
+			filemap_invalidate_unlock(inode->i_mapping);
 			if (err)
 				goto out;
 		}
diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index 4a837c599c82..f78405bd373f 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -708,11 +708,12 @@ ssize_t ntfs_file_read_iter(struct kiocb *iocb, struct iov_iter *to)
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
@@ -867,15 +868,17 @@ ssize_t ntfs_file_write_iter(struct kiocb *iocb, struct iov_iter *from)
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
@@ -1012,7 +1015,11 @@ static vm_fault_t ntfs_filemap_page_mkwrite(struct vm_fault *vmf)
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

