Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798553562;
	b=ICapdqn37WccVwDzT//2EkEIS9NM6DRoSphtxechEQ+EvZ1aRRvjdHmrAGt6tAkOU4Q5
	 pSK1KSSDr3BuIAN1ZhsmLoVGD/5FJ8IRoKG/A7MIExns2IlONcfJxZmn0mEUx5KSSWYO8
	 XeXhCe30U6BO48rPvmNjfdUOEMI+gzSIhYt4Ez8Rq/N7+XYOSIcGoGzBHjee0z549Gznq
	 z0rpTX6zDkRHXTr7GkEW6PYljmYgItVWIPO5f8vG14wf4jIs3iNPF4Wzr3BvifpRXw/2+
	 q6jLNSGNeuJJ+0jA1akJH7Dfel/NrGPlwtYxCWRaTH3oOm1+BWma/T2A6XQ2yJpvNGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798553562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PR+9jVF1dnpqXn4OfKreAdYuLuW4HhEa8H7qA7eOF8g=;
	b=Di5eEPUIA2ZF38NKfmqVzTo0IIv202FzieU3UZdGLfuKeHCedF87Q++KWFydmRqn+3Yb
	 9oRbzipSEBBNvlN82cgT92gFluxsrT6VtZ+PtraXqqII6FvfPEuOQVnihUtB4ur6cKZA8
	 6SJe17xiEln2YhwDv22HMR2xmq3cA7ROdLkFVSQPapHLXa/6LwopXiN7s39tVOzbmXKq+
	 8DyUUk6DeajL2J7XKLaLbaUEGrI62CJlZMF6mEGlYDgNTEzFM1dP9vdWfeG9v518GzHtq
	 zG9fO1nS9vfhK16Ful0GCIP1ZYXQ3P/AIpSqwxlu9oVQzSHHbLNDibDEyV/NVi/xyfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="WmGS/jVn";
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFD60606A68C
	for <ntfs@lists.linux.dev>; Tue, 29 Dec 2026 14:12:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFD60606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WmGS/jVn
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f7309e15a4so51306455ad.3
        for <ntfs@lists.linux.dev>; Tue, 29 Dec 2026 06:12:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798553561; x=1799158361; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PR+9jVF1dnpqXn4OfKreAdYuLuW4HhEa8H7qA7eOF8g=;
        b=WmGS/jVnyy3iglNgw2cJZoGEcD8JihZR/uFn6mbB6aWNj06U7dZ/RC0Q6PnsRktV4c
         DMW+bAXbAfKFQ/TCVaLGbBkrSj60DGQBXBIVPW1XL53QCV4hmiK2ulZHbzu92OaD9yUa
         h5V3/fwmOij8WKtE2Sdd6rRARLlCARKi2Ou/hpa4UxQoFFOGsbb8iUBlgE8Hc9+pNPjE
         s7xhLwjNGwsgDq1MxqhoFsJwSAqDgS4lNFyzOSDpsbj/3WowemF7lsbTz+7pDTto255P
         +ID6w579gdCeMIP2RCdc5P4GvbwqZb0fCZBQBHDqGZXVUTsJVYdWlWMf73z0V0KV5Y/J
         fPSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798553561; x=1799158361;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PR+9jVF1dnpqXn4OfKreAdYuLuW4HhEa8H7qA7eOF8g=;
        b=Hlur7/KcMSi8nQPs3HvNQJUNcfn+DtFR3Azrtx8NDLf0WclPNDX6o/pXHMm/gdGKDQ
         5j1shZr0tyaFH5g7HeG876LkhxhC1wB4RGkne7cRyA71bLMa11t9HD+CP+11XK38QrqN
         cUpr0cjL2hQelGBq7TSPB0OrVeaHyKk4MU/dJ6WD1oGxc1i4dSM0t97ltfRdqZwmu01e
         lxqfAKM+FLnVXDnD47g/tJK87qLjvJW5S6DcM6daDcPs7spp1laE9c8UDHMDEpDkPpFO
         GWN7rMKIyWm295HSooegI3nOvJhPou9AC7viM2RbzlxKgcWvaDzw0GPqiqNXSWEK/IAp
         wfMA==
X-Forwarded-Encrypted: i=1; AL+hErFWG5kAkrPoY736iSu+l19JaVgMCEfcJo6VRQ3q41FHLMaTfiqBqzGSS7QToFfDd8AsprBv@lists.linux.dev
X-Gm-Message-State: AB4q+uEaCrLfa02FNfGAjFJI6QvPqBpRDeGVz/0PAYFVFgvmeU/igIF6
	K5T3MKHt2OPmII2Ty4weaUvThD6OBkEJiEPUncJzLXyik1rTALeLdHlO
X-Gm-Gg: AZFdTZeB+CzziAkjpZeQNiTo42rPlisSD+4izADU9UuJ4Jp/yQvrWXKyAGd4tbeQt3v
	sLWl7gznxr4zC5PQ/1quFLZcdDtKYy13UbtP0crPp8WnEoa1IQP9YAAI65JW+/IJ4s5vJE99NLY
	OA0fDcxOTyl6fQ3d9VZAsaCMdVM3FJsVaU3GSd5kScWgptGb6ZE/5wJtZyP+YxbbFecMPes7+th
	TvOoMTBGhdGWuleL2C0RSryzXnmMCP6un1Fgu940Tw4RR3PxcVas/GlC8VlOxYRCA2OAjC5POqU
	HhPwshDFpG7f8huDcF2huZaxkSor+bRETxRiA6FPZKuUesdRBVQoBJpvwmwkCEWN7yFA+F1Xfpi
	OqrF4VnPHeLgZ2LVrsWmzvNjHxdd0EOdyvvMXJVE7o6DaIhCzAQan/qSSmRl6cV7ZucteWE5Nqu
	psRj8uE6cmKlqctVFugC5xZkG+nkYXspJfTuBUdsa9v8AIKsj3Fn9ZinupfbJfN6IjFcTeLtph9
	e2JttofBzXhDaiApCe+ddRKqGsU0KW3Xz+mu4rU/BLfNu3OieRDO2TRKunSzD31mRlVmZMl3LB4
	/QlHaVOXHRdJCKqujEnMrwwS/nyJCStwKaOYiU4k9+ugvLCaDFOZqXAlvFKHzUqJAzjQ
X-Received: by 2002:a17:902:ec86:b0:2f8:4ac2:ef7 with SMTP id d9443c01a7336-2f84ac20f9dmr20810575ad.59.1798553561142;
        Tue, 29 Dec 2026 06:12:41 -0800 (PST)
Received: from osman.mioffice.cn ([43.224.245.178])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7457db1b6sm176808625ad.74.2026.12.29.06.12.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 06:12:40 -0800 (PST)
From: Zhan Xusheng <zhanxusheng1024@gmail.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: liubaolin12138@163.com,
	ernest.borowski.git@proton.me,
	ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	zhanxusheng@xiaomi.com
Subject: [PATCH v10 2/2] ntfs: write back the zeroes before a fault initializes them
Date: Tue, 29 Dec 2026 22:12:30 +0800
Message-ID: <20261229141230.1692015-3-zhanxusheng1024@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261229141230.1692015-1-zhanxusheng1024@gmail.com>
References: <20261229141230.1692015-1-zhanxusheng1024@gmail.com>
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

A fault does not hold i_rwsem, so an O_DIRECT read that flushed the page
cache before the fault zeroed the gap reads it from disk once the
initialized size covers it.  The initialized size can also reach the
disk while the write-back of the zeroes fails.  With 64K clusters, map a
4K file 48M, fallocate() it to 48M and store at 32M while O_DIRECT reads
of [0, 64K) fail: after a remount, [4K, 64K) holds old disk contents in
2 of 4 runs.

Write the zeroes back before raising the initialized size, in mmap() as
well, and fail if that fails.  An earlier write-back error that nobody
has seen yet is reported there too.

Fixes: b041ca562526 ("ntfs: update iomap and address space operations")
Signed-off-by: Zhan Xusheng <zhanxusheng@xiaomi.com>
---
 fs/ntfs/file.c  | 12 ++++++++++--
 fs/ntfs/inode.c | 47 +++++++++++++++++++++++++++++++++++++++++------
 2 files changed, 51 insertions(+), 8 deletions(-)

diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index 0e68214b8af4..e639187276cb 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -1367,8 +1367,16 @@ int ntfs_file_mmap_prepare(struct vm_area_desc *desc)
 		to = min_t(loff_t, i_size_read(inode),
 			   from + desc->end - desc->start);
 
-		if (NTFS_I(inode)->initialized_size < to) {
-			err = ntfs_extend_initialized_size(inode, to, to, false);
+		/*
+		 * This writes to the disk like a write fault does, so take the
+		 * same freeze protection, which nests inside mmap_lock.  On a
+		 * read-only volume leave the range to the write faults.
+		 */
+		if (NTFS_I(inode)->initialized_size < to &&
+		    !sb_rdonly(inode->i_sb) && !ntfs_emergency_state(vol)) {
+			sb_start_pagefault(inode->i_sb);
+			err = ntfs_extend_initialized_size(inode, to, to, true);
+			sb_end_pagefault(inode->i_sb);
 			if (err)
 				return err;
 		}
diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
index a6357f675a6d..8a10cb7d3152 100644
--- a/fs/ntfs/inode.c
+++ b/fs/ntfs/inode.c
@@ -2712,11 +2712,19 @@ int __ntfs_extend_initialized_size(struct inode *vi, const loff_t offset,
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
-		 * A fault makes nothing past @new_size visible, and its own
-		 * page holds zeroes, so keep it.
+		 * A fault or mmap() makes nothing past @new_size visible, and
+		 * the page of the fault holds zeroes, so keep it.
 		 */
 		clear_size = fault ? new_size :
 			     max_t(loff_t, i_size_read(vi), new_size);
@@ -2725,10 +2733,37 @@ int __ntfs_extend_initialized_size(struct inode *vi, const loff_t offset,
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
+			if (fault && did_zero) {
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
 
@@ -2746,9 +2781,9 @@ int ntfs_extend_initialized_size(struct inode *vi, const loff_t offset,
 
 	filemap_invalidate_lock(vi->i_mapping);
 	/*
-	 * A write fault looks at the file without this lock, so a truncate
-	 * may have shrunk it since, or made it resident: don't initialize
-	 * past the end or a resident attribute.
+	 * A page fault or mmap() looks at the file without the lock, so a
+	 * truncate may have shrunk it since, or made it resident: don't
+	 * initialize past the end or a resident attribute.
 	 */
 	if (NInoNonResident(NTFS_I(vi)) && new_size <= i_size_read(vi)) {
 		loff_t size = new_size;
-- 
2.43.0

