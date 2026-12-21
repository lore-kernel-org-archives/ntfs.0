Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797846760;
	b=bxYQxppAnCLo6GlrsGUS6+PUUe0QWLIxw6TuPgN2Zvm54F04oiFrliIdELEzkKKU3jb/
	 yBzkCJI16W6fvrXcBRiCDa3jz6AWcmu6f2N3x5AhDHoKhtC7tIo/4+lPEA5mMUNYlPI9s
	 uKYP7vNWij8WyxrxE/g0Q03PfZxTAG3JqsTIJJIPfwtEpUjlr6buHMRhFPNNKWKFedPMr
	 iuI7upk883Ly2qtAxmWhFnQAATclQGm4kJQADmNTnbJB6Wnq5y2dGn4r9b/U7h0RolGBA
	 btjJKT6Xnq2sAs9wY19ikcWPOoTEU1AQz3AoXm85qi1rk85p96w8OuYqQKMjNzxQ9ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797846760;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=P+X7ZdahVf0pQg8wPKS1doLFg0tK8SkyKkjp1kYkZ0I=;
	b=cQ4oGRcobh6WvqU77dDTPkp5i30rqPFw9f8lr0/fHNOjrBkNNK6j6aY+iA/8Y2E3ceIB
	 YG36B/1bQ0q/oUPB2mlit3QKyEZUhLE+lTKdO4y7OaXyoFDSmD9dqvu9EpMj/L9XkrHiv
	 5L678ULc+MuTpcZS8u1XGxdqjaPrngp7p3sxj9g2TYlsx2Nq5PX/rlLYM3vGB0iur7Axt
	 vHMaESbn44/gkuSV9ZCz8vGylfStP3frOfcRfICj+uM9jDB0V/3UFESF4It8Ni5jatIED
	 VW5WyP4aksAcwp3thnDyrNh8GVm+QLayOByNcZzBTRZdxV8+vqtiaT/NPZlpWfNjRTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Fl+fUZLr;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAE55606A332
	for <ntfs@lists.linux.dev>; Mon, 21 Dec 2026 09:52:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAE55606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Fl+fUZLr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=P+
	X7ZdahVf0pQg8wPKS1doLFg0tK8SkyKkjp1kYkZ0I=; b=Fl+fUZLrMISTsDzOvX
	BIt+QXkcZfqBLvJYU1tBmM5iE3EKUI+7nXLb7GSetoKL0Ga1S4bd2v89PlJmPLwj
	ILrnjryRfYGyQCYqlZBsXzS7olZl2/fM3nxJJPuEa2B8k0IfZtemNQ1NNOEMehdZ
	7Eluz/Oljn6qAHBWLC6b/XwzY=
Received: from localhost.localdomain (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgDXmgrO9ihrF4NPMQ--.53469S4;
	Mon, 21 Dec 2026 17:52:17 +0800 (CST)
From: Dandan Wu <dand_wu@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin12138@163.com
Cc: ntfs@lists.linux.dev,
	dand_wu@163.com,
	Dandan Wu <wudandan@kylinos.cn>,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v4 02/16] ntfs: trace cluster allocation and freeing
Date: Mon, 21 Dec 2026 17:51:53 +0800
Message-Id: <20261221095207.2997647-3-dand_wu@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261221095207.2997647-1-dand_wu@163.com>
References: <20261221095207.2997647-1-dand_wu@163.com>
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
X-CM-TRANSID:PSgvCgDXmgrO9ihrF4NPMQ--.53469S4
X-Coremail-Antispam: 1Uf129KBjvAXoW3tw15ZF1rKrWxCrW7Jw4xWFg_yoW8Jr4rWo
	Zrtas0vr4vgr1jyrWvkwn5W34kZFZ3Krs7Jws8ArZ8u3Wq9ayjyw48tw1UXayaga1rKa1q
	g347tanxJFZxJFy5n29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
	AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvj4RLtx6DUUUU
X-CM-SenderInfo: xgdqvslzx6il2tof0z/xtbC6RHWbmso9tHMwgAA3q

From: Dandan Wu <wudandan@kylinos.cn>

Trace cluster allocation and freeing, including rollback, with requested
counts and results. Initialize the run count and clear the runlist pointer
after rollback so the exit event receives defined arguments. Read runlist
contents only on success. Mark rollback exits so restored clusters are
not mistaken for newly freed space.

Co-developed-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Dandan Wu <wudandan@kylinos.cn>
---
 fs/ntfs/lcnalloc.c   |  42 +++++++++----
 fs/ntfs/ntfs_trace.h | 138 +++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 168 insertions(+), 12 deletions(-)

diff --git a/fs/ntfs/lcnalloc.c b/fs/ntfs/lcnalloc.c
index 7e00016f42ad..659b37f4a38e 100644
--- a/fs/ntfs/lcnalloc.c
+++ b/fs/ntfs/lcnalloc.c
@@ -15,12 +15,13 @@
 
 #include <linux/blkdev.h>
 
 #include "lcnalloc.h"
 #include "bitmap.h"
 #include "ntfs.h"
+#include "ntfs_trace.h"
 
 /*
  * ntfs_cluster_free_from_rl_nolock - free clusters from runlist
  * @vol:	mounted ntfs volume on which to free the clusters
  * @rl:		runlist describing the clusters to free
  *
@@ -50,12 +51,13 @@ int ntfs_cluster_free_from_rl_nolock(struct ntfs_volume *vol,
 	for (; rl->length; rl++) {
 		int err;
 
 		if (rl->lcn < 0)
 			continue;
 		err = ntfs_bitmap_clear_run(lcnbmp_vi, rl->lcn, rl->length);
+		trace_ntfs_cluster_free_run(vol, rl, err);
 		if (likely(!err))
 			nr_freed += rl->length;
 		else if (!ret || ret == -ENOMEM)
 			ret = err;
 	}
 	ntfs_inc_free_clusters(vol, nr_freed);
@@ -193,30 +195,36 @@ struct runlist_element *ntfs_cluster_alloc(struct ntfs_volume *vol, const s64 st
 	loff_t i_size;
 	struct inode *lcnbmp_vi;
 	struct runlist_element *rl = NULL;
 	struct address_space *mapping;
 	struct folio *folio = NULL;
 	u8 *buf = NULL, *byte;
-	int err = 0, rlpos, rlsize, buf_size, pg_off;
+	int err = 0, rlpos = 0, rlsize, buf_size, pg_off;
 	u8 pass, done_zones, search_zone, need_writeback = 0, bit;
 	unsigned int memalloc_flags;
 	u8 has_guess, used_zone_pos;
 	pgoff_t index;
 
+	trace_ntfs_cluster_alloc_enter(vol, start_vcn, count, start_lcn, zone,
+				 is_extension, is_contig, is_dealloc);
 	ntfs_debug("Entering for start_vcn 0x%llx, count 0x%llx, start_lcn 0x%llx, zone %s_ZONE.",
 			start_vcn, count, start_lcn,
 			zone == MFT_ZONE ? "MFT" : "DATA");
 
 	lcnbmp_vi = vol->lcnbmp_ino;
 	if (start_vcn < 0 || start_lcn < LCN_HOLE ||
-	    zone < FIRST_ZONE || zone > LAST_ZONE)
-		return ERR_PTR(-EINVAL);
+	    zone < FIRST_ZONE || zone > LAST_ZONE) {
+		err = -EINVAL;
+		goto out_trace;
+	}
 
 	/* Return NULL if @count is zero. */
-	if (count < 0 || !count)
-		return ERR_PTR(-EINVAL);
+	if (count < 0 || !count) {
+		err = -EINVAL;
+		goto out_trace;
+	}
 
 	memalloc_flags = memalloc_nofs_save();
 
 	if (!NVolFreeClusterKnown(vol))
 		wait_event(vol->free_waitq, NVolFreeClusterKnown(vol));
 	free_clusters = atomic64_read(&vol->free_clusters);
@@ -293,13 +301,13 @@ struct runlist_element *ntfs_cluster_alloc(struct ntfs_volume *vol, const s64 st
 	 * bmp_initial_pos to determine whether or not to do a zone switch.
 	 */
 	bmp_pos = bmp_initial_pos = zone_start;
 
 	/* Loop until all clusters are allocated, i.e. clusters == 0. */
 	clusters = count;
-	rlpos = rlsize = 0;
+	rlsize = 0;
 	mapping = lcnbmp_vi->i_mapping;
 	/*
 	 * lcn_empty_bits_per_page is sized from nr_clusters, but $Bitmap can
 	 * cover more clusters than that; bound the scan by the array.
 	 */
 	i_size = min_t(s64, i_size_read(lcnbmp_vi),
@@ -793,21 +801,24 @@ switch_to_data1_zone:		search_zone = 2;
 				"Failed to rollback (error %i). Leaving inconsistent metadata! Unmount and run chkdsk.",
 				err2);
 			NVolSetErrors(vol);
 		}
 		/* Free the runlist. */
 		kvfree(rl);
+		rl = NULL;
 	} else if (err == -ENOSPC)
 		ntfs_debug("No space left at all, err = -ENOSPC, first free lcn = 0x%llx.",
 				vol->data1_zone_pos);
 	atomic64_set(&vol->dirty_clusters, 0);
 
 out_restore:
 	up_write(&vol->lcnbmp_lock);
 	memalloc_nofs_restore(memalloc_flags);
 
+out_trace:
+	trace_ntfs_cluster_alloc_exit(vol, rl, rlpos, err);
 	return err < 0 ? ERR_PTR(err) : rl;
 }
 
 /*
  * __ntfs_cluster_free - free clusters on an ntfs volume
  * @ni:		ntfs inode whose runlist describes the clusters to free
@@ -875,19 +886,22 @@ s64 __ntfs_cluster_free(struct ntfs_inode *ni, const s64 start_vcn, s64 count,
 	struct ntfs_volume *vol;
 	struct inode *lcnbmp_vi;
 	struct runlist_element *rl;
 	int err;
 	unsigned int memalloc_flags;
 
+	trace_ntfs_cluster_free_enter(ni, start_vcn, count, is_rollback);
 	ntfs_debug("Entering for i_ino 0x%llx, start_vcn 0x%llx, count 0x%llx.%s",
 			ni->mft_no, start_vcn, count,
 			is_rollback ? " (rollback)" : "");
 	vol = ni->vol;
 	lcnbmp_vi = vol->lcnbmp_ino;
-	if (start_vcn < 0 || count < -1)
-		return -EINVAL;
+	if (start_vcn < 0 || count < -1) {
+		err = -EINVAL;
+		goto out_error;
+	}
 
 	if (!NVolFreeClusterKnown(vol))
 		wait_event(vol->free_waitq, NVolFreeClusterKnown(vol));
 
 	/*
 	 * Lock the lcn bitmap for writing but only if not rolling back.  We
@@ -908,13 +922,13 @@ s64 __ntfs_cluster_free(struct ntfs_inode *ni, const s64 start_vcn, s64 count,
 		err = PTR_ERR(rl);
 		if (err == -ENOENT) {
 			if (likely(!is_rollback)) {
 				up_write(&vol->lcnbmp_lock);
 				memalloc_nofs_restore(memalloc_flags);
 			}
-			return 0;
+			goto out_success;
 		}
 
 		if (!is_rollback)
 			ntfs_error(vol->sb,
 				"Failed to find first runlist element (error %d), aborting.",
 				err);
@@ -1017,13 +1031,13 @@ s64 __ntfs_cluster_free(struct ntfs_inode *ni, const s64 start_vcn, s64 count,
 	if (NVolDiscard(vol) && !is_rollback) {
 		s64 total_discarded = 0, rl_off;
 		u32 gran = bdev_discard_granularity(vol->sb->s_bdev);
 
 		rl = ntfs_attr_find_vcn_nolock(ni, start_vcn, ctx);
 		if (IS_ERR(rl))
-			return real_freed;
+			goto out_success;
 		rl_off = start_vcn - rl->vcn;
 		while (rl->length && total_discarded < total_freed) {
 			s64 to_discard = rl->length - rl_off;
 
 			if (to_discard + total_discarded > total_freed)
 				to_discard = total_freed - total_discarded;
@@ -1050,21 +1064,23 @@ s64 __ntfs_cluster_free(struct ntfs_inode *ni, const s64 start_vcn, s64 count,
 			rl_off = 0;
 		}
 	}
 
 	/* We are done.  Return the number of actually freed clusters. */
 	ntfs_debug("Done.");
+out_success:
+	trace_ntfs_cluster_free_exit(ni, real_freed, is_rollback);
 	return real_freed;
 err_out:
 	if (is_rollback)
-		return err;
+		goto out_error;
 	/* If no real clusters were freed, no need to rollback. */
 	if (!real_freed) {
 		up_write(&vol->lcnbmp_lock);
 		memalloc_nofs_restore(memalloc_flags);
-		return err;
+		goto out_error;
 	}
 	/*
 	 * Attempt to rollback and if that succeeds just return the error code.
 	 * If rollback fails, set the volume errors flag, emit an error
 	 * message, and return the error code.
 	 */
@@ -1077,8 +1093,10 @@ s64 __ntfs_cluster_free(struct ntfs_inode *ni, const s64 start_vcn, s64 count,
 	} else {
 		ntfs_dec_free_clusters(vol, delta);
 	}
 	up_write(&vol->lcnbmp_lock);
 	memalloc_nofs_restore(memalloc_flags);
 	ntfs_error(vol->sb, "Aborting (error %i).", err);
+out_error:
+	trace_ntfs_cluster_free_exit(ni, err, is_rollback);
 	return err;
 }
diff --git a/fs/ntfs/ntfs_trace.h b/fs/ntfs/ntfs_trace.h
index 85a08bfe2cf3..c4eedadc12e8 100644
--- a/fs/ntfs/ntfs_trace.h
+++ b/fs/ntfs/ntfs_trace.h
@@ -81,12 +81,150 @@ DECLARE_EVENT_CLASS(ntfs_inode_error_class,
 
 DEFINE_EVENT(ntfs_inode_error_class, ntfs_file_fsync_exit,
 	TP_PROTO(struct ntfs_inode *ni, int error),
 	TP_ARGS(ni, error)
 );
 
+TRACE_EVENT(ntfs_cluster_alloc_enter,
+	TP_PROTO(struct ntfs_volume *vol, s64 vcn, s64 count, s64 lcn,
+		 int zone, bool extension, bool contig, bool dealloc),
+	TP_ARGS(vol, vcn, count, lcn, zone, extension, contig, dealloc),
+	TP_STRUCT__entry(
+		__field(s64, vcn)
+		__field(s64, count)
+		__field(s64, lcn)
+		__field(dev_t, dev)
+		__field(int, zone)
+		__field(bool, extension)
+		__field(bool, contig)
+		__field(bool, dealloc)
+	),
+	TP_fast_assign(
+		__entry->dev = vol->sb->s_dev;
+		__entry->vcn = vcn;
+		__entry->count = count;
+		__entry->lcn = lcn;
+		__entry->zone = zone;
+		__entry->extension = extension;
+		__entry->contig = contig;
+		__entry->dealloc = dealloc;
+	),
+	TP_printk("dev %d:%d vcn %lld count %lld lcn %lld zone %d extension %d contig %d dealloc %d",
+		  MAJOR(__entry->dev), MINOR(__entry->dev), __entry->vcn,
+		  __entry->count, __entry->lcn, __entry->zone,
+		  __entry->extension, __entry->contig, __entry->dealloc)
+);
+
+TRACE_EVENT(ntfs_cluster_alloc_exit,
+	TP_PROTO(struct ntfs_volume *vol, const struct runlist_element *rl,
+		 int nr_runs, int error),
+	TP_ARGS(vol, rl, nr_runs, error),
+	TP_STRUCT__entry(
+		__field(s64, allocated)
+		__field(s64, first_lcn)
+		__field(dev_t, dev)
+		__field(int, nr_runs)
+		__field(int, error)
+	),
+	TP_fast_assign(
+		__entry->dev = vol->sb->s_dev;
+		__entry->allocated = error ? 0 : rl[nr_runs].vcn - rl[0].vcn;
+		__entry->first_lcn = error ? LCN_HOLE : rl[0].lcn;
+		__entry->nr_runs = error ? 0 : nr_runs;
+		__entry->error = error;
+	),
+	TP_printk("dev %d:%d allocated %lld first_lcn %lld nr_runs %d error %d",
+		  MAJOR(__entry->dev), MINOR(__entry->dev), __entry->allocated, __entry->first_lcn,
+		  __entry->nr_runs, __entry->error)
+);
+
+TRACE_EVENT(ntfs_cluster_free_enter,
+	TP_PROTO(struct ntfs_inode *ni, s64 vcn, s64 count, bool rollback),
+	TP_ARGS(ni, vcn, count, rollback),
+	TP_STRUCT__entry(
+		__field(u64, ino)
+		__field(s64, vcn)
+		__field(s64, count)
+		__field(dev_t, dev)
+		__field(u32, attr_type)
+		__dynamic_array(u8, name, ni->name_len * sizeof(__le16))
+		__field(bool, rollback)
+	),
+	TP_fast_assign(
+		__entry->dev = ni->vol->sb->s_dev;
+		__entry->ino = ni->mft_no;
+		__entry->attr_type = le32_to_cpu(ni->type);
+		if (ni->name_len)
+			memcpy(__get_dynamic_array(name), ni->name,
+			       ni->name_len * sizeof(__le16));
+		__entry->vcn = vcn;
+		__entry->count = count;
+		__entry->rollback = rollback;
+	),
+	TP_printk("dev %d:%d ino 0x%llx attr_type 0x%x name %s vcn %lld count %lld rollback %d",
+		  MAJOR(__entry->dev), MINOR(__entry->dev), __entry->ino,
+		  __entry->attr_type,
+		  __print_hex_str(__get_dynamic_array(name),
+				  __get_dynamic_array_len(name)),
+		  __entry->vcn, __entry->count, __entry->rollback)
+);
+
+TRACE_EVENT(ntfs_cluster_free_exit,
+	TP_PROTO(struct ntfs_inode *ni, s64 ret, bool rollback),
+	TP_ARGS(ni, ret, rollback),
+	TP_STRUCT__entry(
+		__field(u64, ino)
+		__field(s64, freed)
+		__field(dev_t, dev)
+		__field(u32, attr_type)
+		__dynamic_array(u8, name, ni->name_len * sizeof(__le16))
+		__field(int, error)
+		__field(bool, rollback)
+	),
+	TP_fast_assign(
+		__entry->dev = ni->vol->sb->s_dev;
+		__entry->ino = ni->mft_no;
+		__entry->attr_type = le32_to_cpu(ni->type);
+		if (ni->name_len)
+			memcpy(__get_dynamic_array(name), ni->name,
+			       ni->name_len * sizeof(__le16));
+		__entry->freed = ret < 0 ? 0 : ret;
+		__entry->error = ret < 0 ? ret : 0;
+		__entry->rollback = rollback;
+	),
+	TP_printk("dev %d:%d ino 0x%llx attr_type 0x%x name %s freed %lld error %d rollback %d",
+		  MAJOR(__entry->dev), MINOR(__entry->dev), __entry->ino,
+		  __entry->attr_type,
+		  __print_hex_str(__get_dynamic_array(name),
+				  __get_dynamic_array_len(name)), __entry->freed,
+		  __entry->error, __entry->rollback)
+);
+
+TRACE_EVENT(ntfs_cluster_free_run,
+	TP_PROTO(struct ntfs_volume *vol, const struct runlist_element *rl,
+		 int error),
+	TP_ARGS(vol, rl, error),
+	TP_STRUCT__entry(
+		__field(s64, vcn)
+		__field(s64, lcn)
+		__field(s64, length)
+		__field(dev_t, dev)
+		__field(int, error)
+	),
+	TP_fast_assign(
+		__entry->dev = vol->sb->s_dev;
+		__entry->vcn = rl->vcn;
+		__entry->lcn = rl->lcn;
+		__entry->length = rl->length;
+		__entry->error = error;
+	),
+	TP_printk("dev %d:%d vcn %lld lcn %lld length %lld error %d",
+		  MAJOR(__entry->dev), MINOR(__entry->dev), __entry->vcn,
+		  __entry->lcn, __entry->length, __entry->error)
+);
+
 #endif /* _NTFS_TRACE_H */
 
 #undef TRACE_INCLUDE_PATH
 #define TRACE_INCLUDE_PATH .
 #undef TRACE_INCLUDE_FILE
 #define TRACE_INCLUDE_FILE ntfs_trace

