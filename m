Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798519550;
	b=Q/K1w8+o0Cxcf+SORx2aCyv5ybb35yW8eNhedmxC0AjgV06Z9lDvkua6pMz29R5Bgi+j
	 am7I87EbrEikcI8WVYuXg7NBPfjhcN/qtFC33ft2YfoMQCGwlJkjCgE+YUW8W75jieDUW
	 Z8rw0GeuJQMp0FAiqxKXfmYFlWsYnSRILlBCcKeUnSvYEh+dU8Zz4mwg4To5TC37BswSi
	 ZAizp1cKdztbIUHStLklh1D7cYPpQfjf2kZTkkuF4MK1mfpdaPL874WeTzghQ8fVgZA/k
	 SpjiRSOg1w69q/sxpwB7IWzQMzLu0zRDs7iRCXLyMtuT0N9kZ2FN1XsfIybJeibwhtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798519550;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6x3c2FhtzPnKBF61pZb9fHww7V+Uao0N53ElKM0xyZk=;
	b=esMwy8+0ntRjsdCso16ATETletet8lxTIiRrbXT/yJtRbtxr3wl7B118qUzIHHBWbYIF
	 BaIjSvqhNWbbB8LdF5WmE2k8ZHUOGK2L9fLWzv9adeI7VpxFiBNS0xJVX0hSqmph9QIHo
	 LBtcrXyez1fr3ovrsStgNxLhuVHl57PndpVZwdbYTn454s74rRdAJjWimwonUpKF6QsHA
	 wUq+eQ/5/oQzPpR/nENugFYEl7P4HVnI8IAgs+IQJ8HuAvTK6eL2FrblTL3C0B4fnNLwB
	 HbyhEFJ8orMME9CdnIQ48IV1BVH1RodN8RBYW9/i8tCVPY94kQHZBQjujRa9nvHWIIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VFjPnc39;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D045606A31F
	for <ntfs@lists.linux.dev>; Tue, 29 Dec 2026 04:45:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D045606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VFjPnc39
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce1b8d16c31so2603026a12.1
        for <ntfs@lists.linux.dev>; Mon, 28 Dec 2026 20:45:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798519549; x=1799124349; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6x3c2FhtzPnKBF61pZb9fHww7V+Uao0N53ElKM0xyZk=;
        b=VFjPnc39pI6EwdxKL/3qAdeL53gqW5sb3m2cfODS6wMDh9O2+boDGnUuC/1r+MfuCX
         M/xB2cAlzW5KmnHugM5Eum5ZNCiOao7fzcnti8j7txg0GDYI1j+m7flXLJKURIeNUeXg
         QkR2AsyWIpEBnpbZK3t8bJyqMzLC9FjdL8rwxpSBbbmEVIp5ljpVitZyX4l42CXo+dM0
         trrMGeIAek+aDv9NIh3BaKmGluG8UZJAKBOHIhCY0f1GBYhY80eSG4+TOHZLJlcRtDTp
         We+mkbbXDmtoGCAEwEqSHYTvhOfp2hYIwOSKc+teEPzGmqOEpjf53iRaKnEW44HSIy0f
         V95A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798519549; x=1799124349;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6x3c2FhtzPnKBF61pZb9fHww7V+Uao0N53ElKM0xyZk=;
        b=wZ2yS5zYYxCK9c3bDIEZSLl1h2tJ8kpycSq5GFCvPm4HnnQrvNLpqOW9G60ptGotZe
         N09+8xNgbuOhxNA3HYXQflnll/VneWfga64az18h/Y1mitbfhoTyQhRlPcSt80q0vCcy
         ZXfi9hki7ajCNmuiXcKWY8ZAjYqD0rX/HBNS/AtCDyzlpcgNrMeuYGjUmOEbs6Ifk7zn
         KCxtiZ1GKCpOW+atZnLZ4/TmLa7IxPggKe8ofg1RmzPfymkcgaMq4M4dTPX+mCELFH2k
         T6z/Ns52f5kxyncov5ywy+oO0exXr+1cvliQpaK3ghc+dqr7E7aC2lGrc9zAHHQl9CMZ
         DNGg==
X-Forwarded-Encrypted: i=1; AL+hErEOxntmAnV6wXQ8p8BoZClNHRoPY9m2rtJCbb3aO37zONXtMzn1o7SSeLeYQUR2IWzBseQd@lists.linux.dev
X-Gm-Message-State: AB4q+uEhUUL6K67acllArhVndEHkCdNnwRGxIrQro0sNWTV6mid1kwT4
	Fb5ViNknLMgjoLzXxy4UPJTDpmAfokN9fiJPslEdZ0nBpySKQ/+lpL5O
X-Gm-Gg: AZFdTZcZtIngXv4useJ3nvPrGg6r94RaxBgYAfSdClSYbl851ijNg+XAiA5yhlup2lT
	0K7+NykP+yWDdwy+LhhhPVo+lX6v1UfSkYLYarHSu5jin02JirY8+mpDek0m0yPFwX16ShEx+a4
	/lv1VGAjxPEU+RAl391GB6Ks8d4rOD/Wd6Kr4SAtMxBwSb8zm4U5i97wnuKkrXvLF/MLejCSZeu
	WcCBo7NhxWXp8JvSDyBMSoZrbre63/QRcCvCogPDlyR/LNNC/O/34s/UArx3rImJGFSEDxbqQhn
	zm5OZ+PDPrAPY7t+Ou1yinU+PVomwNVE+E64vDEONmLxas/rVEviy7LIjuZPpHrjsRxLGkdDhT+
	6ipjQ45rNVxUD4gljyibAp6roOKZiM74/nE4xiUwJGcvWGdIBrfO7ycfisggi0dEOqZZ5ErfriX
	n0OpdODZa6I1WJlJ2BU/iXAQ8OgtPOdX8x7+P3Oa6QMxbd8c+2eyqQXO3013Azp7xzn9ltWQpUN
	q3cScpShxxcP8+29yYl2HSW0OKTNRFaRWV9+JNKqPXFZ4jIGz3tVjV8nqzpGYUDqWfmNjUxpVGi
	EXrJ1nUZemmcjon8q3nLSgGSQEuVwxnHuG27DZCwiwDSllB/BOkCNeRgbr5gLLsv3vCYt90zWo8
	hbPGbO5z2RYZOgtFVqxIWUKPbGBPEFttiQw==
X-Received: by 2002:a17:90b:1a88:b0:3b4:1cd1:c1c5 with SMTP id 98e67ed59e1d1-3bbbb6beed4mr14682620a91.29.1798519548336;
        Mon, 28 Dec 2026 20:45:48 -0800 (PST)
Received: from hyunchul-PC01.tail461a24.ts.net ([211.173.3.137])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc95d30c93sm8212279a91.12.2026.12.28.20.45.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 20:45:47 -0800 (PST)
From: Hyunchul Lee <hyc.lee@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Hyunchul Lee <hyc.lee@gmail.com>,
	Baolin Liu <liubaolin@kylinos.cn>,
	ntfs@lists.linux.dev,
	Victor Probio Lopes <victor.probio@gmail.com>
Subject: [PATCH v3] ntfs: reset $LogFile with bios and mark partial resets dirty
Date: Tue, 29 Dec 2026 13:45:30 +0900
Message-ID: <20261229044530.345702-1-hyc.lee@gmail.com>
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

Resetting $LogFile through the block device page cache can overwrite
the wrong folios. With 4 KiB pages on 32-bit systems the physical
page index wraps at 16 TiB. The reset also reads data it is about to
overwrite and only waits for writeback of the first cluster.

Skip holes and reject any other negative LCN before adding the offset
within the run. Write each mapped run with 64-bit sector numbers and
a single page of 0xff bytes. Drain the bios for each run and flush
the device before marking the log empty. On failure, record the error
and keep the volume read-only even with errors=continue.

A read-only unmount will not persist the error. If any reset bio was
submitted or the initial mount repaired $Bitmap for $BadClus, commit
and flush VOLUME_IS_DIRTY after dropping the reset locks. Track
submission across runs so an early allocation failure leaves an
untouched volume clean while a later failure still prompts chkdsk.
Defer panic on nested errors during initial mount until the original
reset error is reported.

Fixes: 5218cd102aec ("ntfs: update misc operations")
Reported-by: Victor Probio Lopes <victor.probio@gmail.com>
Closes: https://lore.kernel.org/linux-fsdevel/CAJMVJtSLXcMaejzfGxAgm3FftJxwMXi7sN1-QY3mm-ux9RJ5EQ@mail.gmail.com/
Signed-off-by: Hyunchul Lee <hyc.lee@gmail.com>
---
Changes since v2
- Reject negative LCNs other than LCN_HOLE before adding the run
  offset in ntfs_empty_logfile(), as suggested by Sashiko.

Changes since v1
- On reset failure, commit and flush VOLUME_IS_DIRTY before falling
  back to read-only mode.
- Share the $Volume commit code with the read-only remount path.
  On reset failure, try to flush even if the $Volume write fails.

 fs/ntfs/bdev-io.c |  48 ---------
 fs/ntfs/logfile.c | 246 ++++++++++++++++++++++------------------------
 fs/ntfs/logfile.h |   2 +-
 fs/ntfs/ntfs.h    |   1 -
 fs/ntfs/super.c   | 133 +++++++++++++++----------
 5 files changed, 200 insertions(+), 230 deletions(-)

diff --git a/fs/ntfs/bdev-io.c b/fs/ntfs/bdev-io.c
index afb1d1df37e0..7db940ca50b5 100644
--- a/fs/ntfs/bdev-io.c
+++ b/fs/ntfs/bdev-io.c
@@ -70,51 +70,3 @@ int ntfs_bdev_read(struct block_device *bdev, char *data, loff_t start, size_t s
 		invalidate_kernel_vmap_range(data, size);
 	return error;
 }
-
-/*
- * ntfs_bdev_write - Update block device contents via page cache
- * @sb:		super block of the mounted NTFS filesystem
- * @buf:	source buffer containing data to write
- * @start:	starting byte offset on the block device
- * @size:	number of bytes to write
- *
- * Writes @size bytes from @buf to the block device (sb->s_bdev) starting
- * at byte offset @start. The write is performed entirely through the page
- * cache of the block device's address space.
- */
-int ntfs_bdev_write(struct super_block *sb, void *buf, loff_t start, size_t size)
-{
-	pgoff_t idx, idx_end;
-	loff_t offset, end = start + size;
-	u32 from, to, buf_off = 0;
-	struct folio *folio;
-
-	idx = start >> PAGE_SHIFT;
-	idx_end = end >> PAGE_SHIFT;
-	from = start & ~PAGE_MASK;
-
-	if (idx == idx_end)
-		idx_end++;
-
-	for (; idx < idx_end; idx++, from = 0) {
-		u32 len;
-
-		folio = ntfs_read_metadata_folio(sb->s_bdev->bd_mapping, idx);
-		if (IS_ERR(folio)) {
-			ntfs_error(sb, "Unable to read %ld page", idx);
-			return PTR_ERR(folio);
-		}
-
-		offset = (loff_t)idx << PAGE_SHIFT;
-		to = min_t(u32, end - offset, PAGE_SIZE);
-		len = to - from;
-
-		memcpy_to_folio(folio, from, buf + buf_off, len);
-		buf_off += len;
-		folio_mark_uptodate(folio);
-		folio_mark_dirty(folio);
-		folio_put(folio);
-	}
-
-	return 0;
-}
diff --git a/fs/ntfs/logfile.c b/fs/ntfs/logfile.c
index cdc951309d0c..fe8f61fdaa9f 100644
--- a/fs/ntfs/logfile.c
+++ b/fs/ntfs/logfile.c
@@ -627,155 +627,143 @@ bool ntfs_check_logfile(struct inode *log_vi, struct restart_page_header **rp)
 	return false;
 }
 
+struct ntfs_logfile_io {
+	struct completion done;
+	atomic_t pending;
+	int error;
+};
+
+static void ntfs_logfile_end_io(struct bio *bio)
+{
+	struct ntfs_logfile_io *io = bio->bi_private;
+
+	if (bio->bi_status)
+		cmpxchg(&io->error, 0, blk_status_to_errno(bio->bi_status));
+	bio_put(bio);
+	if (atomic_dec_and_test(&io->pending))
+		complete(&io->done);
+}
+
+static int ntfs_reset_logfile_run(struct block_device *bdev, struct page *page,
+				  loff_t start, u64 bytes, bool *submitted)
+{
+	const u64 cache_max = ((u64)ULONG_MAX << PAGE_SHIFT) | (PAGE_SIZE - 1);
+	u64 cache_end = min(start + bytes - 1, cache_max);
+	u64 first = (u64)start >> PAGE_SHIFT;
+	u64 last = cache_end >> PAGE_SHIFT;
+	struct ntfs_logfile_io io = { .pending = ATOMIC_INIT(1) };
+	int err = 0, invalidate_err;
+
+	/*
+	 * Only the cache range is limited by pgoff_t on 32-bit.
+	 * Boundary folios may contain dirty data outside the log.
+	 */
+	if (first <= last) {
+		err = sync_blockdev_range(bdev, start, cache_end);
+		if (err)
+			return err;
+		err = invalidate_inode_pages2_range(bdev->bd_mapping, first, last);
+		if (err)
+			return err;
+	}
+
+	init_completion(&io.done);
+	while (bytes && !READ_ONCE(io.error)) {
+		unsigned int len = min_t(u64, bytes, BIO_MAX_VECS * PAGE_SIZE);
+		struct bio *bio;
+
+		bio = bio_alloc(bdev, DIV_ROUND_UP(len, PAGE_SIZE),
+				REQ_OP_WRITE | REQ_META, GFP_NOFS);
+		bio->bi_private = &io;
+		bio->bi_end_io = ntfs_logfile_end_io;
+		bio->bi_iter.bi_sector = ntfs_bytes_to_bio_sector(start);
+		start += len;
+		bytes -= len;
+		while (len) {
+			unsigned int n = min_t(unsigned int, len, PAGE_SIZE);
+
+			__bio_add_page(bio, page, n, 0);
+			len -= n;
+		}
+		atomic_inc(&io.pending);
+		*submitted = true;
+		submit_bio(bio);
+		cond_resched();
+	}
+
+	/* The submitter holds the initial reference. */
+	if (!atomic_dec_and_test(&io.pending))
+		wait_for_completion_io(&io.done);
+	err = io.error;
+
+	/* Compressed reads can repopulate boundary folios during I/O. */
+	if (first > last)
+		return err;
+	invalidate_err = invalidate_inode_pages2_range(bdev->bd_mapping, first, last);
+	return err ?: invalidate_err;
+}
+
 /*
  * ntfs_empty_logfile - empty the contents of the LogFile journal
  * @log_vi:	struct inode of loaded journal LogFile to empty
+ * @submitted:	true if any write bio was submitted
  *
- * Empty the contents of the LogFile journal @log_vi and return 'true' on
- * success and 'false' on error.
- *
- * This function assumes that the LogFile journal has already been consistency
- * checked by a call to ntfs_check_logfile() and that ntfs_is_logfile_clean()
- * has been used to ensure that the LogFile is clean.
+ * The caller must check the log and rule out hibernation first.
  */
-bool ntfs_empty_logfile(struct inode *log_vi)
+int ntfs_empty_logfile(struct inode *log_vi, bool *submitted)
 {
-	s64 vcn, end_vcn;
 	struct ntfs_inode *log_ni = NTFS_I(log_vi);
 	struct ntfs_volume *vol = log_ni->vol;
-	struct super_block *sb = vol->sb;
-	struct runlist_element *rl;
+	struct block_device *bdev = vol->sb->s_bdev;
+	struct page *page;
 	unsigned long flags;
-	int err;
-	bool should_wait = true;
-	char *empty_buf = NULL;
-	struct file_ra_state *ra = NULL;
+	s64 vcn, end_vcn;
+	int err = 0;
 
-	ntfs_debug("Entering.");
-	if (NVolLogFileEmpty(vol)) {
-		ntfs_debug("Done.");
-		return true;
-	}
+	*submitted = false;
+	page = alloc_page(GFP_NOFS);
+	if (!page)
+		return -ENOMEM;
+	memset(page_address(page), 0xff, PAGE_SIZE);
 
-	/*
-	 * We cannot use ntfs_attr_set() because we may be still in the middle
-	 * of a mount operation.  Thus we do the emptying by hand by first
-	 * zapping the page cache pages for the LogFile/DATA attribute and
-	 * then emptying each of the buffers in each of the clusters specified
-	 * by the runlist by hand.
-	 */
-	vcn = 0;
 	read_lock_irqsave(&log_ni->size_lock, flags);
 	end_vcn = (log_ni->initialized_size + vol->cluster_size_mask) >>
 			vol->cluster_size_bits;
 	read_unlock_irqrestore(&log_ni->size_lock, flags);
+
+	filemap_invalidate_lock(log_vi->i_mapping);
 	truncate_inode_pages(log_vi->i_mapping, 0);
 	down_write(&log_ni->runlist.lock);
-	rl = log_ni->runlist.rl;
-	if (unlikely(!rl || vcn < rl->vcn || !rl->length)) {
-map_vcn:
-		err = ntfs_map_runlist_nolock(log_ni, vcn, NULL);
-		if (err) {
-			ntfs_error(sb, "Failed to map runlist fragment (error %d).", -err);
-			goto err;
-		}
-		rl = log_ni->runlist.rl;
-	}
-	/* Seek to the runlist element containing @vcn. */
-	while (rl->length && vcn >= rl[1].vcn)
-		rl++;
-
-	err = -ENOMEM;
-	empty_buf = kvzalloc(vol->cluster_size, GFP_NOFS);
-	if (!empty_buf)
-		goto err;
-
-	memset(empty_buf, 0xff, vol->cluster_size);
-
-	ra = kzalloc_obj(*ra, GFP_NOFS);
-	if (!ra)
-		goto err;
+	for (vcn = 0; vcn < end_vcn; ) {
+		struct runlist_element *rl;
+		s64 offset, len, lcn;
 
-	file_ra_state_init(ra, sb->s_bdev->bd_mapping);
-	do {
-		s64 lcn;
-		loff_t start, end;
-		s64 len;
-
-		/*
-		 * If this run is not mapped map it now and start again as the
-		 * runlist will have been updated.
-		 */
-		lcn = rl->lcn;
-		if (unlikely(lcn == LCN_RL_NOT_MAPPED)) {
-			vcn = rl->vcn;
-			kvfree(empty_buf);
-			empty_buf = NULL;
-			kfree(ra);
-			ra = NULL;
-			goto map_vcn;
+		rl = ntfs_attr_find_vcn_nolock(log_ni, vcn, NULL);
+		if (IS_ERR(rl)) {
+			err = PTR_ERR(rl);
+			break;
 		}
-		/* If this run is not valid abort with an error. */
-		if (unlikely(!rl->length || lcn < LCN_HOLE))
-			goto rl_err;
-		/* Skip holes. */
-		if (lcn == LCN_HOLE)
+		/* Mapping an extent can merge runs across vcn. */
+		offset = vcn - rl->vcn;
+		len = min(rl->length - offset, end_vcn - vcn);
+		vcn += len;
+		if (rl->lcn == LCN_HOLE)
 			continue;
-		start = NTFS_CLU_TO_B(vol, lcn);
-		len = rl->length;
-		if (rl[1].vcn > end_vcn)
-			len = end_vcn - rl->vcn;
-		end = NTFS_CLU_TO_B(vol, lcn + len);
-
-		page_cache_sync_readahead(sb->s_bdev->bd_mapping, ra, NULL,
-			start >> PAGE_SHIFT, (end - start) >> PAGE_SHIFT);
-
-		do {
-			err = ntfs_bdev_write(sb, empty_buf, start,
-						  vol->cluster_size);
-			if (err) {
-				ntfs_error(sb, "ntfs_dev_write failed, err : %d\n", err);
-				goto io_err;
-			}
+		if (rl->lcn < 0) {
+			err = -EIO;
+			break;
+		}
 
-			/*
-			 * Submit the buffer and wait for i/o to complete but
-			 * only for the first buffer so we do not miss really
-			 * serious i/o errors.  Once the first buffer has
-			 * completed ignore errors afterwards as we can assume
-			 * that if one buffer worked all of them will work.
-			 */
-			if (should_wait) {
-				should_wait = false;
-				err = filemap_write_and_wait_range(sb->s_bdev->bd_mapping,
-						start, start + vol->cluster_size);
-				if (err)
-					goto io_err;
-			}
-			start += vol->cluster_size;
-		} while (start < end);
-	} while ((++rl)->vcn < end_vcn);
-	up_write(&log_ni->runlist.lock);
-	kvfree(empty_buf);
-	kfree(ra);
-	truncate_inode_pages(log_vi->i_mapping, 0);
-	/* Set the flag so we do not have to do it again on remount. */
-	NVolSetLogFileEmpty(vol);
-	ntfs_debug("Done.");
-	return true;
-io_err:
-	ntfs_error(sb, "Failed to write buffer.  Unmount and run chkdsk.");
-	goto dirty_err;
-rl_err:
-	ntfs_error(sb, "Runlist is corrupt.  Unmount and run chkdsk.");
-dirty_err:
-	NVolSetErrors(vol);
-	err = -EIO;
-err:
-	kvfree(empty_buf);
-	kfree(ra);
+		lcn = rl->lcn + offset;
+		err = ntfs_reset_logfile_run(bdev, page,
+					     ntfs_cluster_to_bytes(vol, lcn),
+					     ntfs_cluster_to_bytes(vol, len),
+					     submitted);
+		if (err)
+			break;
+	}
 	up_write(&log_ni->runlist.lock);
-	ntfs_error(sb, "Failed to fill LogFile with 0xff bytes (error %d).",
-			-err);
-	return false;
+	filemap_invalidate_unlock(log_vi->i_mapping);
+	__free_page(page);
+	return err ?: blkdev_issue_flush(bdev);
 }
diff --git a/fs/ntfs/logfile.h b/fs/ntfs/logfile.h
index dadb56fd0b18..47116e4414fc 100644
--- a/fs/ntfs/logfile.h
+++ b/fs/ntfs/logfile.h
@@ -241,5 +241,5 @@ struct log_client_record {
 
 bool ntfs_check_logfile(struct inode *log_vi,
 		struct restart_page_header **rp);
-bool ntfs_empty_logfile(struct inode *log_vi);
+int ntfs_empty_logfile(struct inode *log_vi, bool *submitted);
 #endif /* _LINUX_NTFS_LOGFILE_H */
diff --git a/fs/ntfs/ntfs.h b/fs/ntfs/ntfs.h
index 6de2bdc22f25..0c93d1dbef15 100644
--- a/fs/ntfs/ntfs.h
+++ b/fs/ntfs/ntfs.h
@@ -293,6 +293,5 @@ struct folio *ntfs_read_metadata_folio(struct address_space *mapping,
 
 /* From fs/ntfs/bdev-io.c */
 int ntfs_bdev_read(struct block_device *bdev, char *data, loff_t start, size_t size);
-int ntfs_bdev_write(struct super_block *sb, void *buf, loff_t start, size_t size);
 
 #endif /* _LINUX_NTFS_H */
diff --git a/fs/ntfs/super.c b/fs/ntfs/super.c
index b204755f4992..6d861d171552 100644
--- a/fs/ntfs/super.c
+++ b/fs/ntfs/super.c
@@ -299,6 +299,70 @@ static int ntfs_parse_param(struct fs_context *fc, struct fs_parameter *param)
 
 static int ntfs_sync_volume_dirty_state(struct ntfs_volume *vol);
 
+static int ntfs_commit_volume_flags(struct ntfs_volume *vol, bool flush_on_error)
+{
+	struct super_block *sb = vol->sb;
+	int err, flush_err;
+
+	/* ntfs_commit_inode() would discard the error. */
+	err = __ntfs_write_inode(vol->vol_ino, 1);
+	if (err) {
+		ntfs_warning(sb,
+			     "Failed to commit volume information flags.  Run chkdsk.");
+	} else if (NInoDirty(NTFS_I(vol->vol_ino))) {
+		ntfs_warning(sb,
+			     "Volume information flags remain dirty after commit.  Run chkdsk.");
+		err = -EIO;
+	}
+	if (err && !flush_on_error)
+		return err;
+
+	/* The $MFT write may have succeeded even if $MFTMirr failed. */
+	flush_err = blkdev_issue_flush(sb->s_bdev);
+	if (flush_err)
+		ntfs_warning(sb,
+			     "Failed to flush volume information flags.  Run chkdsk.");
+	return err ?: flush_err;
+}
+
+static int ntfs_start_logfile_reset(struct ntfs_volume *vol,
+				    bool bitmap_repaired)
+{
+	bool defer_panic, submitted;
+	int err;
+
+	if (NVolLogFileEmpty(vol))
+		return 0;
+
+	/* Defer panic so we can mark the volume dirty on failure. */
+	defer_panic = !sb_rdonly(vol->sb) && vol->on_errors == ON_ERRORS_PANIC;
+	if (defer_panic)
+		vol->on_errors = ON_ERRORS_CONTINUE;
+
+	err = ntfs_empty_logfile(vol->logfile_ino, &submitted);
+	if (err) {
+		NVolSetErrors(vol);
+
+		/* A read-only unmount skips the dirty bit update. */
+		if (submitted || bitmap_repaired) {
+			if (ntfs_sync_volume_dirty_state(vol))
+				ntfs_warning(vol->sb,
+					     "Failed to mark the volume dirty.");
+			else
+				ntfs_commit_volume_flags(vol, true);
+		}
+	}
+	if (defer_panic)
+		vol->on_errors = ON_ERRORS_PANIC;
+	if (err) {
+		ntfs_error(vol->sb, "Failed to reset LogFile (%d). Run chkdsk.",
+			   err);
+		return -EROFS;
+	}
+	NVolSetLogFileEmpty(vol);
+	return 0;
+}
+
 static int ntfs_reconfigure(struct fs_context *fc)
 {
 	struct super_block *sb = fc->root->d_sb;
@@ -317,13 +381,13 @@ static int ntfs_reconfigure(struct fs_context *fc)
 			return err;
 	}
 
+	if (!(fc->sb_flags_mask & SB_RDONLY))
+		return 0;
+
 	/*
 	 * For the read-write compiled driver, if we are remounting read-write,
 	 * make sure there are no volume errors and that no unsupported volume
-	 * flags are set.  Also, empty the logfile journal as it would become
-	 * stale as soon as something is written to the volume and mark the
-	 * volume dirty so that chkdsk is run if the volume is not umounted
-	 * cleanly.
+	 * flags are set.
 	 *
 	 * When remounting read-only, mark the volume clean if no volume errors
 	 * have occurred.
@@ -338,7 +402,7 @@ static int ntfs_reconfigure(struct fs_context *fc)
 				   es);
 			return -EROFS;
 		}
-		if (NVolErrors(vol)) {
+		if (NVolErrors(vol) || NVolShutdown(vol)) {
 			ntfs_error(sb, "Volume has errors and is read-only%s",
 					es);
 			return -EROFS;
@@ -356,12 +420,7 @@ static int ntfs_reconfigure(struct fs_context *fc)
 					le16_to_cpu(vol->vol_flags), es);
 			return -EROFS;
 		}
-		if (vol->logfile_ino && !ntfs_empty_logfile(vol->logfile_ino)) {
-			ntfs_error(sb, "Failed to empty journal LogFile%s",
-					es);
-			NVolSetErrors(vol);
-			return -EROFS;
-		}
+		return ntfs_start_logfile_reset(vol, false);
 	} else if (!sb_rdonly(sb) && (fc->sb_flags & SB_RDONLY)) {
 		/* Remounting read-only. */
 		/*
@@ -394,28 +453,9 @@ static int ntfs_reconfigure(struct fs_context *fc)
 			}
 		}
 		if (NInoDirty(NTFS_I(vol->vol_ino))) {
-			/* ntfs_commit_inode() would discard the error. */
-			err = __ntfs_write_inode(vol->vol_ino, 1);
-			if (err) {
-				ntfs_warning(sb,
-					"Failed to commit volume information flags.  Run chkdsk.");
+			err = ntfs_commit_volume_flags(vol, false);
+			if (err)
 				return err;
-			}
-			/*
-			 * write_mft_record() redirties the record on
-			 * -ENOMEM and still reports success.
-			 */
-			if (NInoDirty(NTFS_I(vol->vol_ino))) {
-				ntfs_warning(sb,
-					"Volume information flags remain dirty after commit.  Run chkdsk.");
-				return -EIO;
-			}
-			err = blkdev_issue_flush(sb->s_bdev);
-			if (err) {
-				ntfs_warning(sb,
-					"Failed to flush volume information flags.  Run chkdsk.");
-				return err;
-			}
 		}
 	}
 
@@ -574,12 +614,9 @@ int ntfs_set_volume_flags(struct ntfs_volume *vol, __le16 flags)
  * and every persistence point re-derives the on-disk bit from it; the
  * last one, ntfs_put_super(), runs after evict_inodes() on a quiesced
  * filesystem, so a volume that is read-write at unmount time cannot
- * unmount clean.  A volume that is already read-only when the error is
- * recorded (an earlier remount-ro) has no persistence point left and
- * keeps whatever on-disk bit it had; that behaviour is unchanged.  The
- * residual window is a crash between the error and the next
- * persistence point.  errors=remount-ro keeps the superblock read-write
- * and ntfs_error_work() persists the error state right away.
+ * unmount clean.  Runtime errors on SB_RDONLY mounts stay in memory.
+ * With errors=remount-ro, ntfs_error_work() marks the volume dirty
+ * in the emergency read-only state.
  *
  * This is the single point that persists the in-memory error state to disk.
  * The runtime error paths only record NVolErrors() because they run under a
@@ -1670,7 +1707,8 @@ static int ntfs_validate_badclus(const struct runlist *runlist, s64 clusters,
  * before repairing $Bitmap, and let the later free-space scan account for
  * the reservations without subtracting the bad-cluster count again.
  */
-static int load_and_check_badclus(struct ntfs_volume *vol)
+static int load_and_check_badclus(struct ntfs_volume *vol,
+				  bool *bitmap_repaired)
 {
 	static __le16 bad_name[] = {
 		cpu_to_le16('$'), cpu_to_le16('B'),
@@ -1754,6 +1792,7 @@ static int load_and_check_badclus(struct ntfs_volume *vol)
 		err = blkdev_issue_flush(sb->s_bdev);
 		if (err)
 			return err;
+		*bitmap_repaired = true;
 		ntfs_warning(sb,
 			     "Marked %lld bad clusters as used in $Bitmap.",
 			     free_bits);
@@ -1790,6 +1829,7 @@ static int load_system_files(struct ntfs_volume *vol)
 	struct restart_page_header *rp;
 	int err, ret = -EINVAL;
 	u8 saved_on_errors;
+	bool bitmap_repaired = false;
 
 	ntfs_debug("Entering.");
 	/* Get mft mirror inode compare the contents of $MFT and $MFTMirr. */
@@ -2008,7 +2048,7 @@ static int load_system_files(struct ntfs_volume *vol)
 	saved_on_errors = vol->on_errors;
 	if (saved_on_errors == ON_ERRORS_PANIC)
 		vol->on_errors = ON_ERRORS_REMOUNT_RO;
-	err = load_and_check_badclus(vol);
+	err = load_and_check_badclus(vol, &bitmap_repaired);
 	vol->on_errors = saved_on_errors;
 	if (err == -ENOMEM) {
 		ret = err;
@@ -2023,18 +2063,9 @@ static int load_system_files(struct ntfs_volume *vol)
 			   err);
 	}
 
-	/* If (still) a read-write mount, empty the logfile. */
-	if (!sb_rdonly(sb) &&
-	    vol->logfile_ino && !ntfs_empty_logfile(vol->logfile_ino) &&
-	    vol->on_errors == ON_ERRORS_REMOUNT_RO) {
-		static const char *es1 = "Failed to empty LogFile";
-		static const char *es2 = ".  Mount in Windows.";
-
-		/* Convert to a read-only mount. */
-		ntfs_error(sb, "%s.  Mounting read-only%s", es1, es2);
+	if (!sb_rdonly(sb) && ntfs_start_logfile_reset(vol, bitmap_repaired))
 		sb->s_flags |= SB_RDONLY;
-		NVolSetErrors(vol);
-	}
+
 	/* If on NTFS versions before 3.0, we are done. */
 	if (unlikely(vol->major_ver < 3))
 		return 0;

base-commit: 2e776dbff0f60554ee49924e7b1937578d0b31a9
-- 
2.43.0

