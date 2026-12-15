Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797319575;
	b=y0J5AxApPHIZWBg9LBWnczmpIL+GTJRgRH1dm+hskIlOMqPWfqLhsiyZrPfHkPnsWPNc
	 SPR88PNRagdcUR/3BraN8GZohdtSkozvWJcnMoJL+lUpwpktTbozEFjuBZ3ho5JNbECpL
	 ZZjbboQiX4N5lwNDOUdVmoTSi+/3TQ7TG08/5dvo3aONVZPJMSLc6aOxiBMX8tvobgsff
	 xjuJx8ww+6L/iGtwwb1PliNXIINpCY7fg30dBLMZSeifJZ2Vi0o4Vk7fbFOwbJTBnMGyj
	 xswFBnLJjHHv/9HPI5Nrim2nUB6TWdElTge5ywgAS/1MkrfFNOlPl5HGGP7frFEYZtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797319575;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vfPq2mGizABmJp4Um7LOa0WlZekLe138G8akFV8SiBI=;
	b=auHaKVrbIvcf2NUWeEfKH5trJnUskf+q7rqmmsNF96PTJw+x02yCzvsKHN6f1z0/Dz99
	 B3B2NG2gxec9tSRntsm8fYoS+SZXYoKT9kft+lG/i5vlWjg9q0KL6V1mfz9q4gpnoMGTQ
	 +yq7hXcGtWpWd5xqMRk9pQF4exQQ+VpLduKCgdvlEWcs7wvfbDIPhxaQt2JlSSNz25n+A
	 cLI8EI3nKX7LpMRzlj9KojkYHRtkdRIBcFQ/Cc2rpRoXwG2T18Py4PD7JBAnHM02D5NHZ
	 GiZBMNvyxEc0UVWvOjAo9D5VtHnsUh0Q4q47hIhkAOTsV294dvAi5GKLSa5rjeLk1NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ak19bILy;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8111606A31D
	for <ntfs@lists.linux.dev>; Tue, 15 Dec 2026 07:26:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8111606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ak19bILy
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so224555a91.1
        for <ntfs@lists.linux.dev>; Mon, 14 Dec 2026 23:26:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797319574; x=1797924374; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vfPq2mGizABmJp4Um7LOa0WlZekLe138G8akFV8SiBI=;
        b=Ak19bILy+54GA028t/VQUEORtlVEhz/e6O7XxTkkQ8IQSkue4OyE7IPxiXOL921ExM
         4ucQLxk8vajySlCBqVh3XvfnD4xdZKsXv+vwamdheOnKnd2rhuNjEpzmQFhw4GiOsimJ
         2qpVStukzcAxRAMA9padxYDxb7hckTKtOf0zSHAHculotXoo4Uf+FJNy4EqHWIqPFoyC
         /hVUlyjvo5+v/YGp4HBEKsmQ41Jovv+XGZsxIr4ZfHAdtpFcv1o+rL+0DMDbi/eBOQqA
         R/yFfTnETbFSBDKZYtlCR1kbicC7DGAMEz0pgcgZFHnrtcHij6jEuqGyLMmoWScxQLa3
         A0Ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797319574; x=1797924374;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vfPq2mGizABmJp4Um7LOa0WlZekLe138G8akFV8SiBI=;
        b=oA65TxSKNvLESCODjTl9p9xDkolSrFFEblLRXdeM0IIHPmPsDIB1TQY61kd301DwnB
         WYHRvpdsnR3VflxX0b8ex2Jf5sDrCKNBXEzrsdQ1i2rHa7v+VjXWLbms/tkTNSHfH5TA
         3wq074GB6zvGDgn1VnjckVowivLaeXTnDdKlNZEGwUPFcwDh8XCfudHpoc1qkMfcf8Rl
         vME35R91P4t2CHYQvvqVWlb8PyVnlX/g1ieFMXg1JmcP0KzzMcNVcZUC/wP0qjFT02Ys
         I2Iq6aDPKHnmmGgPie+m0kdKhEHgeII+/r01exVXe4+CIZzsGdYRagrHJ6+V5X8fhvta
         To3w==
X-Forwarded-Encrypted: i=1; AL+hErHKHYRMRiRf5OlPZ1J393FTmKUMDjEIakRHV+jgW8emoFN+cVLqspz/rjxR3InnZiYiLoD6@lists.linux.dev
X-Gm-Message-State: AB4q+uFRb5mm5J4Fni9aXM96rGzXNU/drkc6L2ec3nAonHCRxoca/m/K
	aYO2P/p8LAwbiIf0NAB/E47episLo9Wi83CsSUkx1SBBS8lsHQrq5yii
X-Gm-Gg: AZFdTZdBIAg0+3/iMR0toijNg5/nL9eO0I3kSgJj7tCj25o/SesBQ0KR7jj9c2QoCN1
	nXfQvhZj8vttrbMcQHaEIsGvZUes+uwWMJK3QMw5wghS5TLSbeDV08hAadcuBIL+hLOILvTiB6t
	PSCGasCX3TSopwN4Jex4Fo310ZGMWRZUOKriYKPjsX0cYhixk4u3q/covG1Lr8sZyW9bBiwhIML
	dLgteMWvKUYmf8fGIm3wAhjKl8GG1kGvGcRJX6X2+t3C8URpbEUN1CaV+FTiIohqQ7/z8X5oBWv
	A/VajSusNUZsa59h6oRNXIy0OeaRy4yhmGTSzU7wCa29gexczx3fmvxHJFEyZT5tLsKkrSkr/iC
	Fb88h/hdot8kN7y3c3KCL+RfTqAB+OoTKa3QBRhrhfmQnV83FubKJ6w6fe6FFxKPMV3kXQjEplu
	a3a+1vYcj5+bO9hqUY94KL5HdwV+HENpJuF6N7ffTvmMQuplZb8NIsE2nzmtE47T9ORrjtv3vJC
	KBv/UaKMO1iHz7AJ0IrziFqhvSOLojPp4BR895SaCyo2tQ9a97mH222zN/yLO1UZbnV0rb7kcZo
	at4w4/Tuc4rhhKvahB4bjJMbWlFEFz0wLkv0wTR11cpL5tS8z0HtlFpRefRyFO//K9g=
X-Received: by 2002:a17:90b:442d:b0:3b3:b632:7f1b with SMTP id 98e67ed59e1d1-3b8e9fe1ddemr7647253a91.12.1797319573828;
        Mon, 14 Dec 2026 23:26:13 -0800 (PST)
Received: from osman.mioffice.cn ([43.224.245.178])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cfd1d0sm9392995ad.76.2026.12.14.23.26.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 23:26:13 -0800 (PST)
From: Zhan Xusheng <zhanxusheng1024@gmail.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: liubaolin12138@163.com,
	ernest.borowski.git@proton.me,
	ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	zhanxusheng@xiaomi.com
Subject: [PATCH v9 1/2] ntfs: zero up to a page that a shared mapping makes writable
Date: Tue, 15 Dec 2026 15:26:04 +0800
Message-ID: <20261215072605.3052861-2-zhanxusheng1024@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215072605.3052861-1-zhanxusheng1024@gmail.com>
References: <20261215072605.3052861-1-zhanxusheng1024@gmail.com>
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
write does.  Stop at the start of a cluster that is not allocated yet:
the fault allocates it and zeroes it only after the runlist shows it.

The fault looks at the sizes before it takes the invalidate lock
exclusively.  A truncate can lower the file size meanwhile, and the
rollback of a failed write the initialized size, so check both again
under the lock, and let the fault be retried if the initialized size
went down again after the extension.

Fixes: b041ca562526 ("ntfs: update iomap and address space operations")
Cc: stable@vger.kernel.org
Signed-off-by: Zhan Xusheng <zhanxusheng@xiaomi.com>
---
 fs/ntfs/file.c  | 52 +++++++++++++++++++++++++++++++++++++++---
 fs/ntfs/inode.c | 60 ++++++++++++++++++++++++++++++++++++++++++++-----
 fs/ntfs/inode.h |  5 +++--
 3 files changed, 106 insertions(+), 11 deletions(-)

diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index 5a041108cecf..b3393147c962 100644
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
+	loff_t pos, init_size, limit;
+	unsigned long flags;
+	bool extended = false;
 	int err;
 	vm_fault_t ret;
 
@@ -1229,11 +1232,54 @@ static vm_fault_t ntfs_filemap_page_mkwrite(struct vm_fault *vmf)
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
+	 * fault.  A cluster that is not allocated yet is left to
+	 * iomap_page_mkwrite(), see ntfs_init_size_limit().
+	 */
+	read_lock_irqsave(&NTFS_I(inode)->size_lock, flags);
+	init_size = NTFS_I(inode)->initialized_size;
+	read_unlock_irqrestore(&NTFS_I(inode)->size_lock, flags);
+	if (NInoNonResident(NTFS_I(inode)) && !NInoCompressed(NTFS_I(inode)) &&
+	    pos > init_size && pos < i_size_read(inode)) {
+		limit = ntfs_init_size_limit(inode, pos);
+		if (limit < 0) {
+			filemap_invalidate_unlock_shared(mapping);
+			err = limit;
+			goto out_error;
+		}
+	} else {
+		limit = 0;
+	}
+	if (limit > init_size) {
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
@@ -1271,7 +1317,7 @@ int ntfs_file_mmap_prepare(struct vm_area_desc *desc)
 			   from + desc->end - desc->start);
 
 		if (NTFS_I(inode)->initialized_size < to) {
-			err = ntfs_extend_initialized_size(inode, to, to);
+			err = ntfs_extend_initialized_size(inode, to, to, false);
 			if (err)
 				return err;
 		}
diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
index 9ce6d028ebe0..8eecb5e007e0 100644
--- a/fs/ntfs/inode.c
+++ b/fs/ntfs/inode.c
@@ -2604,11 +2604,40 @@ int ntfs_show_options(struct seq_file *sf, struct dentry *root)
 	return 0;
 }
 
+/**
+ * ntfs_init_size_limit - how far a write fault may initialize
+ * @vi: non-resident inode
+ * @size: the initialized size wanted
+ *
+ * Return @size, or the start of its cluster if @size is inside a cluster
+ * that is not allocated yet.  A write fault allocates such a cluster and
+ * zeroes it only after the runlist shows it, so no part of it may be below
+ * the initialized size by then.
+ */
+loff_t ntfs_init_size_limit(struct inode *vi, loff_t size)
+{
+	struct ntfs_inode *ni = NTFS_I(vi);
+	struct ntfs_volume *vol = ni->vol;
+	struct runlist_element *rl;
+	s64 vcn = ntfs_bytes_to_cluster(vol, size);
+	s64 lcn;
+
+	if (!ntfs_bytes_to_cluster_off(vol, size))
+		return size;
+
+	down_write(&ni->runlist.lock);
+	rl = ntfs_attr_vcn_to_rl(ni, vcn, &lcn);
+	up_write(&ni->runlist.lock);
+	if (IS_ERR(rl))
+		return PTR_ERR(rl);
+	return lcn < 0 ? ntfs_cluster_to_bytes(vol, vcn) : size;
+}
+
 /*
  * The caller must hold @vi's mapping invalidate lock.
  */
 int __ntfs_extend_initialized_size(struct inode *vi, const loff_t offset,
-				   const loff_t new_size)
+				   const loff_t new_size, bool fault)
 {
 	struct ntfs_inode *ni = NTFS_I(vi);
 	struct ntfs_inode *mrec_ni = ntfs_base_inode(ni);
@@ -2636,8 +2665,11 @@ int __ntfs_extend_initialized_size(struct inode *vi, const loff_t offset,
 		/*
 		 * Zeroing skips holes, so discard cached uninitialized bytes
 		 * before making them visible to writes or shared mappings.
+		 * A fault makes nothing past @new_size visible, and its own
+		 * page holds zeroes, so keep it.
 		 */
-		clear_size = max_t(loff_t, i_size_read(vi), new_size);
+		clear_size = fault ? new_size :
+			     max_t(loff_t, i_size_read(vi), new_size);
 		truncate_pagecache_range(vi, old_init_size, clear_size - 1);
 
 		if (old_init_size < offset) {
@@ -2658,12 +2690,28 @@ int __ntfs_extend_initialized_size(struct inode *vi, const loff_t offset,
 }
 
 int ntfs_extend_initialized_size(struct inode *vi, const loff_t offset,
-				 const loff_t new_size)
+				 const loff_t new_size, bool fault)
 {
-	int err;
+	int err = 0;
 
 	filemap_invalidate_lock(vi->i_mapping);
-	err = __ntfs_extend_initialized_size(vi, offset, new_size);
+	/*
+	 * A write fault looks at the file without this lock, so a truncate
+	 * may have shrunk it since, or made it resident: don't initialize
+	 * past the end or a resident attribute.
+	 */
+	if (NInoNonResident(NTFS_I(vi)) && new_size <= i_size_read(vi)) {
+		loff_t size = new_size;
+
+		/* see ntfs_init_size_limit() */
+		if (fault)
+			size = ntfs_init_size_limit(vi, new_size);
+		if (size < 0)
+			err = size;
+		else
+			err = __ntfs_extend_initialized_size(vi,
+					min(offset, size), size, fault);
+	}
 	filemap_invalidate_unlock(vi->i_mapping);
 	return err;
 }
@@ -4189,7 +4237,7 @@ s64 ntfs_inode_attr_pwrite(struct inode *vi, s64 pos, s64 count, u8 *buf, bool s
 		 * invalidate lock.
 		 */
 		ret = __ntfs_extend_initialized_size(vi, pos + count,
-				pos + count);
+				pos + count, false);
 		modified |= ni->initialized_size != old_init_size;
 		if (!ret)
 			ret = ntfs_attr_fallocate(ni, pos, count, true);
diff --git a/fs/ntfs/inode.h b/fs/ntfs/inode.h
index f8bb90376846..a30242e4f4cc 100644
--- a/fs/ntfs/inode.h
+++ b/fs/ntfs/inode.h
@@ -381,9 +381,10 @@ static inline void ntfs_commit_inode(struct inode *vi)
 
 int ntfs_inode_sync_filename(struct ntfs_inode *ni);
 int __ntfs_extend_initialized_size(struct inode *vi, const loff_t offset,
-				   const loff_t new_size);
+				   const loff_t new_size, bool fault);
+loff_t ntfs_init_size_limit(struct inode *vi, loff_t size);
 int ntfs_extend_initialized_size(struct inode *vi, const loff_t offset,
-		const loff_t new_size);
+				 const loff_t new_size, bool fault);
 void ntfs_set_vfs_operations(struct inode *inode, mode_t mode, dev_t dev);
 struct folio *ntfs_get_locked_folio(struct address_space *mapping,
 		pgoff_t index, pgoff_t end_index, struct file_ra_state *ra);
-- 
2.43.0

