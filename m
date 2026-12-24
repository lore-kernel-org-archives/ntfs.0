Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798079718;
	b=ghmmjm41hNky41qw5zWaVjaxOvoiTG86rTX45MViE2VEXXFbSL4YXAFyWeekDZyCxsH+
	 fqGvuRqOPABTzSPLAtSHP4hm2xzjYLkEDXwnnaHhRHt+30/d4dbAoqdIe+O9li0EcYzHq
	 c16UTAUQ2/sWPjoSHMuvrXcHi+T/lBe36FHhoafDnqDwHLUe6wNjynZT07YmrQSE6tNWN
	 Qv1m5awoMxEhQKQppMSLtptfl3KCVv5urqVKhmBqGJTTEsEyWvjGZiTShsxDb29Gs/5pz
	 qOH6fMylaTeiZ6vSBNJWrUiM6TW1L0w/MJ4+LQ/asowE4ceakYUkcryrGeJzWkSIsvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798079718;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=d12Y6YIiI9Mjgi2uhG7F0z1rVuzo5eLiqouhfvh8kjI=;
	b=xOtPlQo6wS/ev17K6xsmJpEdW38LSzZFYSBvjJdqdm/e4Jg4Hdz38kqwzw3x9xavS0jK
	 shO4MZNTL1evBecjl34gfDZqsuCIp5COntd4c7WY/NYPZbz7oMhbIyHko+LzQBB5q5HUC
	 mlGHyokPZoV1PSmmytq0iXYluO7a8imeWel1JWvGPa9tMGWwuxFu4ClwFVU5k/X/p0n6N
	 QJKicxTeIGW1gNPen1+8h4ppzUUSg+D16RyyYVsMZG1Z31Q61mPyQS/3s//INqlc5TNhE
	 RF22XOP6bR0SSiWJtTmyV53e+j125CeFi3a0q2jvgIUrhbWSozCViDdMnhTwRpUXKFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eTLY2ECm;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02C6F606A31A
	for <ntfs@lists.linux.dev>; Thu, 24 Dec 2026 02:35:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02C6F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eTLY2ECm
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so1199403a91.0
        for <ntfs@lists.linux.dev>; Wed, 23 Dec 2026 18:35:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798079717; x=1798684517; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=d12Y6YIiI9Mjgi2uhG7F0z1rVuzo5eLiqouhfvh8kjI=;
        b=eTLY2ECmkePknl4r+5k/dFpX67R714A0KaHCIGQbsREPGhIsLIzd9WWHncu1P2FsA+
         9+ell0luZooewHutwhjc0wiyfbNMunURuoXoTxRPqDVkb+mmioaXvY5GdXucV8qZj3MS
         yGsw1YqjVzY0pQpnwdBNC4rGqX1R7Iu6xlzLjQVlw8SUsYxryZqUgzAvD+EdUBDHniMo
         SgTnBNs0ykAutEozJpLliquPZUZiLyUOoqZDOLkt4BgAPgt99jcYIAmXZUVpWEFJQq1y
         G71b869Hk55MjVmpFleAZ6Hm5YRBFBgsQEEMlI+gTjLlNl5U3ZFhcPkBs2i1SuyeFo14
         GW7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798079717; x=1798684517;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d12Y6YIiI9Mjgi2uhG7F0z1rVuzo5eLiqouhfvh8kjI=;
        b=oJDt1Zv8fIo3p2g1iyFxqYxX8L+Dfzhc13m/lPfESMQ2AL6O7YWjZaohPAQjuo7ksA
         nLMf78mA3foLhsE8G3J0dkkAPIckxggeODguoqq8QFNt7SEABUTbRWZYMirUnyaJb4Gb
         vDXv6HALh+BWkbxeEmbl/1dr4sbQDxK2Nz91hrvzlk23YXkuvzusQSK2l/s/yZlbF2hp
         XdYSI2Z6DclNQQc0ZYFtx8+B5BldY34s5op/uEmSAkUs5S4Z4nxg7QZ1p4wkqNk2NfSL
         ZI3nAUNsJaFX9UMyM1JBwT8thseKvk8K1n/ip7IdniYc0mM/SWlGOJm78immjQ8hMxcG
         SR5Q==
X-Forwarded-Encrypted: i=1; AL+hErGae0H1QM8d4lVW0QHPTzxtfDjLXuahdy+uxObvzF61xVaGXGViguYqKxY7x84bZBudGi61@lists.linux.dev
X-Gm-Message-State: AB4q+uE/G5X/uVv+AvG/ulpy+HuZDFyQ+YIMXMdgCfHeGFxuLQzsvcsJ
	V4FLgzpAoqRBZXs+E7ba6iYjND4COo0da4uuDa848cdrgV+Us+mMzjCy
X-Gm-Gg: AZFdTZfou5wT2oz5K+aNXj7k1dSg1AkphvkaiaFLdn/49AHEwotlM8PAdD/kECCbg9n
	mwJoxz+fkKHbcsoqdTgZSZvcz/CMntnzYWW6ubUleVOftc+hTVOhR7++JuALcXAOWSpICoX/LWV
	glmHqKc5zjiaMc4e1P1OAGbG2Ob8HisAQdwHEcht1ci4cX1oBRuxUrOeMNMG/wXlFzEz6T5FWIs
	sRZ01CfxkJlgXXHHiYRjIY6Qxe2wpydeABEM+kTeAoP1wFfQHvyHHrTKYf3Ua5o8oicjWVyckT2
	4PcDskJ3+AlqTBCvEYSdk+aA3jngZHw2ND/kjBTUlXpSdCpEitua8qNq9lBNr/v9whDZ69b60+L
	ZQS0gm/p229cTCDYBgewyTdxW4BwhlWkypywIxpwo6KECZZFpGRQFiu3UNF7gU20RWV2w5JsrtT
	lN5Ewy/+u4gTsfv5ZQLWjpLBheiUHTJWwKCVaX5Qxgf8lAQ38oq2GSqChTXgtKBpy4WLi+EzFvl
	aczKW7NWxxMJ3a82h6V8XLxKxRAga+ZwxMjQEPkEEUTuyR6eVlty/No9u00+YP+uW5K4XkpyIgZ
	Ix8Zt+WMOHE3T0QKTkFv5NMneFF66lSgrQN3YKLnfIoKp+8wMy0zRVSpRZO73tIHTH1aJxFnuS4
	HnIOtPapW4t+EriaYOE05LzTby8tQBTYthg==
X-Received: by 2002:a17:90b:1809:b0:3bb:47bc:e88a with SMTP id 98e67ed59e1d1-3bbbb6b6092mr5885124a91.52.1798079716886;
        Wed, 23 Dec 2026 18:35:16 -0800 (PST)
Received: from hyunchul-PC01.tail461a24.ts.net ([211.173.3.137])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462529bbsm12030913b3a.23.2026.12.23.18.35.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 18:35:16 -0800 (PST)
From: Hyunchul Lee <hyc.lee@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Hyunchul Lee <hyc.lee@gmail.com>,
	Baolin Liu <liubaolin@kylinos.cn>,
	ntfs@lists.linux.dev,
	Victor Probio Lopes <victor.probio@gmail.com>
Subject: [PATCH] ntfs: write $LogFile runs directly when resetting the journal
Date: Thu, 24 Dec 2026 11:34:38 +0900
Message-ID: <20261224023438.2840822-1-hyc.lee@gmail.com>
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

ntfs_empty_logfile() resets the journal by dirtying block device
folios for writeback. To find each folio, ntfs_bdev_write() narrows
the physical page index to pgoff_t. On 32-bit systems with 4 KiB
pages, the index wraps at 16 TiB and can select the wrong folio.

Readahead and ntfs_read_metadata_folio() also read journal data
that the reset immediately overwrites with 0xff. Only the first
cluster write is followed by an explicit wait for writeback, so
later write errors can go unnoticed.

Write each run with bios using 64-bit sector numbers and a single
page of 0xff bytes. Wait for all bios in each run and flush the
device before marking the journal empty. Keep the volume read-only
if the reset fails, even with errors=continue.

Fixes: 5218cd102aec ("ntfs: update misc operations")
Reported-by: Victor Probio Lopes <victor.probio@gmail.com>
Closes: https://lore.kernel.org/linux-fsdevel/CAJMVJtSLXcMaejzfGxAgm3FftJxwMXi7sN1-QY3mm-ux9RJ5EQ@mail.gmail.com/
Signed-off-by: Hyunchul Lee <hyc.lee@gmail.com>
---
 fs/ntfs/bdev-io.c |  48 ----------
 fs/ntfs/logfile.c | 239 +++++++++++++++++++++-------------------------
 fs/ntfs/logfile.h |   2 +-
 fs/ntfs/ntfs.h    |   1 -
 fs/ntfs/super.c   |  46 ++++-----
 5 files changed, 135 insertions(+), 201 deletions(-)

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
index cdc951309d0c..1ce05554e27a 100644
--- a/fs/ntfs/logfile.c
+++ b/fs/ntfs/logfile.c
@@ -627,155 +627,136 @@ bool ntfs_check_logfile(struct inode *log_vi, struct restart_page_header **rp)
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
+				  loff_t start, u64 bytes)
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
+		/* Submit before allocating another bio from the same pool. */
+		atomic_inc(&io.pending);
+		submit_bio(bio);
+		cond_resched();
+	}
+
+	/* Drop the submitter's reference and drain any outstanding bios. */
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
+int ntfs_empty_logfile(struct inode *log_vi)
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
+	for (vcn = 0; vcn < end_vcn; ) {
+		struct runlist_element *rl;
+		s64 offset, len, lcn;
 
-	ra = kzalloc_obj(*ra, GFP_NOFS);
-	if (!ra)
-		goto err;
-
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
 
-		do {
-			err = ntfs_bdev_write(sb, empty_buf, start,
-						  vol->cluster_size);
-			if (err) {
-				ntfs_error(sb, "ntfs_dev_write failed, err : %d\n", err);
-				goto io_err;
-			}
-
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
+				ntfs_cluster_to_bytes(vol, lcn),
+				ntfs_cluster_to_bytes(vol, len));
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
index dadb56fd0b18..dcb55d0a4500 100644
--- a/fs/ntfs/logfile.h
+++ b/fs/ntfs/logfile.h
@@ -241,5 +241,5 @@ struct log_client_record {
 
 bool ntfs_check_logfile(struct inode *log_vi,
 		struct restart_page_header **rp);
-bool ntfs_empty_logfile(struct inode *log_vi);
+int ntfs_empty_logfile(struct inode *log_vi);
 #endif /* _LINUX_NTFS_LOGFILE_H */
diff --git a/fs/ntfs/ntfs.h b/fs/ntfs/ntfs.h
index 1d0f539e6dfd..3357ed2b0634 100644
--- a/fs/ntfs/ntfs.h
+++ b/fs/ntfs/ntfs.h
@@ -294,6 +294,5 @@ struct folio *ntfs_read_metadata_folio(struct address_space *mapping,
 
 /* From fs/ntfs/bdev-io.c */
 int ntfs_bdev_read(struct block_device *bdev, char *data, loff_t start, size_t size);
-int ntfs_bdev_write(struct super_block *sb, void *buf, loff_t start, size_t size);
 
 #endif /* _LINUX_NTFS_H */
diff --git a/fs/ntfs/super.c b/fs/ntfs/super.c
index d96ce00194af..9355d739e394 100644
--- a/fs/ntfs/super.c
+++ b/fs/ntfs/super.c
@@ -297,6 +297,22 @@ static int ntfs_parse_param(struct fs_context *fc, struct fs_parameter *param)
 
 static int ntfs_sync_volume_dirty_state(struct ntfs_volume *vol);
 
+static int ntfs_start_logfile_reset(struct ntfs_volume *vol)
+{
+	int err;
+
+	if (NVolLogFileEmpty(vol))
+		return 0;
+	err = ntfs_empty_logfile(vol->logfile_ino);
+	if (err) {
+		NVolSetErrors(vol);
+		ntfs_error(vol->sb, "Failed to reset LogFile (%d). Run chkdsk.", err);
+		return -EROFS;
+	}
+	NVolSetLogFileEmpty(vol);
+	return 0;
+}
+
 static int ntfs_reconfigure(struct fs_context *fc)
 {
 	struct super_block *sb = fc->root->d_sb;
@@ -313,13 +329,13 @@ static int ntfs_reconfigure(struct fs_context *fc)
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
@@ -334,7 +350,7 @@ static int ntfs_reconfigure(struct fs_context *fc)
 				   es);
 			return -EROFS;
 		}
-		if (NVolErrors(vol)) {
+		if (NVolErrors(vol) || NVolShutdown(vol)) {
 			ntfs_error(sb, "Volume has errors and is read-only%s",
 					es);
 			return -EROFS;
@@ -352,12 +368,7 @@ static int ntfs_reconfigure(struct fs_context *fc)
 					le16_to_cpu(vol->vol_flags), es);
 			return -EROFS;
 		}
-		if (vol->logfile_ino && !ntfs_empty_logfile(vol->logfile_ino)) {
-			ntfs_error(sb, "Failed to empty journal LogFile%s",
-					es);
-			NVolSetErrors(vol);
-			return -EROFS;
-		}
+		return ntfs_start_logfile_reset(vol);
 	} else if (!sb_rdonly(sb) && (fc->sb_flags & SB_RDONLY)) {
 		/* Remounting read-only. */
 		/*
@@ -1973,18 +1984,9 @@ static int load_system_files(struct ntfs_volume *vol)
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
+	if (!sb_rdonly(sb) && ntfs_start_logfile_reset(vol))
 		sb->s_flags |= SB_RDONLY;
-		NVolSetErrors(vol);
-	}
+
 	/* If on NTFS versions before 3.0, we are done. */
 	if (unlikely(vol->major_ver < 3))
 		return 0;
-- 
2.43.0

