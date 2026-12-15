Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797319578;
	b=kQgiQdbAi2uQqyE1pmG0T6wsYWe3czcvGKHu48DzP4ac2Y6+C2/VgKeZWAMO+adj/sqc
	 EiEYgAT/9wcfMe4I2XZe4jawxNKwtDxCObUgKD9UElzq9X9EM0TcMSACGk5P8Bw/Eqbm4
	 0QoeqVUxheHjG+7AblEzWG0Qn1j1usTtsKHXIUbcoqcT83f8LUtq9Pfp9wZSKSnD9DbxN
	 7+uKGY/5flQ/0VUSDUDOnZp7EG9VNChIf2RQNJVrer7Ux28XHXQgM4NzHTRS/TI2H4RDN
	 ECAkdXhIt934NFPDmFfidn3G7mabihk9Tdjm0SGmygLFtYUmFZYxtKQX5t24oFGFLNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797319578;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1GbnnHVOdVk37Ib9QFvwKat90IepXasLMvC04YmTsgY=;
	b=ty80k4u9YzgWoVMncaiVyq2vj57e0DY5zb02ZVM6dMta47W6MIqqLd4S35OUN77B/ax2
	 YNSiWQynqIScJoVkiIxen9pg2iBNceWs/KDUtCv0cP3i8p/7rM3EJJWDoSZZvzPdcY//Q
	 ye7/ljoNqcDT8hIKTpYAuhz4KNpxgplXgkaS9MBn0oa4rdiwmtqzZepXbzMtnlOwT6lGw
	 qonJa+dgwBXkgHfjGCuJyC7eeG7cYqnJlNjG5FwdXPm6PD27ZKbbEDjJMMDVzRRrctOb1
	 f7DzGLBVGuhTlhdnsLuqnLE0KjsRETELgJe6OKM9M3ly6OdioxkZ8rJqtbkgyI0oycw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mljg55P4;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93771606A32E
	for <ntfs@lists.linux.dev>; Tue, 15 Dec 2026 07:26:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93771606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mljg55P4
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f4b1592265so2795835ad.3
        for <ntfs@lists.linux.dev>; Mon, 14 Dec 2026 23:26:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797319577; x=1797924377; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1GbnnHVOdVk37Ib9QFvwKat90IepXasLMvC04YmTsgY=;
        b=Mljg55P4gJqNOrRPsiiptiDDWfmIsY4I+YL3ha+n0dqeTBjlh8oxo4/b+qgmrWyhRN
         CS2ZoU6wKjQAiI6+v5OwRqc29Ua0PhgZA5Ckw6RBljhRpMZrOHPj+QkxPxO6brpbJ/IK
         fn0YzHZAVw13MSx9RZFGylgVr9NgI+F4SmRofawNBtRFjSaaFvBtMGoIbyEucRguieLR
         7rQxlUcroQyEAlsJZ+wkeZp94W1MeF/8Rfpv12YSSJvDVqdCNPJwoALbIN5cHBimUgMc
         DbjGirnYfNs3zelbMrXkpV6uKfI4U0Z0zcICEQC8pitwKuGhWi6C7bsJYX55ytpiHp/n
         RFrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797319577; x=1797924377;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1GbnnHVOdVk37Ib9QFvwKat90IepXasLMvC04YmTsgY=;
        b=xBRwV456G5ZksWMHxWIkjTbHeiM91QguKnpOMzyVyXQ4BAjga6ImRg+UU9+bK4u8tw
         HuNuL+YBw3p6q1LZSCnWSNOfktAiVkPXU7oQ25GzF7rUDtM04Y+HnEslhqpqw+aN6q5c
         XM/iigRHGfzknXAm+PQaBiZQQRptklckgvpQ6EiCuncJiD2OUGgRrEHz/ZLWOCzsAlWy
         1AJO8TDhaK2HQbc/WA4Te39XdjpmMDUck6pJBCm8jaS3Mi3jnKKbL0ftUs5MOZJ3PW+I
         OI7a/FQtW/F5yNAxvTB+SiWmpfTedSYzbEVOaReDozRpbRDXHgedhajNGH3YRPES49dz
         dvag==
X-Forwarded-Encrypted: i=1; AL+hErHRS/6rTxIjPF+V88EEHKN9kl/2yp3s/8thdVZrCCMiOD+u+LLqmTYt51BSBXcJ1ZT5cxBo@lists.linux.dev
X-Gm-Message-State: AB4q+uEcHYiryAHvf2A7UjxyI0dwobt19PL6gZ0nhjkxSJGznaxleKG6
	LiM44PnkC53rswAK56g5AxvDQ6to640feaby3m9GT+9SCdWany+fvKT69RSAuw==
X-Gm-Gg: AZFdTZeyKPaXSGH7cDXxjPAFDxCt4sHNQmUbKMWBaYXE6SmNa6QgViCiMaSO6PYYbel
	vDirJy1KrEd8qN6+0izXpOdEo/DXmjDGHIJ/UvICr71XemeZyZ6osAycbR+heVA6Gb+kZluxpl0
	CfHSLbgVKxZthUSv5kJkcz/4rmugEMzKfQoFA/9r5B0bm1HKlzWsfBYLENdPIf45QYgZVxHR4rY
	TgQWmAU73IhjFHioMAWhVQwxijKqxkKTM9w7o6NkHoLhxN8S6rWDzo7bw4ZhyWBFt2uP++k6ekv
	1W67RGWIJuJRvu/vFEDZgZsqHtxeutWXEtD1TI6jQ2nVUsr79qymyMhER9I1aGd9vE4Qf8T79Qc
	4gGftc4RWd0Bd3RAEtM8zv8+eYKa2PJlmlH2Lh8PIn3tPMJLOS/ui/Kozc/hOPF1IX+ur8MdUrp
	SdMiAETmkmS/AelKwgIDEjbRlLqRE9CBlaM+BJrZfV6/H0rfpwBAXJT7rxgKS+KMAi7UslQXAVE
	fNI2QvaPVvhxFUq/WdICU3+eXqqaHQBbD5qpBitmiNA+DUxhTEA+sWmIB+O6u+cyEoNRfjYpsYS
	WNOE0bfbdVp/cUoFaz6v/EvJuKPjVfC+BSn8EwKf80tAi7EUP4j10GeIIR0Sy+ORZU4=
X-Received: by 2002:a17:902:ecce:b0:2f2:f9e:3abf with SMTP id d9443c01a7336-2f50459f8e9mr12409405ad.13.1797319576851;
        Mon, 14 Dec 2026 23:26:16 -0800 (PST)
Received: from osman.mioffice.cn ([43.224.245.178])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cfd1d0sm9392995ad.76.2026.12.14.23.26.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 23:26:16 -0800 (PST)
From: Zhan Xusheng <zhanxusheng1024@gmail.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: liubaolin12138@163.com,
	ernest.borowski.git@proton.me,
	ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	zhanxusheng@xiaomi.com
Subject: [PATCH v9 2/2] ntfs: write back the zeroes before a fault initializes them
Date: Tue, 15 Dec 2026 15:26:05 +0800
Message-ID: <20261215072605.3052861-3-zhanxusheng1024@gmail.com>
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

A write fault does not hold i_rwsem, so an O_DIRECT read can run while
the fault zeroes the gap in the page cache.  If that read has written
back the page cache before the zeroing, it reads the gap from disk once
the initialized size covers it.  The zeroes also reach the
disk only when writeback runs; if that writeback fails, the initialized
size on disk still covers the old contents.

For example, with 64K clusters, map a 4K file 48M shared, fallocate()
it to 48M and store at 32M while another thread does O_DIRECT reads of
[0, 64K) that fail: after a remount, [4K, 64K) holds old disk contents
in 2 of 4 runs.

Write the zeroes back before raising the initialized size, and fail the
fault if that write-back fails.  A direct read that writes them back
itself and fails clears AS_EIO, so take the error from the writeback
error sequence sampled before the zeroing.  Clear AS_EIO and AS_ENOSPC
there as well, as fsync() does, so the next flush of the file does not
fail on them again.

mmap() of a shared writable range extends the initialized size without
i_rwsem too.  Do the same there, inside sb_start_pagefault() like a
fault, and skip the extension on a read-only volume.

Fixes: b041ca562526 ("ntfs: update iomap and address space operations")
Signed-off-by: Zhan Xusheng <zhanxusheng@xiaomi.com>
---
 fs/ntfs/file.c  | 17 ++++++++++++++---
 fs/ntfs/inode.c | 49 ++++++++++++++++++++++++++++++++++++++++++-------
 2 files changed, 56 insertions(+), 10 deletions(-)

diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index b3393147c962..c9ce2522cfad 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -1272,7 +1272,9 @@ static vm_fault_t ntfs_filemap_page_mkwrite(struct vm_fault *vmf)
 			return VM_FAULT_NOPAGE;
 		}
 		err = -EIO;
-		if (!NVolShutdown(NTFS_I(inode)->vol))
+		if (sb_rdonly(inode->i_sb))
+			err = -EROFS;
+		else if (!NVolShutdown(NTFS_I(inode)->vol))
 			err = ntfs_extend_initialized_size(inode, pos, pos, true);
 		if (err)
 			goto out_error;
@@ -1316,8 +1318,17 @@ int ntfs_file_mmap_prepare(struct vm_area_desc *desc)
 		to = min_t(loff_t, i_size_read(inode),
 			   from + desc->end - desc->start);
 
-		if (NTFS_I(inode)->initialized_size < to) {
-			err = ntfs_extend_initialized_size(inode, to, to, false);
+		/*
+		 * This writes to the disk like a write fault does, so take the
+		 * same freeze protection, which nests inside mmap_lock.  On a
+		 * read-only volume leave the range to the write faults, which
+		 * fail.
+		 */
+		if (NTFS_I(inode)->initialized_size < to &&
+		    !sb_rdonly(inode->i_sb)) {
+			sb_start_pagefault(inode->i_sb);
+			err = ntfs_extend_initialized_size(inode, to, to, true);
+			sb_end_pagefault(inode->i_sb);
 			if (err)
 				return err;
 		}
diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
index 8eecb5e007e0..21234983c3ce 100644
--- a/fs/ntfs/inode.c
+++ b/fs/ntfs/inode.c
@@ -2605,7 +2605,7 @@ int ntfs_show_options(struct seq_file *sf, struct dentry *root)
 }
 
 /**
- * ntfs_init_size_limit - how far a write fault may initialize
+ * ntfs_init_size_limit - how far a fault or mmap() may initialize
  * @vi: non-resident inode
  * @size: the initialized size wanted
  *
@@ -2662,11 +2662,19 @@ int __ntfs_extend_initialized_size(struct inode *vi, const loff_t offset,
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
@@ -2675,10 +2683,37 @@ int __ntfs_extend_initialized_size(struct inode *vi, const loff_t offset,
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
 
@@ -2696,9 +2731,9 @@ int ntfs_extend_initialized_size(struct inode *vi, const loff_t offset,
 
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

