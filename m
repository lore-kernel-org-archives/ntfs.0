Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796783838;
	b=MkX+dDhujD55VnkmDmmPSzO8DuWU6d97oBqyQ+QLLghBioIG5MqWGv6yYFUdwYqHBkcM
	 ZLq95Oj1vlNQE7jTWUwQZITBdMo6jUzREXEtd5umU5leJGYRHvCk9TL27XKWGeqr2cBPg
	 x6cRqdIBxLdXKMwqHAZagOlgGocbux4uuo5NCxgMxxdofn+Q8Z9SLoyI4tmGVKTF2PphI
	 6DeuKZ7Z/mX9fOsgMgqjv87hR9aOCz3VNVzwjf7IUSj/IREjFdfUgRstRRBaEfd3/836R
	 YEF6gTIjyKrEXHUuuGsw8Ij7QOTTmz5TTtmrTBTp3cZrErBX73JYypaj/tR4iBjXBwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796783838;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=EzuO/X0bJbalJYSBac6T7/GZY7dqddSHVQYhE4ZdElE=;
	b=xrPBdXdI+BLWl3YdgmQ59cOlZakYkK/KClalO1TDKV3A8ExAqw7DgBwFBIq3F1boRR1V
	 hpPTZxvukUVHIArnaOWVuncmo/WfrGi+82bApFbsHVMKb5wmS1ICm1cZgmD7eNjP5S4KF
	 vbhxCU6O8g/F2l95Gnm2BfZRkhhVmODlAj0DjzfPOMhUOtbAy1aUjARXRaitBOLcq0BXA
	 3jtFxp83CiYJAnk9kMEIdKEVvhHmjdjVC2wMNJCj47jFSEEG7pEH6Wt1dV0CbbFuJauIz
	 vMD/4S4ZXlhAl4rPKT1rPvacv0GALdF3N9+QLY9E7wNyikXzcKZd1qx/pPI1E5+hJtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=USfat1QY;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FCCC606A31D
	for <ntfs@lists.linux.dev>; Wed,  9 Dec 2026 02:37:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FCCC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=USfat1QY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Ez
	uO/X0bJbalJYSBac6T7/GZY7dqddSHVQYhE4ZdElE=; b=USfat1QYCcDqi/2dZn
	COKtnfrvouR2Mv7sZDgU3THO0sUSXR5ePdHjiiY5xSHXc8JxY+s0KmhLCoALQVqO
	VJp1O0zL1ObtokDONlPsTHiH2qYPQSxrHVTz5rov2JQ2Q6nyldW6nForyVKv3nlL
	0Q0rUhCTQweX1JXJByz9rcJoY=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wAnn6KdvhhrmRl8NA--.65484S7;
	Wed, 09 Dec 2026 10:36:29 +0800 (CST)
From: Dandan Wu <dand_wu@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin12138@163.com
Cc: ntfs@lists.linux.dev,
	Dandan Wu <wudandan@kylinos.cn>,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v2 05/16] ntfs: trace MFT record allocation and I/O
Date: Wed,  9 Dec 2026 10:35:59 +0800
Message-Id: <20261209023610.1469006-6-dand_wu@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261209023610.1469006-1-dand_wu@163.com>
References: <20261209023610.1469006-1-dand_wu@163.com>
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
X-CM-TRANSID:_____wAnn6KdvhhrmRl8NA--.65484S7
X-Coremail-Antispam: 1Uf129KBjvJXoW3Zw1fGF17JFyftFW7ZF45GFg_yoWDtw1Up3
	ZxXr93G3ykJr42yws3Kw4Yya4ava4xCrWUKryxWa4fAws7tw1UKr47tF4v9F9Yyr9Ykwn3
	JF1q9FW5ua4UXw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UiL0OUUUUU=
X-CM-SenderInfo: xgdqvslzx6il2tof0z/xtbC6g67U2sYvq55lQAA3D

From: Dandan Wu <wudandan@kylinos.cn>

Trace MFT mapping misses, record allocation, freeing and writes. Identify
records by device and MFT number so extent inodes can be traced too.
The I/O completion event records the containing folio range and error.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Dandan Wu <wudandan@kylinos.cn>
---
 fs/ntfs/mft.c        |  59 ++++++++++++-----
 fs/ntfs/ntfs_trace.h | 147 +++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 191 insertions(+), 15 deletions(-)

diff --git a/fs/ntfs/mft.c b/fs/ntfs/mft.c
index 34fccfaa11c5..160103302a50 100644
--- a/fs/ntfs/mft.c
+++ b/fs/ntfs/mft.c
@@ -19,6 +19,7 @@
 #include "lcnalloc.h"
 #include "mft.h"
 #include "ntfs.h"
+#include "ntfs_trace.h"
 
 /*
  * ntfs_mft_record_check - Check the consistency of an MFT record
@@ -212,6 +213,7 @@ struct mft_record *map_mft_record(struct ntfs_inode *ni)
 		return (struct mft_record *)ni->mrec;
 
 	m = map_mft_record_folio(ni);
+	trace_ntfs_mft_map(ni, m);
 	if (!IS_ERR(m))
 		return m;
 
@@ -474,6 +476,7 @@ static void ntfs_mft_end_io(struct bio *bio)
 		err = blk_status_to_errno(bio->bi_status);
 	else
 		err = ctx->error;
+	trace_ntfs_mft_write_end_io(ctx->vol, folio, err);
 	if (err) {
 		mapping_set_error(ctx->mapping, err);
 		NVolSetErrors(ctx->vol);
@@ -692,6 +695,7 @@ int write_mft_record_nolock(struct ntfs_inode *ni, struct mft_record *m, int syn
 	u8 *kaddr;
 	struct mft_record *fixup_m;
 
+	trace_ntfs_mft_write_enter(ni, sync);
 	ntfs_debug("Entering for inode 0x%llx.", ni->mft_no);
 
 	WARN_ON(NInoAttr(ni));
@@ -784,10 +788,12 @@ int write_mft_record_nolock(struct ntfs_inode *ni, struct mft_record *m, int syn
 		ntfs_error(vol->sb,
 			"I/O error while writing mft record 0x%llx!  Marking base inode as bad.  You should unmount the volume and run chkdsk.",
 			ni->mft_no);
+		trace_ntfs_mft_write_exit(ni, err);
 		return err;
 	}
 done:
 	ntfs_debug("Done.");
+	trace_ntfs_mft_write_exit(ni, 0);
 	return 0;
 put_bios_out:
 	if (child)
@@ -810,6 +816,7 @@ int write_mft_record_nolock(struct ntfs_inode *ni, struct mft_record *m, int syn
 			err = 0;
 	} else
 		NVolSetErrors(vol);
+	trace_ntfs_mft_write_exit(ni, err);
 	return err;
 }
 
@@ -2356,20 +2363,29 @@ int ntfs_mft_record_alloc(struct ntfs_volume *vol, const int mode,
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
@@ -2434,7 +2450,8 @@ int ntfs_mft_record_alloc(struct ntfs_volume *vol, const int mode,
 			mutex_unlock(&mft_ni->mrec_lock);
 		}
 		memalloc_nofs_restore(memalloc_flags);
-		return bit;
+		err = bit;
+		goto trace_out;
 	}
 
 	if (base_ni && base_ni->mft_no == FILE_MFT) {
@@ -2457,7 +2474,8 @@ int ntfs_mft_record_alloc(struct ntfs_volume *vol, const int mode,
 			goto have_alloc_rec;
 		}
 		memalloc_nofs_restore(memalloc_flags);
-		return bit;
+		err = bit;
+		goto trace_out;
 	}
 
 	/*
@@ -2899,6 +2917,7 @@ int ntfs_mft_record_alloc(struct ntfs_volume *vol, const int mode,
 		*ni_mrec = (*ni)->mrec;
 	if (!forced_reserved_record)
 		ntfs_dec_free_mft_records(vol, 1);
+	trace_ntfs_mft_alloc_exit(vol, bit, 0);
 	return 0;
 undo_data_init:
 	write_lock_irqsave(&mft_ni->size_lock, flags);
@@ -2923,7 +2942,7 @@ int ntfs_mft_record_alloc(struct ntfs_volume *vol, const int mode,
 	if (!base_ni || base_ni->mft_no != FILE_MFT)
 		mutex_unlock(&mft_ni->mrec_lock);
 	memalloc_nofs_restore(memalloc_flags);
-	return err;
+	goto trace_out;
 max_err_out:
 	ntfs_warning(vol->sb,
 		"Cannot allocate mft record because the maximum number of inodes (2^32) has already been reached.");
@@ -2932,7 +2951,10 @@ int ntfs_mft_record_alloc(struct ntfs_volume *vol, const int mode,
 		mutex_unlock(&mft_ni->mrec_lock);
 	}
 	memalloc_nofs_restore(memalloc_flags);
-	return -ENOSPC;
+	err = -ENOSPC;
+trace_out:
+	trace_ntfs_mft_alloc_exit(vol, -1, err);
+	return err;
 }
 
 /*
@@ -2961,14 +2983,17 @@ int ntfs_mft_record_free(struct ntfs_volume *vol, struct ntfs_inode *ni)
 	if (!vol || !ni)
 		return -EINVAL;
 
+	/* Cache the mft reference for later. */
+	mft_no = ni->mft_no;
+	trace_ntfs_mft_free_enter(vol, mft_no);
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
@@ -3001,6 +3026,7 @@ int ntfs_mft_record_free(struct ntfs_volume *vol, struct ntfs_inode *ni)
 	up_read(&NTFS_I(vol->mft_ino)->runlist.lock);
 	if (err) {
 		unmap_mft_record(ni);
+		trace_ntfs_mft_free_exit(vol, mft_no, err);
 		return err;
 	}
 
@@ -3016,6 +3042,7 @@ int ntfs_mft_record_free(struct ntfs_volume *vol, struct ntfs_inode *ni)
 
 	if (keep_reserved) {
 		unmap_mft_record(ni);
+		trace_ntfs_mft_free_exit(vol, mft_no, 0);
 		return 0;
 	}
 
@@ -3036,6 +3063,7 @@ int ntfs_mft_record_free(struct ntfs_volume *vol, struct ntfs_inode *ni)
 	if (err)
 		goto bitmap_rollback;
 	unmap_mft_record(ni);
+	trace_ntfs_mft_free_exit(vol, mft_no, 0);
 	return 0;
 
 	/* Rollback what we did... */
@@ -3057,6 +3085,7 @@ int ntfs_mft_record_free(struct ntfs_volume *vol, struct ntfs_inode *ni)
 	NInoSetDirty(ni);
 	write_mft_record(ni, ni_mrec, 0);
 	unmap_mft_record(ni);
+	trace_ntfs_mft_free_exit(vol, mft_no, err);
 	return err;
 }
 
diff --git a/fs/ntfs/ntfs_trace.h b/fs/ntfs/ntfs_trace.h
index a6470aa53d10..3a6ad718047f 100644
--- a/fs/ntfs/ntfs_trace.h
+++ b/fs/ntfs/ntfs_trace.h
@@ -428,6 +428,153 @@ TRACE_EVENT(ntfs_write_inode_enter,
 		  __entry->sync)
 );
 
+TRACE_EVENT(ntfs_mft_map,
+	TP_PROTO(struct ntfs_inode *ni, const struct mft_record *mrec),
+	TP_ARGS(ni, mrec),
+	TP_STRUCT__entry(
+		__field(u64, mft_no)
+		__field(dev_t, dev)
+		__field(int, error)
+	),
+	TP_fast_assign(
+		__entry->dev = ni->vol->sb->s_dev;
+		__entry->mft_no = ni->mft_no;
+		__entry->error = PTR_ERR_OR_ZERO(mrec);
+	),
+	TP_printk("dev %d:%d mft_no 0x%llx error %d",
+		  MAJOR(__entry->dev), MINOR(__entry->dev),
+		  __entry->mft_no, __entry->error)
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
+TRACE_EVENT(ntfs_mft_free_exit,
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
+TRACE_EVENT(ntfs_mft_alloc_exit,
+	TP_PROTO(struct ntfs_volume *vol, s64 mft_no, int error),
+	TP_ARGS(vol, mft_no, error),
+	TP_STRUCT__entry(
+		__field(s64, mft_no)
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
+		 __entry->mft_no, __entry->error)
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
+TRACE_EVENT(ntfs_mft_write_exit,
+	TP_PROTO(struct ntfs_inode *ni, int error),
+	TP_ARGS(ni, error),
+	TP_STRUCT__entry(
+		__field(u64, mft_no)
+		__field(dev_t, dev)
+		__field(int, error)
+	),
+	TP_fast_assign(
+		__entry->dev = ni->vol->sb->s_dev;
+		__entry->mft_no = ni->mft_no;
+		__entry->error = error;
+	),
+	TP_printk("dev %d:%d mft_no 0x%llx error %d",
+		  MAJOR(__entry->dev), MINOR(__entry->dev),
+		  __entry->mft_no, __entry->error)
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

