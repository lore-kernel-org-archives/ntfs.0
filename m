Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796113677;
	b=VsallPO2iP2gElAxJim6MA01MPAd6SqCkziIkWZ6iPzFfpdy5KxeeW7bj21BGXk7NDnO
	 aTlxdUTphjCOYCrvUTZ/aEFClWTA6vTrN3Zbc8DPZK/acoyYt/lxyTXTNoFdTWv0cASLy
	 2BxMlYK/ptPWmwq0zimKnQkImbrS6bNn79oLsKblwoynKlXryB90I7DR3MSDv+j3dQu6W
	 xveD0QLEpSPtSj6d8jaILtqRvSzfAytMIQ59FQPLQKrya35Pvfyt4M967xDpXo1hWXe4c
	 lSIGyTVgqC9iLuSZsNQcmok2F21pLdqZIwUpDrHkiqXVp9Pok9DnbSYK4ZqriEYd6tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113677;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=EbstY7x/sMLeQkUPgYPtQg/e8QPRVQg4REabP1xuA7U=;
	b=HnuZvO735h/EytWAft6la9MrsVzpHGK/V4it4YUrCRbpsQiFfnmEXb83K3kTW5zI402A
	 2i9eaXnPaNSTQUt3rCv/0TecjkwItHufUAGHuj3mXBVP+LjH1s0oMndDouOca0bJn6MBT
	 Rm+JRFrFvQXiyP2bI7UIMXhsztQmTUm6NDLnMkJCGjNy9OhAGK4NU74W0FZUszgnbrU/0
	 2NuVOcR6XYqhbXQ1w50OagwcIk0gVX+9b3i9ukQkMIDuuz4GSUD3ChePVVr+ihPJX3zQG
	 E8QfSFWhWAfV3UCqmjmZGIYDRrZ+3+fnwV80JbBEGik3Y6wQSvdV38/KYAvgKwcuIfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="iOjx/sm/";
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0509606A31A
	for <ntfs@lists.linux.dev>; Tue,  1 Dec 2026 08:27:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0509606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=iOjx/sm/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Eb
	stY7x/sMLeQkUPgYPtQg/e8QPRVQg4REabP1xuA7U=; b=iOjx/sm/2JIBlGLPNi
	Oj5N+6CeyAZZ4cm2NP4X5rKfKzYJrBh8qP7mCbP1raC6wOWVHnA+V/AcOYDAQLwv
	B1PMsaqZzxzHtQlWXaaXdYIsiXRtc8Kb2EIwbuLkyly+ztOJwEg07P47uyYLTe2x
	lddDZnNGhjx/kFL8Y401Egf/c=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wCnljjuhA5rNgf+Lg--.40832S9;
	Tue, 01 Dec 2026 16:27:32 +0800 (CST)
From: Dandan Wu <dand_wu@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin12138@163.com
Cc: ntfs@lists.linux.dev,
	Dandan Wu <wudandan@kylinos.cn>,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v1 07/18] ntfs: trace MFT record allocation and I/O
Date: Tue,  1 Dec 2026 16:27:13 +0800
Message-Id: <20261201082724.1167008-8-dand_wu@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261201082724.1167008-1-dand_wu@163.com>
References: <20261201082724.1167008-1-dand_wu@163.com>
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
X-CM-TRANSID:_____wCnljjuhA5rNgf+Lg--.40832S9
X-Coremail-Antispam: 1Uf129KBjvJXoWfJryfuryDGF1xAF1kAF48Crg_yoWkZFWxpa
	sxX3sxGw4kJr47Kwn3Kw4Yya43ua4xCayUKryxW3Z3Aw4ktr1UtF47tF1kWFyFyrZ8Kwn3
	JF1q9rW5ua4UXw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0piK0P-UUUUU=
X-CM-SenderInfo: xgdqvslzx6il2tof0z/xtbC6RS8VGsOhPR0vQAA3J

From: Dandan Wu <wudandan@kylinos.cn>

Trace MFT mapping, record allocation/freeing and writes to relate
metadata activity to file operations. Use volume and record identifiers
so record events also handle extent inodes without VFS inode access.

Add MFT writepages entry/exit and end_io events. Completion ranges
identify the containing folio, not the number of bytes transferred.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Dandan Wu <wudandan@kylinos.cn>
---
 fs/ntfs/mft.c        |  74 +++++++++++++++++++-------
 fs/ntfs/ntfs_trace.h | 120 +++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 176 insertions(+), 18 deletions(-)

diff --git a/fs/ntfs/mft.c b/fs/ntfs/mft.c
index 34fccfaa11c5..4c550f763c1c 100644
--- a/fs/ntfs/mft.c
+++ b/fs/ntfs/mft.c
@@ -19,6 +19,7 @@
 #include "lcnalloc.h"
 #include "mft.h"
 #include "ntfs.h"
+#include "ntfs_trace.h"
 
 /*
  * ntfs_mft_record_check - Check the consistency of an MFT record
@@ -208,10 +209,13 @@ struct mft_record *map_mft_record(struct ntfs_inode *ni)
 	/* Make sure the ntfs inode doesn't go away. */
 	atomic_inc(&ni->count);
 
-	if (ni->folio)
+	if (ni->folio) {
+		trace_ntfs_mft_map(ni->vol, ni->mft_no, 0);
 		return (struct mft_record *)ni->mrec;
+	}
 
 	m = map_mft_record_folio(ni);
+	trace_ntfs_mft_map(ni->vol, ni->mft_no, PTR_ERR_OR_ZERO(m));
 	if (!IS_ERR(m))
 		return m;
 
@@ -474,6 +478,8 @@ static void ntfs_mft_end_io(struct bio *bio)
 		err = blk_status_to_errno(bio->bi_status);
 	else
 		err = ctx->error;
+	trace_ntfs_mft_write_end_io(ctx->vol, folio_pos(folio),
+				    folio_size(folio), err);
 	if (err) {
 		mapping_set_error(ctx->mapping, err);
 		NVolSetErrors(ctx->vol);
@@ -692,6 +698,7 @@ int write_mft_record_nolock(struct ntfs_inode *ni, struct mft_record *m, int syn
 	u8 *kaddr;
 	struct mft_record *fixup_m;
 
+	trace_ntfs_mft_write_enter(vol, ni->mft_no, sync, 0);
 	ntfs_debug("Entering for inode 0x%llx.", ni->mft_no);
 
 	WARN_ON(NInoAttr(ni));
@@ -784,10 +791,12 @@ int write_mft_record_nolock(struct ntfs_inode *ni, struct mft_record *m, int syn
 		ntfs_error(vol->sb,
 			"I/O error while writing mft record 0x%llx!  Marking base inode as bad.  You should unmount the volume and run chkdsk.",
 			ni->mft_no);
+		trace_ntfs_mft_write_exit(vol, ni->mft_no, sync, err);
 		return err;
 	}
 done:
 	ntfs_debug("Done.");
+	trace_ntfs_mft_write_exit(vol, ni->mft_no, sync, 0);
 	return 0;
 put_bios_out:
 	if (child)
@@ -810,6 +819,7 @@ int write_mft_record_nolock(struct ntfs_inode *ni, struct mft_record *m, int syn
 			err = 0;
 	} else
 		NVolSetErrors(vol);
+	trace_ntfs_mft_write_exit(vol, ni->mft_no, sync, err);
 	return err;
 }
 
@@ -2356,20 +2366,30 @@ int ntfs_mft_record_alloc(struct ntfs_volume *vol, const int mode,
 	bool forced_reserved_record = false;
 	unsigned int memalloc_flags;
 
-	if (base_ni && *ni)
-		return -EINVAL;
+	trace_ntfs_mft_alloc_enter(vol, base_ni ? base_ni->mft_no : 0,
+				   mode, mft_data_vcn, -1, 0);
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
@@ -2434,7 +2454,8 @@ int ntfs_mft_record_alloc(struct ntfs_volume *vol, const int mode,
 			mutex_unlock(&mft_ni->mrec_lock);
 		}
 		memalloc_nofs_restore(memalloc_flags);
-		return bit;
+		err = bit;
+		goto trace_out;
 	}
 
 	if (base_ni && base_ni->mft_no == FILE_MFT) {
@@ -2457,7 +2478,8 @@ int ntfs_mft_record_alloc(struct ntfs_volume *vol, const int mode,
 			goto have_alloc_rec;
 		}
 		memalloc_nofs_restore(memalloc_flags);
-		return bit;
+		err = bit;
+		goto trace_out;
 	}
 
 	/*
@@ -2899,6 +2921,8 @@ int ntfs_mft_record_alloc(struct ntfs_volume *vol, const int mode,
 		*ni_mrec = (*ni)->mrec;
 	if (!forced_reserved_record)
 		ntfs_dec_free_mft_records(vol, 1);
+	trace_ntfs_mft_alloc_exit(vol, base_ni ? base_ni->mft_no : 0,
+				  mode, mft_data_vcn, bit, 0);
 	return 0;
 undo_data_init:
 	write_lock_irqsave(&mft_ni->size_lock, flags);
@@ -2923,7 +2947,7 @@ int ntfs_mft_record_alloc(struct ntfs_volume *vol, const int mode,
 	if (!base_ni || base_ni->mft_no != FILE_MFT)
 		mutex_unlock(&mft_ni->mrec_lock);
 	memalloc_nofs_restore(memalloc_flags);
-	return err;
+	goto trace_out;
 max_err_out:
 	ntfs_warning(vol->sb,
 		"Cannot allocate mft record because the maximum number of inodes (2^32) has already been reached.");
@@ -2932,7 +2956,11 @@ int ntfs_mft_record_alloc(struct ntfs_volume *vol, const int mode,
 		mutex_unlock(&mft_ni->mrec_lock);
 	}
 	memalloc_nofs_restore(memalloc_flags);
-	return -ENOSPC;
+	err = -ENOSPC;
+trace_out:
+	trace_ntfs_mft_alloc_exit(vol, base_ni ? base_ni->mft_no : 0,
+				  mode, mft_data_vcn, -1, err);
+	return err;
 }
 
 /*
@@ -2961,14 +2989,16 @@ int ntfs_mft_record_free(struct ntfs_volume *vol, struct ntfs_inode *ni)
 	if (!vol || !ni)
 		return -EINVAL;
 
+	mft_no = ni->mft_no;
+	trace_ntfs_mft_free_enter(vol, mft_no, 0);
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
@@ -3016,6 +3046,7 @@ int ntfs_mft_record_free(struct ntfs_volume *vol, struct ntfs_inode *ni)
 
 	if (keep_reserved) {
 		unmap_mft_record(ni);
+		trace_ntfs_mft_free_exit(vol, mft_no, 0);
 		return 0;
 	}
 
@@ -3036,6 +3067,7 @@ int ntfs_mft_record_free(struct ntfs_volume *vol, struct ntfs_inode *ni)
 	if (err)
 		goto bitmap_rollback;
 	unmap_mft_record(ni);
+	trace_ntfs_mft_free_exit(vol, mft_no, 0);
 	return 0;
 
 	/* Rollback what we did... */
@@ -3057,6 +3089,7 @@ int ntfs_mft_record_free(struct ntfs_volume *vol, struct ntfs_inode *ni)
 	NInoSetDirty(ni);
 	write_mft_record(ni, ni_mrec, 0);
 	unmap_mft_record(ni);
+	trace_ntfs_mft_free_exit(vol, mft_no, err);
 	return err;
 }
 
@@ -3428,11 +3461,16 @@ int ntfs_mft_writepages(struct address_space *mapping,
 	struct folio *folio = NULL;
 	int error;
 
-	if (NVolShutdown(NTFS_I(mapping->host)->vol))
-		return -EIO;
+	trace_ntfs_mft_writepages_enter(NTFS_I(mapping->host), wbc, 0);
+	if (NVolShutdown(NTFS_I(mapping->host)->vol)) {
+		error = -EIO;
+		goto out;
+	}
 
 	while ((folio = writeback_iter(mapping, wbc, folio, &error)))
 		error = ntfs_write_mft_block(folio, wbc);
+out:
+	trace_ntfs_mft_writepages_exit(NTFS_I(mapping->host), wbc, error);
 	return error;
 }
 
diff --git a/fs/ntfs/ntfs_trace.h b/fs/ntfs/ntfs_trace.h
index ef48584b0aa2..44a7ae85da11 100644
--- a/fs/ntfs/ntfs_trace.h
+++ b/fs/ntfs/ntfs_trace.h
@@ -617,6 +617,126 @@ DEFINE_EVENT(ntfs_write_inode_class, name, \
 DEFINE_NTFS_WRITE_INODE_EVENT(ntfs_write_inode_enter);
 DEFINE_NTFS_WRITE_INODE_EVENT(ntfs_write_inode_exit);
 
+DECLARE_EVENT_CLASS(ntfs_mft_record_class,
+	TP_PROTO(struct ntfs_volume *vol, u64 mft_no, int error),
+	TP_ARGS(vol, mft_no, error),
+	TP_STRUCT__entry(
+		__field(dev_t, dev)
+		__field(u64, mft_no)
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
+#define DEFINE_NTFS_MFT_RECORD_EVENT(name) \
+DEFINE_EVENT(ntfs_mft_record_class, name, \
+	TP_PROTO(struct ntfs_volume *vol, u64 mft_no, int error), \
+	TP_ARGS(vol, mft_no, error))
+
+DEFINE_NTFS_MFT_RECORD_EVENT(ntfs_mft_map);
+DEFINE_NTFS_MFT_RECORD_EVENT(ntfs_mft_free_enter);
+DEFINE_NTFS_MFT_RECORD_EVENT(ntfs_mft_free_exit);
+
+DECLARE_EVENT_CLASS(ntfs_mft_alloc_class,
+	TP_PROTO(struct ntfs_volume *vol, u64 base_mft_no, int mode, s64 mft_data_vcn,
+		 s64 mft_no, int error),
+	TP_ARGS(vol, base_mft_no, mode, mft_data_vcn, mft_no, error),
+	TP_STRUCT__entry(
+		__field(dev_t, dev)
+		__field(u64, base_mft_no)
+		__field(int, mode)
+		__field(s64, mft_data_vcn)
+		__field(s64, mft_no)
+		__field(int, error)
+	),
+	TP_fast_assign(
+		__entry->dev = vol->sb->s_dev;
+		__entry->base_mft_no = base_mft_no;
+		__entry->mode = mode;
+		__entry->mft_data_vcn = mft_data_vcn;
+		__entry->mft_no = mft_no;
+		__entry->error = error;
+	),
+	TP_printk("dev %d:%d base_mft_no 0x%llx mode 0%o mft_data_vcn %lld mft_no %lld error %d",
+		  MAJOR(__entry->dev), MINOR(__entry->dev),
+		  __entry->base_mft_no, __entry->mode, __entry->mft_data_vcn,
+		 __entry->mft_no, __entry->error)
+);
+
+#define DEFINE_NTFS_MFT_ALLOC_EVENT(name) \
+DEFINE_EVENT(ntfs_mft_alloc_class, name, \
+	TP_PROTO(struct ntfs_volume *vol, u64 base_mft_no, int mode, s64 mft_data_vcn, \
+		 s64 mft_no, int error), \
+	TP_ARGS(vol, base_mft_no, mode, mft_data_vcn, mft_no, error))
+
+DEFINE_NTFS_MFT_ALLOC_EVENT(ntfs_mft_alloc_enter);
+DEFINE_NTFS_MFT_ALLOC_EVENT(ntfs_mft_alloc_exit);
+
+DECLARE_EVENT_CLASS(ntfs_mft_write_class,
+	TP_PROTO(struct ntfs_volume *vol, u64 mft_no, int sync, int error),
+	TP_ARGS(vol, mft_no, sync, error),
+	TP_STRUCT__entry(
+		__field(dev_t, dev)
+		__field(u64, mft_no)
+		__field(int, sync)
+		__field(int, error)
+	),
+	TP_fast_assign(
+		__entry->dev = vol->sb->s_dev;
+		__entry->mft_no = mft_no;
+		__entry->sync = sync;
+		__entry->error = error;
+	),
+	TP_printk("dev %d:%d mft_no 0x%llx sync %d error %d",
+		  MAJOR(__entry->dev), MINOR(__entry->dev),
+		  __entry->mft_no, __entry->sync, __entry->error)
+);
+
+#define DEFINE_NTFS_MFT_WRITE_EVENT(name) \
+DEFINE_EVENT(ntfs_mft_write_class, name, \
+	TP_PROTO(struct ntfs_volume *vol, u64 mft_no, int sync, int error), \
+	TP_ARGS(vol, mft_no, sync, error))
+
+DEFINE_NTFS_MFT_WRITE_EVENT(ntfs_mft_write_enter);
+DEFINE_NTFS_MFT_WRITE_EVENT(ntfs_mft_write_exit);
+
+DECLARE_EVENT_CLASS(ntfs_mft_io_class,
+	TP_PROTO(struct ntfs_volume *vol, loff_t pos, size_t length, int error),
+	TP_ARGS(vol, pos, length, error),
+	TP_STRUCT__entry(
+		__field(dev_t, dev)
+		__field(loff_t, pos)
+		__field(size_t, length)
+		__field(int, error)
+	),
+	TP_fast_assign(
+		__entry->dev = vol->sb->s_dev;
+		__entry->pos = pos;
+		__entry->length = length;
+		__entry->error = error;
+	),
+	TP_printk("dev %d:%d pos %lld length %zu error %d",
+		  MAJOR(__entry->dev), MINOR(__entry->dev),
+		  __entry->pos, __entry->length, __entry->error)
+);
+
+#define DEFINE_NTFS_MFT_IO_EVENT(name) \
+DEFINE_EVENT(ntfs_mft_io_class, name, \
+	TP_PROTO(struct ntfs_volume *vol, loff_t pos, size_t length, int error), \
+	TP_ARGS(vol, pos, length, error))
+
+DEFINE_NTFS_MFT_IO_EVENT(ntfs_mft_write_end_io);
+
+DEFINE_NTFS_WRITEPAGES_EVENT(ntfs_mft_writepages_enter);
+DEFINE_NTFS_WRITEPAGES_EVENT(ntfs_mft_writepages_exit);
+
 #endif /* _NTFS_TRACE_H */
 
 #undef TRACE_INCLUDE_PATH

