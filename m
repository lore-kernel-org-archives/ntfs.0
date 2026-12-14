Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797235495;
	b=eLrBBIkAMb7fcl5Y/q05PBK6XhMWCP4qq+p8GJHc/usZgTzkuDBeKRGpoO3toKW4cNsd
	 BJzRItJxumm5K0BqEkhCl/erWtKWxA4GxI2TBoudZzeL3VUz8wQfRfu4xJYANJNexCaVV
	 j139s99Z24qZm1zLkdOYxlQxL2hSWC/lIDDI5dtoc+Y+/E2KGekoqz4tgVDFSOWMpx+u1
	 h+tEJpvkJ5WGQ/O3vgUeowsDlrJ3yAwVAIARf639vo8GOq2AL3nOCokIL1HQoOdHP+nfj
	 pzt94R0E3Ew1p5LYt4sUzv0nTehjL6E9WEv1XvjnmyxScyjy9HZeq4O5Vbk6o5VPmmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797235495;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cpj1cTon0BNI0q1ysGP88nAzwiBnnUAL/v8lCPJrkYI=;
	b=kK/Yq/XH04nbQcObdKZaQIaaDDlcbAhrd+pzJWE+w8EHaV0pOApwk2UYn1+zJBkx/EBr
	 U0EjSb8LSVVZZEYbbvCA762j5t8/nkqr/b4Pq5u/aiJrEGtZjZopve/K1lCcsMenw9P4E
	 +1sdLeT3Htg7QpFimoIydoQxiAN1kiJ3MySYKDbBjJurJ6qCsQO8SuzXSTA44PFtPwlpp
	 39vZHrWVnVhLezhMv44lflSH72b4gEVw+Xw8YmspG+5+GwmXuarBHOYNYYwVfNWiNjfmJ
	 Lic41eLQSDGv1V9ExpgowB/hNbt6wv6DbshcAHalWVitMmq7+4wzs2ZMXV1/evCPOWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nG7gtZol;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3DA0606A31D
	for <ntfs@lists.linux.dev>; Mon, 14 Dec 2026 08:04:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3DA0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nG7gtZol
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f0464dd6b6so14970885ad.1
        for <ntfs@lists.linux.dev>; Mon, 14 Dec 2026 00:04:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797235494; x=1797840294; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cpj1cTon0BNI0q1ysGP88nAzwiBnnUAL/v8lCPJrkYI=;
        b=nG7gtZolYSrUE95GvK7V9qJJuYBwpIcya5R7A+fMF/9Bc2Vcradsawv0cumALV1IPB
         tHZv7QyNkUseM23O08+MNbecFrAYc8ItGVPIX+YwJi5UsiZbZaGBz+y42uoZCL/WcCdb
         WA01oultW7D9Xc66xZoGRxBFUeJ474a6USaRAcFOb9q0MH7/VeL6PBVTLxfHxXMbmtTC
         kF0sBGJzwi+YjUGSVOHL6P8H6ZGCOz+6ujbf5zc7axY8aMBlzpOE8lRb/vT8uEGNxE4Z
         HmMTUljjhaOK93mRxTqnlblGH5mtKkELG4yV2DjYqo4Nd7LYIRxirzVd+Jl6Bh0Zpy/P
         VciQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797235494; x=1797840294;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cpj1cTon0BNI0q1ysGP88nAzwiBnnUAL/v8lCPJrkYI=;
        b=1beZeacZdYXZqPjWcwjbU7ZnyosPBbUfBsMGo1L2kwgPGEUMslpBI2lyOKZgjr2Y5q
         rKk6spEbpqR+Y+WrMQfKatwtusvJHyE+9VhdpZS4oNnIwUiXUNAvzeHoPwJCmVSSlMsB
         WBrc5mXOk0LOdik5E1mMbOoSS1AZkZQWT7W4SS4R21Kt59aL0hbjeKytAsEcXZ8iLSxw
         HQ6G9/4i/6dbA/PcK6xULzru9pdpi4XXSD7WhwrdnQyxabaDXAZ/Mf9VChIp+0U43yqm
         j4U5fD2B9OFlP0Ui1t3e7qzMrxEBoFHFiEjbstxX2sBiqi7zAqdXnN5VRGnAaJJOpDXE
         a28A==
X-Forwarded-Encrypted: i=1; AL+hErGIY/hJ2wAhwyz1zGAt4OFF+EYlVhWc7QIDTc3VRks4u39RD2SAK75lgdXIfG/kni68CbUb@lists.linux.dev
X-Gm-Message-State: AB4q+uEXPfsy6yvmwEVF8itXRS2O2iI3p4umKcko+IKDxn25MyLYnBjl
	wfchMmyfHK3IbOMhZQdkKjsYPOsv9/x9teBY5J3t063CF2Wag4YZBFeA
X-Gm-Gg: AZFdTZf5gCDTgxmIwwgrSa09W4/YitFV/sFAIdpZlnv0Blz235j0FA1TIDHQT/Z1ag4
	lVR5miWuwQAXSwQgWlG/SVcFiU11EsXTkje6IUMDenwPhZOp3jpdX93D/i7fOQMjPw/7JdlzvoS
	MvNXWWwQwgQ5zi3bU3Q19w+PzoPg2i9NMJz6Of4mIYIr3m4qF73a5oMhIp67DBtBMDL2abdVoVY
	Prm5bk2xdAlmMPC/7CLPRAyMXGEeT6mZfKXrEOYvhQHNBXCZAA7UaQ9rBGnuDXUG/3Ugbz5UW8V
	+yGdl5Q7/7XnsxjgYRARmp+KawgnLime4EvSwCd4TrVV+ImUXV+d+2WR9s17Mf9CHaXo4BJpGjd
	8/7hvgUIvAAHfWBsLpmFqSautxZGT20JOkcZk1ycKvUC10zdU430fMD7SEqg7VM8aNv9wgp3uwE
	bH0TiF3p8G1MLcsb6htHXW5GEVytFu1sHmOp8mxC1ILh6Nx7U5Ac/M8cgpdPbSIP32oAoFyKMAT
	VdDUAMhJg+IRTAQq+WFacrzlwuSTBx1og0tlYFA73Z6XxUWEXV4Ra4mBP+2REbzguRd887ATVQc
	b5xJiepvw04RKr3gM2Zk87NYCK8K78KC3QnwYvVt38AOAw==
X-Received: by 2002:a17:903:1207:b0:2ef:de2a:3bae with SMTP id d9443c01a7336-2f4a92b7c31mr42443685ad.30.1797235494183;
        Mon, 14 Dec 2026 00:04:54 -0800 (PST)
Received: from osman.mioffice.cn ([43.224.245.178])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3bba964sm34861465ad.75.2026.12.14.00.04.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:04:53 -0800 (PST)
From: Zhan Xusheng <zhanxusheng1024@gmail.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: liubaolin12138@163.com,
	ernest.borowski.git@proton.me,
	ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	zhanxusheng@xiaomi.com
Subject: [PATCH v8] ntfs: zero up to a page that a shared mapping makes writable
Date: Mon, 14 Dec 2026 16:04:49 +0800
Message-ID: <20261214080449.2666374-1-zhanxusheng1024@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: Zhan Xusheng <zhanxusheng@xiaomi.com>

A write fault on a page of a shared mapping moves the initialized size
to the end of that page.  If the page starts past the initialized size,
nothing zeroes the range in between.  With clusters larger than a page,
the allocated tail of the old last cluster then reads back whatever the
disk held.

For example, with 64K clusters, write 4K to a new file, map it 4M
MAP_SHARED, grow it to 4M with ftruncate() and store 8 bytes at 2M.
After msync() and a remount, [4K, 64K) holds old disk contents.

Zero the gap with ntfs_extend_initialized_size() before the fault, as a
write does.  The fault does not hold i_rwsem, so an O_DIRECT read could
read the gap from disk once the initialized size covers it.  Write the
zeroes back first, and check the writeback error sequence taken before
the zeroing, since a direct read that writes them back and fails clears
AS_EIO.  mmap() of a shared writable range extends the initialized size
without i_rwsem too, so do the same there.

A truncate can lower the file size, and the rollback of a failed write
the initialized size, after the fault looked at them, so check both
under the invalidate lock.

Fixes: b041ca562526 ("ntfs: update iomap and address space operations")
Cc: stable@vger.kernel.org
Signed-off-by: Zhan Xusheng <zhanxusheng@xiaomi.com>
---
v8:
- Wait for the write-back of the zeroes with filemap_fdatawait_range(),
  which clears AS_EIO and AS_ENOSPC, and take the error from the error
  sequence (Baolin).  v7 kept those bits, so after a failed write-back
  the next O_DIRECT read or hole punch of the file failed once with
  -EIO.  With v8 neither does, and an fd opened before the failure
  still gets -EIO from its next fsync().
- Advance the error sequence also when filemap_fdatawrite_range()
  fails (Sashiko).  v7 skipped it then, so the next fault reported the
  same error again.
- Check the initialized size under the invalidate lock and check it
  again after extending it (Sashiko).  The rollback of a failed write
  can lower it between an unlocked check and iomap_page_mkwrite(),
  which then moved it over the dropped range.  If it was lowered again
  after the extension, return VM_FAULT_NOPAGE so the fault is retried
  instead of looping.  I have no reproducer for the race; forcing that
  retry after every extension gives the same test results below.
- Skip compressed files in the fault, as the write path does, and have
  ntfs_extend_initialized_size() skip an attribute that a truncate made
  resident after the unlocked check.
- Clearing AS_EIO here can hide it from a concurrent
  filemap_write_and_wait_range() caller, as fsync() can.  fsync() on
  an fd opened before the failure still reports it through wb_err.
- Not changed, as answered on v6: the 32-bit torn read, and the
  write-back under mmap_lock in mmap().

v7: https://lore.kernel.org/all/20261212090157.2034968-1-zhanxusheng1024@gmail.com/
v6: https://lore.kernel.org/all/20261211072853.1659836-1-zhanxusheng1024@gmail.com/
v5: https://lore.kernel.org/all/20261208034021.349671-1-zhanxusheng1024@gmail.com/
v4: https://lore.kernel.org/all/20261205092448.3416486-1-zhanxusheng1024@gmail.com/
v3: https://lore.kernel.org/all/20261204035543.2835520-1-zhanxusheng1024@gmail.com/
v2: https://lore.kernel.org/all/20261201125126.1651071-1-zhanxusheng1024@gmail.com/
v1: https://lore.kernel.org/all/20261130030220.1100209-1-zhanxusheng1024@gmail.com/

Tested in a VM on ntfs-next b327e561ac1e with the free space filled
with a pattern first.  With 64K clusters, 0 old bytes for the example,
for a direct read racing the store or mmap(), and for Baolin's failed
write-back, where the store gets SIGBUS.  After that failure, with I/O
working again, in six orders: a direct read, a hole punch, fsync() on
a new fd and a second store succeed, fsync() on an older fd fails once.
The truncate race leaves 65536, and 200 gapped writes do no write I/O.
mmap, fsx, insert and collapse range, aio, partial O_DIRECT and the
short write cases match the base.  No lockdep or KASAN reports.

 fs/ntfs/file.c  | 41 +++++++++++++++++++++++++++++++---
 fs/ntfs/inode.c | 59 +++++++++++++++++++++++++++++++++++++++++++------
 fs/ntfs/inode.h |  4 ++--
 3 files changed, 92 insertions(+), 12 deletions(-)

diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index 5a041108cecf8..599d2cd30ce13 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -1164,13 +1164,13 @@ ssize_t ntfs_file_write_iter(struct kiocb *iocb, struct iov_iter *from)
 		ret = ntfs_expand_for_write(ni, end);
 		if (!ret && NInoNonResident(ni) && !NInoCompressed(ni) &&
 		    end > old_init_size)
-			ret = __ntfs_extend_initialized_size(vi, pos, end);
+			ret = __ntfs_extend_initialized_size(vi, pos, end, false);
 		filemap_invalidate_unlock(vi->i_mapping);
 		if (ret < 0)
 			goto out;
 	} else if (NInoNonResident(ni) && !NInoCompressed(ni) &&
 		   end > old_init_size) {
-		ret = ntfs_extend_initialized_size(vi, pos, end);
+		ret = ntfs_extend_initialized_size(vi, pos, end, false);
 		if (ret < 0)
 			goto out;
 	}
@@ -1211,6 +1211,9 @@ static vm_fault_t ntfs_filemap_page_mkwrite(struct vm_fault *vmf)
 	struct inode *inode = file_inode(vmf->vma->vm_file);
 	struct address_space *mapping = inode->i_mapping;
 	bool stream = ntfs_inode_is_named_stream(NTFS_I(inode));
+	loff_t pos, init_size;
+	unsigned long flags;
+	bool extended = false;
 	int err;
 	vm_fault_t ret;
 
@@ -1229,11 +1232,43 @@ static vm_fault_t ntfs_filemap_page_mkwrite(struct vm_fault *vmf)
 		file_update_time(vmf->vma->vm_file);
 	}
 
+	pos = (loff_t)vmf->pgoff << PAGE_SHIFT;
+retry:
 	/*
 	 * Serialize against truncate/fallocate which hold the lock
 	 * exclusively while invalidating pagecache and changing extents.
 	 */
 	filemap_invalidate_lock_shared(mapping);
+
+	/*
+	 * Making the page writable moves the initialized size up to its end.
+	 * If the page starts past the initialized size, zero what lies between
+	 * first, as a write there would, or the tail of the last initialized
+	 * cluster becomes readable with whatever the disk held.  Check under
+	 * the lock: the rollback of a failed write can lower the initialized
+	 * size.  Past the end of the file, iomap_page_mkwrite() fails the
+	 * fault.
+	 */
+	read_lock_irqsave(&NTFS_I(inode)->size_lock, flags);
+	init_size = NTFS_I(inode)->initialized_size;
+	read_unlock_irqrestore(&NTFS_I(inode)->size_lock, flags);
+	if (NInoNonResident(NTFS_I(inode)) && !NInoCompressed(NTFS_I(inode)) &&
+	    pos > init_size && pos <= i_size_read(inode)) {
+		filemap_invalidate_unlock_shared(mapping);
+		/* lowered again meanwhile: let the fault be retried */
+		if (extended) {
+			sb_end_pagefault(inode->i_sb);
+			return VM_FAULT_NOPAGE;
+		}
+		err = -EIO;
+		if (!NVolShutdown(NTFS_I(inode)->vol))
+			err = ntfs_extend_initialized_size(inode, pos, pos, true);
+		if (err)
+			goto out_error;
+		extended = true;
+		goto retry;
+	}
+
 	ret = iomap_page_mkwrite(vmf, ntfs_page_mkwrite_iomap_next, NULL);
 	filemap_invalidate_unlock_shared(mapping);
 	sb_end_pagefault(inode->i_sb);
@@ -1271,7 +1306,7 @@ int ntfs_file_mmap_prepare(struct vm_area_desc *desc)
 			   from + desc->end - desc->start);
 
 		if (NTFS_I(inode)->initialized_size < to) {
-			err = ntfs_extend_initialized_size(inode, to, to);
+			err = ntfs_extend_initialized_size(inode, to, to, true);
 			if (err)
 				return err;
 		}
diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
index 9ce6d028ebe06..eb3e2e6d7b968 100644
--- a/fs/ntfs/inode.c
+++ b/fs/ntfs/inode.c
@@ -2608,7 +2608,7 @@ int ntfs_show_options(struct seq_file *sf, struct dentry *root)
  * The caller must hold @vi's mapping invalidate lock.
  */
 int __ntfs_extend_initialized_size(struct inode *vi, const loff_t offset,
-				   const loff_t new_size)
+				   const loff_t new_size, bool flush)
 {
 	struct ntfs_inode *ni = NTFS_I(vi);
 	struct ntfs_inode *mrec_ni = ntfs_base_inode(ni);
@@ -2633,20 +2633,58 @@ int __ntfs_extend_initialized_size(struct inode *vi, const loff_t offset,
 		goto out;
 
 	if (!NInoCompressed(ni)) {
+		/*
+		 * Another flush of the range, such as a direct read, can
+		 * clear AS_EIO before this one checks it, so check against
+		 * the error sequence.
+		 */
+		errseq_t since = filemap_sample_wb_err(vi->i_mapping);
+		bool did_zero = false;
+
 		/*
 		 * Zeroing skips holes, so discard cached uninitialized bytes
 		 * before making them visible to writes or shared mappings.
+		 * A fault or mmap() makes nothing past @new_size visible, and
+		 * the page of the fault holds zeroes, so keep it.
 		 */
-		clear_size = max_t(loff_t, i_size_read(vi), new_size);
+		clear_size = flush ? new_size :
+			     max_t(loff_t, i_size_read(vi), new_size);
 		truncate_pagecache_range(vi, old_init_size, clear_size - 1);
 
 		if (old_init_size < offset) {
 			err = iomap_zero_range(vi, old_init_size,
 					       offset - old_init_size,
-					       NULL, ntfs_seek_iomap_next,
+					       &did_zero, ntfs_seek_iomap_next,
 					       &ntfs_iomap_folio_ops, NULL);
 			if (err)
 				goto out;
+			/*
+			 * A direct read that is not excluded by i_rwsem and has
+			 * already flushed the page cache would read the gap from
+			 * disk once the initialized size covers it.
+			 */
+			if (flush && did_zero) {
+				int err2;
+
+				err = filemap_fdatawrite_range(vi->i_mapping,
+							       old_init_size,
+							       offset - 1);
+				/*
+				 * Report the error through the error sequence,
+				 * which also catches an earlier one that nobody
+				 * has seen yet, and mark it seen.  Clear AS_EIO
+				 * and AS_ENOSPC as well, as fsync() does, or the
+				 * next flush of the file fails on them again.
+				 */
+				filemap_fdatawait_range(vi->i_mapping,
+							old_init_size, offset - 1);
+				err2 = errseq_check_and_advance(&vi->i_mapping->wb_err,
+								&since);
+				if (!err)
+					err = err2;
+				if (err)
+					goto out;
+			}
 		}
 	}
 
@@ -2658,12 +2696,19 @@ int __ntfs_extend_initialized_size(struct inode *vi, const loff_t offset,
 }
 
 int ntfs_extend_initialized_size(struct inode *vi, const loff_t offset,
-				 const loff_t new_size)
+				 const loff_t new_size, bool flush)
 {
-	int err;
+	int err = 0;
 
 	filemap_invalidate_lock(vi->i_mapping);
-	err = __ntfs_extend_initialized_size(vi, offset, new_size);
+	/*
+	 * A page fault or mmap() looks at the file without the lock, so a
+	 * truncate may have shrunk it since, or made it resident: don't
+	 * initialize past the end or a resident attribute.
+	 */
+	if (NInoNonResident(NTFS_I(vi)) && new_size <= i_size_read(vi))
+		err = __ntfs_extend_initialized_size(vi, offset, new_size,
+						     flush);
 	filemap_invalidate_unlock(vi->i_mapping);
 	return err;
 }
@@ -4189,7 +4234,7 @@ s64 ntfs_inode_attr_pwrite(struct inode *vi, s64 pos, s64 count, u8 *buf, bool s
 		 * invalidate lock.
 		 */
 		ret = __ntfs_extend_initialized_size(vi, pos + count,
-				pos + count);
+				pos + count, false);
 		modified |= ni->initialized_size != old_init_size;
 		if (!ret)
 			ret = ntfs_attr_fallocate(ni, pos, count, true);
diff --git a/fs/ntfs/inode.h b/fs/ntfs/inode.h
index f8bb90376846d..8930a0f3fb10d 100644
--- a/fs/ntfs/inode.h
+++ b/fs/ntfs/inode.h
@@ -381,9 +381,9 @@ static inline void ntfs_commit_inode(struct inode *vi)
 
 int ntfs_inode_sync_filename(struct ntfs_inode *ni);
 int __ntfs_extend_initialized_size(struct inode *vi, const loff_t offset,
-				   const loff_t new_size);
+				   const loff_t new_size, bool flush);
 int ntfs_extend_initialized_size(struct inode *vi, const loff_t offset,
-		const loff_t new_size);
+				 const loff_t new_size, bool flush);
 void ntfs_set_vfs_operations(struct inode *inode, mode_t mode, dev_t dev);
 struct folio *ntfs_get_locked_folio(struct address_space *mapping,
 		pgoff_t index, pgoff_t end_index, struct file_ra_state *ra);

base-commit: b327e561ac1e6a63d6a718ea05534089d68a1534
-- 
2.43.0

