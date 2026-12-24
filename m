Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798095716;
	b=Lf+7tT+kU4KH035BoGGdXeN4C0eJnUfkaHG40OB0kljzZWi0dDTE3rVI5Nx8gitpxDmC
	 9tApXo6PK1t6nhk1Gdf5uAG08XdHH5fNcdKCHZtvEsIwgu97wcljPDn2azK4qFYqrpXoK
	 KVfWjOhUg9QECYhwJLTnysRQ6ffikL7mbpJa5B98BJ/BmrV+6u/uJAfeeQ8VYM/sMVPcK
	 b69VBwlIthZY13752VqmpriRXECN6NwdV8tCxT1Z4jbVyaWa1vTY5BDIUb94QJGB/SLd9
	 0/yFvfYTZhzcBGC+XlVIvio1lP2zesdr+XWr3Bv5HMaMeIgJWp++9c3/ImUbK3Au/cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798095716;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=B9k/An5e1bmdeHb5YRx3ye0nStHKdtx1Soki9xBB76s=;
	b=RbyLRkkkRE7M1cCUG8aBq1ZOnNWYMnfd9Ms9J7N9maJhFQHb1ttInQEOFizLyZ+QIJMw
	 QayS4TSWB8bGrcRQhYwfV0UA/rCfzLBTjVKhTsEgMb/hietXmPa2Och2te7RAsws6inJg
	 peLSUxil6nACM7wzVS1g4lR6udIlPwsJRqojsYOMZXD+OoGBeyEJjnxXQqtpS0REuTo3Q
	 JnzS37isIEQN8NOBE1jLR7cHaQX6IRYy15ol+vbB5x5qDrK8X8DatzSeMxe4SkSrPn9jq
	 /nWEzipjM4A4Fzi38Q61PI+0DTkuBx30J7oMDsMtzO7LV5v5mOEbivViwj0GAiTySPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=eYpxcq5H;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0B93606A31F
	for <ntfs@lists.linux.dev>; Thu, 24 Dec 2026 07:01:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0B93606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=eYpxcq5H
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=B9
	k/An5e1bmdeHb5YRx3ye0nStHKdtx1Soki9xBB76s=; b=eYpxcq5HOV4PHgL4eq
	1Z4fhCtXfUH6GoTyIoqh2xoQPr+/rA3pta6jKZI6GgqbGsdAyRj1vfPZcuMDMx9K
	TilCPtYXVg3D+db/CcxQqbhz6zVs95Per1QQzyj2OWPslgGLw+8CQU437HUJFRUa
	+hU/XO/WMU4/pTK8c8sXZgvLI=
Received: from localhost.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgD3v7tNwyxrfMVwNg--.18864S7;
	Thu, 24 Dec 2026 15:01:40 +0800 (CST)
From: Dandan Wu <dand_wu@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin12138@163.com
Cc: ntfs@lists.linux.dev,
	dand_wu@163.com,
	Dandan Wu <wudandan@kylinos.cn>,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v5 05/16] ntfs: trace MFT record allocation and I/O
Date: Thu, 24 Dec 2026 15:01:11 +0800
Message-Id: <20261224070122.1439722-6-dand_wu@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261224070122.1439722-1-dand_wu@163.com>
References: <20261224070122.1439722-1-dand_wu@163.com>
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
X-CM-TRANSID:QCgvCgD3v7tNwyxrfMVwNg--.18864S7
X-Coremail-Antispam: 1Uf129KBjvAXoW3Zw1kCr1DuFyDWr4kWr43Awb_yoW8GF4UCo
	ZFvrZ09r4rKr18A3Wvkw1kX3Zxuas8CF4fAr45CrZrCF1vgw1DJw40yw13Kay3W3WFgw4q
	9r17tan5XFZxJrykn29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
	AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjTRpv3bDUUUU
X-CM-SenderInfo: xgdqvslzx6il2tof0z/xtbC6hTrg2ssw1TAsQAA33

From: Dandan Wu <wudandan@kylinos.cn>

Trace MFT mapping failures, record allocation, freeing and writes. Identify
records by device and MFT number so extent inodes can be traced too.
Share one event class for mapping, allocation, free and write results.
The I/O completion event records the containing folio range and error.

Co-developed-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Dandan Wu <wudandan@kylinos.cn>
---
 fs/ntfs/mft.c        |  64 ++++++++++++++++++------
 fs/ntfs/ntfs_trace.h | 113 +++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 161 insertions(+), 16 deletions(-)

diff --git a/fs/ntfs/mft.c b/fs/ntfs/mft.c
index 2f281b7ece52..da644e777cb3 100644
--- a/fs/ntfs/mft.c
+++ b/fs/ntfs/mft.c
@@ -16,12 +16,13 @@
 #include <linux/math64.h>
 
 #include "bitmap.h"
 #include "lcnalloc.h"
 #include "mft.h"
 #include "ntfs.h"
+#include "ntfs_trace.h"
 
 /*
  * ntfs_mft_record_check - Check the consistency of an MFT record
  *
  * Make sure its general fields are safe, then examine all its
  * attributes and apply generic checks to them.
@@ -211,12 +212,13 @@ struct mft_record *map_mft_record(struct ntfs_inode *ni)
 	if (ni->folio)
 		return (struct mft_record *)ni->mrec;
 
 	m = map_mft_record_folio(ni);
 	if (!IS_ERR(m))
 		return m;
+	trace_ntfs_mft_map(ni->vol, ni->mft_no, PTR_ERR(m));
 
 	atomic_dec(&ni->count);
 	if (PTR_ERR(m) != -EINTR && PTR_ERR(m) != -ERESTARTSYS)
 		ntfs_error(ni->vol->sb, "Failed with error code %lu.", -PTR_ERR(m));
 	return m;
 }
@@ -475,12 +477,13 @@ static void ntfs_mft_end_io(struct bio *bio)
 	int err;
 
 	if (bio->bi_status)
 		err = blk_status_to_errno(bio->bi_status);
 	else
 		err = ctx->error;
+	trace_ntfs_mft_write_end_io(ctx->vol, folio, err);
 	if (err) {
 		mapping_set_error(ctx->mapping, err);
 		NVolSetErrors(ctx->vol);
 		ntfs_error(ctx->vol->sb, "I/O error while writing MFT: %d",
 			   err);
 	}
@@ -693,12 +696,13 @@ int write_mft_record_nolock(struct ntfs_inode *ni, struct mft_record *m, int syn
 	struct bio *parent, *child = NULL;
 	unsigned int nr_units;
 	int err = 0;
 	u8 *kaddr;
 	struct mft_record *fixup_m;
 
+	trace_ntfs_mft_write_enter(ni, sync);
 	ntfs_debug("Entering for inode 0x%llx.", ni->mft_no);
 
 	WARN_ON(NInoAttr(ni));
 	WARN_ON(!folio_test_locked(folio));
 
 	if (folio_test_writeback(folio))
@@ -785,16 +789,18 @@ int write_mft_record_nolock(struct ntfs_inode *ni, struct mft_record *m, int syn
 
 	if (unlikely(err)) {
 		/* I/O error during writing.  This is really bad! */
 		ntfs_error(vol->sb,
 			"I/O error while writing mft record 0x%llx!  Marking base inode as bad.  You should unmount the volume and run chkdsk.",
 			ni->mft_no);
+		trace_ntfs_mft_write_exit(vol, ni->mft_no, err);
 		return err;
 	}
 done:
 	ntfs_debug("Done.");
+	trace_ntfs_mft_write_exit(vol, ni->mft_no, 0);
 	return 0;
 put_bios_out:
 	if (child)
 		bio_put(child);
 	bio_put(parent);
 unmap_err_out:
@@ -811,12 +817,13 @@ int write_mft_record_nolock(struct ntfs_inode *ni, struct mft_record *m, int syn
 			"Not enough memory to write mft record. Redirtying so the write is retried later.");
 		mark_mft_record_dirty(ni);
 		if (!sync)
 			err = 0;
 	} else
 		NVolSetErrors(vol);
+	trace_ntfs_mft_write_exit(vol, ni->mft_no, err);
 	return err;
 }
 
 static int ntfs_test_inode_wb(struct inode *vi, u64 ino, void *data)
 {
 	struct ntfs_attr *na = data;
@@ -2357,26 +2364,35 @@ int ntfs_mft_record_alloc(struct ntfs_volume *vol, const int mode,
 	__le16 seq_no, usn;
 	bool record_formatted = false, from_reserve = false, tail_alloc = false;
 	bool reserve_created = false;
 	bool forced_reserved_record = false;
 	unsigned int memalloc_flags;
 
-	if (base_ni && *ni)
-		return -EINVAL;
+	trace_ntfs_mft_alloc_enter(vol, base_ni, mode, mft_data_vcn);
+	if (base_ni && *ni) {
+		err = -EINVAL;
+		goto trace_out;
+	}
 
 	/* @mode and @base_ni are mutually exclusive. */
-	if (mode && base_ni)
-		return -EINVAL;
+	if (mode && base_ni) {
+		err = -EINVAL;
+		goto trace_out;
+	}
 	if (mft_data_vcn >= 0 &&
-	    (!base_ni || base_ni->mft_no != FILE_MFT))
-		return -EINVAL;
+	    (!base_ni || base_ni->mft_no != FILE_MFT)) {
+		err = -EINVAL;
+		goto trace_out;
+	}
 	if (mft_data_vcn >= 0) {
 		u64 vbo;
 
-		if ((u64)mft_data_vcn > (U64_MAX >> vol->cluster_size_bits))
-			return -EOVERFLOW;
+		if ((u64)mft_data_vcn > (U64_MAX >> vol->cluster_size_bits)) {
+			err = -EOVERFLOW;
+			goto trace_out;
+		}
 		vbo = (u64)mft_data_vcn << vol->cluster_size_bits;
 		/*
 		 * The whole extent record must be reachable without this
 		 * extent, including when an MFT record spans multiple clusters.
 		 */
 		max_mft_no = vbo >> vol->mft_record_size_bits;
@@ -2435,13 +2451,14 @@ int ntfs_mft_record_alloc(struct ntfs_volume *vol, const int mode,
 	if (bit != -ENOSPC) {
 		if (!base_ni || base_ni->mft_no != FILE_MFT) {
 			up_write(&vol->mftbmp_lock);
 			mutex_unlock(&mft_ni->mrec_lock);
 		}
 		memalloc_nofs_restore(memalloc_flags);
-		return bit;
+		err = bit;
+		goto trace_out;
 	}
 
 	if (base_ni && base_ni->mft_no == FILE_MFT) {
 		static const u8 bootstrap_records[] = {
 			FILE_reserved15, FILE_reserved12, FILE_reserved13,
 			FILE_reserved14,
@@ -2458,13 +2475,14 @@ int ntfs_mft_record_alloc(struct ntfs_volume *vol, const int mode,
 			forced_reserved_record = true;
 			ntfs_debug("Using reserved MFT record %lld to bootstrap metadata extension.",
 				   bit);
 			goto have_alloc_rec;
 		}
 		memalloc_nofs_restore(memalloc_flags);
-		return bit;
+		err = bit;
+		goto trace_out;
 	}
 
 	/*
 	 * No free mft records left.  If the mft bitmap already covers more
 	 * than the currently used mft records, the next records are all free,
 	 * so we can simply allocate the first unused mft record.
@@ -2900,12 +2918,13 @@ int ntfs_mft_record_alloc(struct ntfs_volume *vol, const int mode,
 			base_ni ? "extent " : "", bit);
 	(*ni)->mft_no = bit;
 	if (ni_mrec)
 		*ni_mrec = (*ni)->mrec;
 	if (!forced_reserved_record)
 		ntfs_dec_free_mft_records(vol, 1);
+	trace_ntfs_mft_alloc_exit(vol, bit, 0);
 	return 0;
 undo_data_init:
 	write_lock_irqsave(&mft_ni->size_lock, flags);
 	mft_ni->initialized_size = old_data_initialized;
 	i_size_write(vol->mft_ino, old_data_size);
 	write_unlock_irqrestore(&mft_ni->size_lock, flags);
@@ -2924,22 +2943,25 @@ int ntfs_mft_record_alloc(struct ntfs_volume *vol, const int mode,
 	if (!base_ni || base_ni->mft_no != FILE_MFT)
 		up_write(&vol->mftbmp_lock);
 err_out:
 	if (!base_ni || base_ni->mft_no != FILE_MFT)
 		mutex_unlock(&mft_ni->mrec_lock);
 	memalloc_nofs_restore(memalloc_flags);
-	return err;
+	goto trace_out;
 max_err_out:
 	ntfs_warning(vol->sb,
 		"Cannot allocate mft record because the maximum number of inodes (2^32) has already been reached.");
 	if (!base_ni || base_ni->mft_no != FILE_MFT) {
 		up_write(&vol->mftbmp_lock);
 		mutex_unlock(&mft_ni->mrec_lock);
 	}
 	memalloc_nofs_restore(memalloc_flags);
-	return -ENOSPC;
+	err = -ENOSPC;
+trace_out:
+	trace_ntfs_mft_alloc_exit(vol, U64_MAX, err);
+	return err;
 }
 
 /*
  * ntfs_mft_record_free - free an mft record on an ntfs volume
  * @vol:	volume on which to free the mft record
  * @ni:		open ntfs inode of the mft record to free
@@ -2962,25 +2984,31 @@ int ntfs_mft_record_free(struct ntfs_volume *vol, struct ntfs_inode *ni)
 	struct ntfs_inode *base_ni;
 	bool keep_reserved;
 
 	if (!vol || !ni)
 		return -EINVAL;
 
+	/* Cache the mft reference for later. */
+	mft_no = ni->mft_no;
+	trace_ntfs_mft_free_enter(vol, mft_no);
+
 	/* The freed record goes out right away, the rest of the deletion can't. */
 	err = ntfs_emergency_state(vol);
-	if (err)
+	if (err) {
+		trace_ntfs_mft_free_exit(vol, mft_no, err);
 		return err;
+	}
 
 	ntfs_debug("Entering for inode 0x%llx.\n", (long long)ni->mft_no);
 
 	ni_mrec = map_mft_record(ni);
-	if (IS_ERR(ni_mrec))
+	if (IS_ERR(ni_mrec)) {
+		trace_ntfs_mft_free_exit(vol, mft_no, -EIO);
 		return -EIO;
+	}
 
-	/* Cache the mft reference for later. */
-	mft_no = ni->mft_no;
 	if (likely(ni->nr_extents >= 0))
 		base_ni = ni;
 	else
 		base_ni = ni->ext.base_ntfs_ino;
 	keep_reserved = mft_no >= FILE_reserved12 &&
 			mft_no <= FILE_reserved15 &&
@@ -3007,12 +3035,13 @@ int ntfs_mft_record_free(struct ntfs_volume *vol, struct ntfs_inode *ni)
 
 	down_read(&NTFS_I(vol->mft_ino)->runlist.lock);
 	err = ntfs_get_block_mft_record(NTFS_I(vol->mft_ino), ni);
 	up_read(&NTFS_I(vol->mft_ino)->runlist.lock);
 	if (err) {
 		unmap_mft_record(ni);
+		trace_ntfs_mft_free_exit(vol, mft_no, err);
 		return err;
 	}
 
 	/*
 	 * Set the ntfs inode dirty and write it out.  We do not need to worry
 	 * about the base inode here since whatever caused the extent mft
@@ -3022,12 +3051,13 @@ int ntfs_mft_record_free(struct ntfs_volume *vol, struct ntfs_inode *ni)
 	err = write_mft_record(ni, ni_mrec, 1);
 	if (err)
 		goto sync_rollback;
 
 	if (keep_reserved) {
 		unmap_mft_record(ni);
+		trace_ntfs_mft_free_exit(vol, mft_no, 0);
 		return 0;
 	}
 
 	/* Clear the bit in the $MFT/$BITMAP corresponding to this record. */
 	memalloc_flags = memalloc_nofs_save();
 	if (base_ni->mft_no != FILE_MFT)
@@ -3042,12 +3072,13 @@ int ntfs_mft_record_free(struct ntfs_volume *vol, struct ntfs_inode *ni)
 	if (base_ni->mft_no != FILE_MFT)
 		up_write(&vol->mftbmp_lock);
 	memalloc_nofs_restore(memalloc_flags);
 	if (err)
 		goto bitmap_rollback;
 	unmap_mft_record(ni);
+	trace_ntfs_mft_free_exit(vol, mft_no, 0);
 	return 0;
 
 	/* Rollback what we did... */
 bitmap_rollback:
 	memalloc_flags = memalloc_nofs_save();
 	if (base_ni->mft_no != FILE_MFT)
@@ -3063,12 +3094,13 @@ int ntfs_mft_record_free(struct ntfs_volume *vol, struct ntfs_inode *ni)
 	ni_mrec->flags |= MFT_RECORD_IN_USE;
 	ni_mrec->sequence_number = old_seq_no;
 	ni_mrec->base_mft_record = old_base_mft_record;
 	NInoSetDirty(ni);
 	write_mft_record(ni, ni_mrec, 0);
 	unmap_mft_record(ni);
+	trace_ntfs_mft_free_exit(vol, mft_no, err);
 	return err;
 }
 
 static bool ntfs_add_mft_io_unit(struct bio *bio, struct folio *folio,
 				 const struct ntfs_mft_io_unit *unit)
 {
diff --git a/fs/ntfs/ntfs_trace.h b/fs/ntfs/ntfs_trace.h
index 795233122cb5..fb4fbb73d59a 100644
--- a/fs/ntfs/ntfs_trace.h
+++ b/fs/ntfs/ntfs_trace.h
@@ -398,12 +398,125 @@ TRACE_EVENT(ntfs_write_inode_enter,
 		  __entry->attr_type,
 		  __print_hex_str(__get_dynamic_array(name),
 				  __get_dynamic_array_len(name)),
 		  __entry->sync)
 );
 
+DECLARE_EVENT_CLASS(ntfs_mft_error_class,
+	TP_PROTO(struct ntfs_volume *vol, u64 mft_no, int error),
+	TP_ARGS(vol, mft_no, error),
+	TP_STRUCT__entry(
+		__field(u64, mft_no)
+		__field(dev_t, dev)
+		__field(int, error)
+	),
+	TP_fast_assign(
+		__entry->dev = vol->sb->s_dev;
+		__entry->mft_no = mft_no;
+		__entry->error = error;
+	),
+	TP_printk("dev %d:%d mft_no 0x%llx error %d",
+		  MAJOR(__entry->dev), MINOR(__entry->dev),
+		  __entry->mft_no, __entry->error)
+);
+
+DEFINE_EVENT(ntfs_mft_error_class, ntfs_mft_map,
+	TP_PROTO(struct ntfs_volume *vol, u64 mft_no, int error),
+	TP_ARGS(vol, mft_no, error)
+);
+
+TRACE_EVENT(ntfs_mft_free_enter,
+	TP_PROTO(struct ntfs_volume *vol, u64 mft_no),
+	TP_ARGS(vol, mft_no),
+	TP_STRUCT__entry(
+		__field(u64, mft_no)
+		__field(dev_t, dev)
+	),
+	TP_fast_assign(
+		__entry->dev = vol->sb->s_dev;
+		__entry->mft_no = mft_no;
+	),
+	TP_printk("dev %d:%d mft_no 0x%llx",
+		  MAJOR(__entry->dev), MINOR(__entry->dev),
+		  __entry->mft_no)
+);
+
+DEFINE_EVENT(ntfs_mft_error_class, ntfs_mft_free_exit,
+	TP_PROTO(struct ntfs_volume *vol, u64 mft_no, int error),
+	TP_ARGS(vol, mft_no, error)
+);
+
+TRACE_EVENT(ntfs_mft_alloc_enter,
+	TP_PROTO(struct ntfs_volume *vol, const struct ntfs_inode *base_ni,
+		 int mode, s64 mft_data_vcn),
+	TP_ARGS(vol, base_ni, mode, mft_data_vcn),
+	TP_STRUCT__entry(
+		__field(u64, base_mft_no)
+		__field(s64, mft_data_vcn)
+		__field(dev_t, dev)
+		__field(int, mode)
+	),
+	TP_fast_assign(
+		__entry->dev = vol->sb->s_dev;
+		__entry->base_mft_no = base_ni ? base_ni->mft_no : U64_MAX;
+		__entry->mode = mode;
+		__entry->mft_data_vcn = mft_data_vcn;
+	),
+	TP_printk("dev %d:%d base_mft_no 0x%llx mode 0%o mft_data_vcn %lld",
+		  MAJOR(__entry->dev), MINOR(__entry->dev),
+		  __entry->base_mft_no, __entry->mode, __entry->mft_data_vcn)
+);
+
+DEFINE_EVENT(ntfs_mft_error_class, ntfs_mft_alloc_exit,
+	TP_PROTO(struct ntfs_volume *vol, u64 mft_no, int error),
+	TP_ARGS(vol, mft_no, error)
+);
+
+TRACE_EVENT(ntfs_mft_write_enter,
+	TP_PROTO(struct ntfs_inode *ni, int sync),
+	TP_ARGS(ni, sync),
+	TP_STRUCT__entry(
+		__field(u64, mft_no)
+		__field(dev_t, dev)
+		__field(int, sync)
+	),
+	TP_fast_assign(
+		__entry->dev = ni->vol->sb->s_dev;
+		__entry->mft_no = ni->mft_no;
+		__entry->sync = sync;
+	),
+	TP_printk("dev %d:%d mft_no 0x%llx sync %d",
+		  MAJOR(__entry->dev), MINOR(__entry->dev),
+		  __entry->mft_no, __entry->sync)
+);
+
+DEFINE_EVENT(ntfs_mft_error_class, ntfs_mft_write_exit,
+	TP_PROTO(struct ntfs_volume *vol, u64 mft_no, int error),
+	TP_ARGS(vol, mft_no, error)
+);
+
+TRACE_EVENT(ntfs_mft_write_end_io,
+	TP_PROTO(struct ntfs_volume *vol, struct folio *folio, int error),
+	TP_ARGS(vol, folio, error),
+	TP_STRUCT__entry(
+		__field(loff_t, pos)
+		__field(size_t, length)
+		__field(dev_t, dev)
+		__field(int, error)
+	),
+	TP_fast_assign(
+		__entry->dev = vol->sb->s_dev;
+		__entry->pos = folio_pos(folio);
+		__entry->length = folio_size(folio);
+		__entry->error = error;
+	),
+	TP_printk("dev %d:%d pos %lld length %zu error %d",
+		  MAJOR(__entry->dev), MINOR(__entry->dev),
+		  __entry->pos, __entry->length, __entry->error)
+);
+
 #endif /* _NTFS_TRACE_H */
 
 #undef TRACE_INCLUDE_PATH
 #define TRACE_INCLUDE_PATH .
 #undef TRACE_INCLUDE_FILE
 #define TRACE_INCLUDE_FILE ntfs_trace

