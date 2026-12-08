Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701229;
	b=Rw4Cu371Sja/L4UULBDwc+6/EeDi3kKkq+ZLde9mJexktyJC4eK2YQCbJLDT1Jv/mwWi
	 n8OQ0xZB+Ii68nEpUyacBIkZ2Q61D32uCNP7XHxzR+feJU4MSUttAOX1aTJEk6wkfWq+o
	 HBOop9dMweJla2IiFg8uM64pVZ2TKR+cpLrrNvd3GBcv3KjeJPlNPfVZKr/g0tS3NK5EM
	 +q2O3f50NpsG4XsSZ5xhgGrbGVacxWfMvget74TLnUT8FguScACWoya44uKm7bWGaoqSN
	 IoCcMBN9iugQfAuNQ0g0D+jy1rgs7X6xYgyg6PyG/0w6XoD/u3NfUDql8RUH1KUdkbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701229;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sIOHaoXb0Lp/fqK43nf1KrcceEdQhFtbVE1yIOUep2M=;
	b=MhrgPXF2qavNNtiLFILxwSJmGraH1V4mXuHImHIBnPOdWQabJqVis9daPxoIMdVyXMZh
	 jJc6j/8K7A0iLSbYnDhycgyNB8dSN1zE64zDSsbQC+LWFTnfEZeqQN9STsSiQWI7isAu8
	 FlCtEfmHBdDGS/idmg7gfbfStZDpZ64CcgIYv+ZPrlhX+gw3fKmq+f9cjrToYV6xIjx/y
	 CQssU/2/K6lJUOvwaMLi3pTI4hfIDkmbsfejnbpeSzCSDZctZnDWNbQvw6qa6tAmXc2HN
	 cTzLjU6zBisJ5BgszKYueIpLsnJce6tw8ia2VIX0sgdtqvu+TRQZ1R13rjUDMHi0yXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IFkKhsSA;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7101A606A31D
	for <ntfs@lists.linux.dev>; Tue,  8 Dec 2026 03:40:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7101A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IFkKhsSA
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b54096b2d0so2794180a91.1
        for <ntfs@lists.linux.dev>; Mon, 07 Dec 2026 19:40:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796701228; x=1797306028; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sIOHaoXb0Lp/fqK43nf1KrcceEdQhFtbVE1yIOUep2M=;
        b=IFkKhsSA0VvIQvYKbvaaXrhIBTGpQS3vevXBqgaBuiphReFqOXoKQJZBmClrhC9DI0
         4PTJO1DokqUOCmIeVsZbEwH6T58NF1X+BX5kIcbc3goGcojrH0Nar5ZjnFIU1zs46+Md
         NVwUO14DhmjErznQCW5r3Cwwuv8ViBdf/jPq3VdrAO7apfbzmAFzp8xu4mt17T+dfTj4
         Jn/4b5pflEYD2zt5aNN8LFOYiuSj3BYurCRegyjmUUINHso6j0gpBzycpR9r9ykuRheu
         WqywCG6UxrezrFe7LgquoIIrsl0tT8uh/ZTBRBhF5Z8c/un7IBHjNeXyZajt+66HK+Ph
         BC6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701228; x=1797306028;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sIOHaoXb0Lp/fqK43nf1KrcceEdQhFtbVE1yIOUep2M=;
        b=OesiJzib5Zx7n661uN5ft32x0vxIKMhBq3/mR00+xrcFOKeUNhHYwVospsvpa3P1A4
         gl1kodatUZjqDfhahjV2s7zR4RTQMBja8UdK+UhYdgKgNXZbmYQFgF+ORjfPHM13QtfC
         qYssFq2csdNOPevlH7dy9vsCCrqjO3qUcU9x3tKLOLHoG2sOIl/89Lwk1C5ur1CXY6VL
         6/AHsw5Ah6B6QxR9Ttmq+kuwDjDSyvnsRw8z2BMTWLdQan5+9h5+ZWBLDI7rssImf8ye
         0Ve75R8jQo6iItSiOZVhTHPGuh7FJKT0J023QbgL5uiddSLsbwVz+dZNX5/cbhj6ky8W
         8vpQ==
X-Forwarded-Encrypted: i=1; AL+hErHETF/se2SLyBx4f0O8hADXAbwzBXXDdbMMONg1sETXihXEmciUd4leBAjuF9qbKN7ruUse@lists.linux.dev
X-Gm-Message-State: AB4q+uFn8NkARS2GqhILOEcbGbOwvdY5Gpjpnml1D081IE4uy45uGI5N
	PnOiafuL7afPMshH297/r35HTpfLaJ0ynWCqTfWO4O7sSZDsmJ8F+jcq
X-Gm-Gg: AZFdTZdw0dNSHnYFIRf0UXmWrf0LILiqkLMigmlv0J9cc/ilweCxkBLPiqxVifl6/Qs
	U8FT1qEauLrIxwmW5k8rxfmyD1lpzjFyzehJYWyBhbMe8H3nxhiAnNPIkHgrlEtd1qQyT56WrXs
	+Dh7gonimDkC3s+umCWzNksBofEnyDTMI3iwJ6oKcE98pBt8V+IBfkM0KHeU6PO9gARLd9FmoXY
	Qm47QJ/LNXlvQMS1RSwCGWbJGTB3JAPBEg/kp7BqtDFHsZV3IaV1Ta/7Oxq+XvC+Mu95/jBgpqh
	vwJ+6saKUBUfIoYQnsaIXe0UkcEdIqHojrK4aqBXrJHtKpF6UbONmsm5zez1U6A1Gf8Jhnlio0y
	4Y2twHmzsXrA+dwa07MrXlBkfQEE2sXoTbYYFUIVDXNbyvuNTlKjGLsgbh09NCm0gjnIERWB7Ui
	PWl9e+Vme8uMxVD9lcmatAkxqee2wEJdFNBgRjXvV8eMW5VdzQRk6aLRTsKNwpelsCJ1r+kUiLr
	9ZWSD1t15TQJWtIQajue+hdQAmn27OxAw+3dujzkj7Ag36wc3EIIZWqjn6tseqVdlGiboYFdYz3
	Oefqc483dF9rGnoFAGXZxKTJjeSIZj04bqUOOX8koIk1/PRsqakY8SxPaRmDiyX1sww=
X-Received: by 2002:a17:90b:4b02:b0:3ac:adce:60be with SMTP id 98e67ed59e1d1-3b5e063ed4cmr10955900a91.21.1796701227612;
        Mon, 07 Dec 2026 19:40:27 -0800 (PST)
Received: from osman.mioffice.cn ([43.224.245.178])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd54416sm1914277a91.13.2026.12.07.19.40.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:40:26 -0800 (PST)
From: Zhan Xusheng <zhanxusheng1024@gmail.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: liubaolin12138@163.com,
	ernest.borowski.git@proton.me,
	ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	zhanxusheng@xiaomi.com
Subject: [PATCH v5] ntfs: zero up to a page that a shared mapping makes writable
Date: Tue,  8 Dec 2026 11:40:21 +0800
Message-ID: <20261208034021.349671-1-zhanxusheng1024@gmail.com>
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

A page fault that makes a page of a shared mapping writable moves the
initialized size to the end of that page.  If the page starts past the
initialized size, nothing zeroes the range in between, and the
allocated tail of the cluster holding the old initialized size becomes
readable with whatever the disk held before.  This needs clusters larger
than a page.

For example, with 64K clusters, write 4K to a new file, map it 4M
MAP_SHARED, grow it to 4M with ftruncate() and store 8 bytes at 2M
through the mapping.  After msync() and a remount, [4K, 64K) reads back
the old contents of the cluster.

Zero the gap with ntfs_extend_initialized_size() before the fault takes
the invalidate lock, as a write past the initialized size does.  Unlike
a write, the fault does not hold i_rwsem, so an O_DIRECT read that has
already flushed the page cache would read the gap from disk once the
initialized size covers it: have the fault write the zeroes back first.
That direct read can also clear AS_EIO when it writes them back and
fails, so check for an error against the writeback error sequence
sampled before the zeroing.  mmap() of a shared writable range extends
the initialized size without i_rwsem as well, so do the same there.

A truncate can shrink the file between the fault and the zeroing, so
have ntfs_extend_initialized_size() check the file size under the
invalidate lock, or the initialized size ends up past the end of the
file.

Fixes: b041ca562526 ("ntfs: update iomap and address space operations")
Cc: stable@vger.kernel.org
Signed-off-by: Zhan Xusheng <zhanxusheng@xiaomi.com>
---
v5:
- Check for a failed write-back of the zeroes against the writeback
  error sequence sampled before the zeroing, not with
  filemap_write_and_wait_range().  A direct read that flushes the same
  folios and fails clears AS_EIO first, so the fault went on and moved
  the initialized size over the gap (Baolin).  The sample also
  reports a write-back error on the file that nothing has reported
  yet, so such a file fails the fault as well.
- Not changed, raised again by Sashiko on v4:
  - The unlocked read of the initialized size can tear on 32-bit.
    About a dozen stores to it do not take size_lock either, so that
    wants its own change.
  - A fault past the initialized size drops the folio, is retried and
    waits for the write-back of its gap.  The gap has to be on disk
    before the initialized size covers it, so each fault that skips
    ahead pays for its own gap; faults in order do not skip ahead.
  - mmap() now waits for that write-back under mmap_lock.  It already
    zeroed the gap there without this patch, and only does so for a
    shared writable range past the initialized size.

v4: https://lore.kernel.org/all/20261205092448.3416486-1-zhanxusheng1024@gmail.com/
v3: https://lore.kernel.org/all/20261204035543.2835520-1-zhanxusheng1024@gmail.com/
v2: https://lore.kernel.org/all/20261201125126.1651071-1-zhanxusheng1024@gmail.com/
v1: https://lore.kernel.org/all/20261130030220.1100209-1-zhanxusheng1024@gmail.com/

Tested in a VM on ntfs-next dfefdcb22d58 with 64K clusters, all free
space filled with a known pattern first.  Baolin's case: a 4K file
mapped 48M, fallocated and grown to 48M, a store at 32M while another
thread does O_DIRECT reads of [0, 64K) that fail through fail-nth and
make-it-fail, 4 runs:

          store        old bytes in [4K, 64K) after remount
  v4      went through 61440, 61440, 0, 0
  v5      SIGBUS       0, 0, 0, 0

The cases of v4 give the same results: 0 old bytes for the example
and for a direct read racing the store or mmap(), 65536 for both sizes
after the truncate race, and no write I/O for 200 gapped writes.  mmap,
fsx (buffered and O_DIRECT), insert/collapse range, aio, partial
O_DIRECT and the short write cases give the same results with and
without the patch.  No lockdep or KASAN reports.

 fs/ntfs/file.c  | 21 +++++++++++++++++++--
 fs/ntfs/inode.c | 40 +++++++++++++++++++++++++++++++++++-----
 fs/ntfs/inode.h |  2 +-
 3 files changed, 55 insertions(+), 8 deletions(-)

diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index 31ff35176e05..4183e8cbf543 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -1135,7 +1135,7 @@ ssize_t ntfs_file_write_iter(struct kiocb *iocb, struct iov_iter *from)
 
 	if (NInoNonResident(ni) && !NInoCompressed(ni) &&
 	    end > old_init_size) {
-		ret = ntfs_extend_initialized_size(vi, pos, end);
+		ret = ntfs_extend_initialized_size(vi, pos, end, false);
 		if (ret < 0)
 			goto out;
 	}
@@ -1177,6 +1177,7 @@ static vm_fault_t ntfs_filemap_page_mkwrite(struct vm_fault *vmf)
 	struct inode *inode = file_inode(vmf->vma->vm_file);
 	struct address_space *mapping = inode->i_mapping;
 	bool stream = ntfs_inode_is_named_stream(NTFS_I(inode));
+	loff_t pos;
 	int err;
 	vm_fault_t ret;
 
@@ -1195,6 +1196,22 @@ static vm_fault_t ntfs_filemap_page_mkwrite(struct vm_fault *vmf)
 		file_update_time(vmf->vma->vm_file);
 	}
 
+	/*
+	 * Making the page writable moves the initialized size up to its end.
+	 * If the page starts past the initialized size, zero what lies between
+	 * first, as a write there would, or the tail of the last initialized
+	 * cluster becomes readable with whatever the disk held.
+	 */
+	pos = (loff_t)vmf->pgoff << PAGE_SHIFT;
+	if (NInoNonResident(NTFS_I(inode)) &&
+	    pos > NTFS_I(inode)->initialized_size) {
+		err = -EIO;
+		if (!NVolShutdown(NTFS_I(inode)->vol))
+			err = ntfs_extend_initialized_size(inode, pos, pos, true);
+		if (err)
+			goto out_error;
+	}
+
 	/*
 	 * Serialize against truncate/fallocate which hold the lock
 	 * exclusively while invalidating pagecache and changing extents.
@@ -1237,7 +1254,7 @@ int ntfs_file_mmap_prepare(struct vm_area_desc *desc)
 			   from + desc->end - desc->start);
 
 		if (NTFS_I(inode)->initialized_size < to) {
-			err = ntfs_extend_initialized_size(inode, to, to);
+			err = ntfs_extend_initialized_size(inode, to, to, true);
 			if (err)
 				return err;
 		}
diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
index 3aac1d7d310f..c0cce6a56434 100644
--- a/fs/ntfs/inode.c
+++ b/fs/ntfs/inode.c
@@ -2595,7 +2595,8 @@ int ntfs_show_options(struct seq_file *sf, struct dentry *root)
  */
 static int __ntfs_extend_initialized_size(struct inode *vi,
 					  const loff_t offset,
-					  const loff_t new_size)
+					  const loff_t new_size,
+					  bool flush)
 {
 	struct ntfs_inode *ni = NTFS_I(vi);
 	struct ntfs_inode *mrec_ni = ntfs_base_inode(ni);
@@ -2620,6 +2621,12 @@ static int __ntfs_extend_initialized_size(struct inode *vi,
 		goto out;
 
 	if (!NInoCompressed(ni)) {
+		/*
+		 * Sample before zeroing: another flush of the range, such as
+		 * a direct read, can clear AS_EIO before this one checks it.
+		 */
+		errseq_t since = filemap_sample_wb_err(vi->i_mapping);
+
 		/*
 		 * Zeroing skips holes, so discard cached uninitialized bytes
 		 * before making them visible to writes or shared mappings.
@@ -2634,6 +2641,23 @@ static int __ntfs_extend_initialized_size(struct inode *vi,
 					       &ntfs_iomap_folio_ops, NULL);
 			if (err)
 				goto out;
+			/*
+			 * A direct read that is not excluded by i_rwsem and has
+			 * already flushed the page cache would read the gap from
+			 * disk once the initialized size covers it.
+			 */
+			if (flush) {
+				err = filemap_fdatawrite_range(vi->i_mapping,
+							       old_init_size,
+							       offset - 1);
+				filemap_fdatawait_range_keep_errors(vi->i_mapping,
+						old_init_size, offset - 1);
+				if (!err)
+					err = filemap_check_wb_err(vi->i_mapping,
+								   since);
+				if (err)
+					goto out;
+			}
 		}
 	}
 
@@ -2645,12 +2669,18 @@ static int __ntfs_extend_initialized_size(struct inode *vi,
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
+	 * A page fault or mmap() looks at the file size without the lock, so
+	 * a truncate may have shrunk the file since: don't initialize past it.
+	 */
+	if (new_size <= i_size_read(vi))
+		err = __ntfs_extend_initialized_size(vi, offset, new_size,
+						     flush);
 	filemap_invalidate_unlock(vi->i_mapping);
 	return err;
 }
@@ -4176,7 +4206,7 @@ s64 ntfs_inode_attr_pwrite(struct inode *vi, s64 pos, s64 count, u8 *buf, bool s
 		 * invalidate lock.
 		 */
 		ret = __ntfs_extend_initialized_size(vi, pos + count,
-				pos + count);
+				pos + count, false);
 		modified |= ni->initialized_size != old_init_size;
 		if (!ret)
 			ret = ntfs_attr_fallocate(ni, pos, count, true);
diff --git a/fs/ntfs/inode.h b/fs/ntfs/inode.h
index 8c1929bebe44..622c89a021ee 100644
--- a/fs/ntfs/inode.h
+++ b/fs/ntfs/inode.h
@@ -381,7 +381,7 @@ static inline void ntfs_commit_inode(struct inode *vi)
 
 int ntfs_inode_sync_filename(struct ntfs_inode *ni);
 int ntfs_extend_initialized_size(struct inode *vi, const loff_t offset,
-		const loff_t new_size);
+				 const loff_t new_size, bool flush);
 void ntfs_set_vfs_operations(struct inode *inode, mode_t mode, dev_t dev);
 struct folio *ntfs_get_locked_folio(struct address_space *mapping,
 		pgoff_t index, pgoff_t end_index, struct file_ra_state *ra);

base-commit: dfefdcb22d581ba4606caf43720efbca72d6dd59
-- 
2.43.0

