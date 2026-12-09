Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796783795;
	b=PZ/8ZJrvIkwNodE5hSuDOMkrIBYv8U5MLvbxJlH0luiuoAN+7kNyFE8uCEn+AEAD51Sw
	 8c7RVGR3dM1PX2ddDXDtvZD60PZ5hYCcMKh0oT5RPGETRrJaBbeutNsMTi7XtvpZzU9k7
	 m8QQHANt7K62SpLP2ReAhx8DNSyFZJCit7Q+n7KA2UJtlWkVn6Ta6sCuMY0HniCMkpSZy
	 UDytHvNrkluDlQV15gFVrHoYhho745V+ZPIjKpRVoAgbuEHrG0PycZdze3UHC7qM8U0Bn
	 LqIW9XxW+fXjD+Gxs1HJgZxmRib4ogm9nxDlzME73uvyvuQSG8DNdVjPPkJ5FWrGxVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796783795;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=GMAy2ojcjbzLTUQEt9BhIA2u/nnrrjA85RIYi1Nrbkg=;
	b=wKyDX2vYBk64EeebANPadXL+FYWPge0YRwgW02/I+EI+ax1u5zRYGUWjp0h7y2xYqg1Y
	 iG/3/NeRGwcru3CPmq+IjbP0Hd5QHbpA/Up9mESBNDpjtwtGR/QuEBsddW0m4yfv0tI2i
	 PHLHIpvcvb2K+ctyv57cucJJrL7yTeSkI2psulbbvwW60/3KDgcSnoj2chBQbb4VWbdWB
	 EyYcpoaJV+s92ODMHoR5lECKQG6b8Dy412g8m5f8lX1CNwTHftw9Lai1lxda/Ip7mXHV0
	 YpL6SiwVFtK2Wy0c7Ek8YowlLlUON5qz2Ni8hgx2BPxsXZsH/yKYr7uMh6GGDwSqsFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="QINv/j1T";
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69041606A31D
	for <ntfs@lists.linux.dev>; Wed,  9 Dec 2026 02:36:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69041606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=QINv/j1T
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=GM
	Ay2ojcjbzLTUQEt9BhIA2u/nnrrjA85RIYi1Nrbkg=; b=QINv/j1TbEdWJHVaor
	oUwLURFYZ3hxHeBq2ujoK8Z9QAqOzA8UHWl/rMjpsMcVk/99It7n4BdMo7pl2dFv
	vSjuJNhSuv/pNjSPtqEkiuJMu/21XE1iQ+H7gLLjoC3Jiti6F4naZByEzIFESnJm
	tknR9TvwH0zYoVQyKvFQn15/0=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wAnn6KdvhhrmRl8NA--.65484S4;
	Wed, 09 Dec 2026 10:36:23 +0800 (CST)
From: Dandan Wu <dand_wu@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin12138@163.com
Cc: ntfs@lists.linux.dev,
	Dandan Wu <wudandan@kylinos.cn>,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v2 02/16] ntfs: trace cluster allocation and freeing
Date: Wed,  9 Dec 2026 10:35:56 +0800
Message-Id: <20261209023610.1469006-3-dand_wu@163.com>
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
X-CM-TRANSID:_____wAnn6KdvhhrmRl8NA--.65484S4
X-Coremail-Antispam: 1Uf129KBjvJXoWxKw15Kw47Gr43Gr17KrW7Arb_yoWfur18p3
	WDZF93Gws5JrnrWws7t3yFkw43ua4kCa1UKr17W342yws2vrnrKrsrtr1jvr9YyrWvkwna
	qF4q9a4q93WUZ37anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jgdbbUUUUU=
X-CM-SenderInfo: xgdqvslzx6il2tof0z/xtbC6Qi6UmsYvqh-8AAA3j

From: Dandan Wu <wudandan@kylinos.cn>

Trace cluster allocation and freeing, including rollback, with requested
counts and results. Read allocation outputs only on success, since error
paths may leave the run count uninitialized or the runlist freed.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Dandan Wu <wudandan@kylinos.cn>
---
 fs/ntfs/lcnalloc.c   |  37 ++++++++----
 fs/ntfs/ntfs_trace.h | 140 +++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 167 insertions(+), 10 deletions(-)

diff --git a/fs/ntfs/lcnalloc.c b/fs/ntfs/lcnalloc.c
index 7e00016f42ad..a23382aeb603 100644
--- a/fs/ntfs/lcnalloc.c
+++ b/fs/ntfs/lcnalloc.c
@@ -18,6 +18,7 @@
 #include "lcnalloc.h"
 #include "bitmap.h"
 #include "ntfs.h"
+#include "ntfs_trace.h"
 
 /*
  * ntfs_cluster_free_from_rl_nolock - free clusters from runlist
@@ -53,6 +54,7 @@ int ntfs_cluster_free_from_rl_nolock(struct ntfs_volume *vol,
 		if (rl->lcn < 0)
 			continue;
 		err = ntfs_bitmap_clear_run(lcnbmp_vi, rl->lcn, rl->length);
+		trace_ntfs_cluster_free_run(vol, rl, err);
 		if (likely(!err))
 			nr_freed += rl->length;
 		else if (!ret || ret == -ENOMEM)
@@ -202,18 +204,24 @@ struct runlist_element *ntfs_cluster_alloc(struct ntfs_volume *vol, const s64 st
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
 
@@ -805,6 +813,8 @@ switch_to_data1_zone:		search_zone = 2;
 	up_write(&vol->lcnbmp_lock);
 	memalloc_nofs_restore(memalloc_flags);
 
+out_trace:
+	trace_ntfs_cluster_alloc_exit(vol, &rl, &rlpos, err);
 	return err < 0 ? ERR_PTR(err) : rl;
 }
 
@@ -878,13 +888,16 @@ s64 __ntfs_cluster_free(struct ntfs_inode *ni, const s64 start_vcn, s64 count,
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
@@ -911,7 +924,7 @@ s64 __ntfs_cluster_free(struct ntfs_inode *ni, const s64 start_vcn, s64 count,
 				up_write(&vol->lcnbmp_lock);
 				memalloc_nofs_restore(memalloc_flags);
 			}
-			return 0;
+			goto out_success;
 		}
 
 		if (!is_rollback)
@@ -1020,7 +1033,7 @@ s64 __ntfs_cluster_free(struct ntfs_inode *ni, const s64 start_vcn, s64 count,
 
 		rl = ntfs_attr_find_vcn_nolock(ni, start_vcn, ctx);
 		if (IS_ERR(rl))
-			return real_freed;
+			goto out_success;
 		rl_off = start_vcn - rl->vcn;
 		while (rl->length && total_discarded < total_freed) {
 			s64 to_discard = rl->length - rl_off;
@@ -1053,15 +1066,17 @@ s64 __ntfs_cluster_free(struct ntfs_inode *ni, const s64 start_vcn, s64 count,
 
 	/* We are done.  Return the number of actually freed clusters. */
 	ntfs_debug("Done.");
+out_success:
+	trace_ntfs_cluster_free_exit(ni, real_freed);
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
@@ -1080,5 +1095,7 @@ s64 __ntfs_cluster_free(struct ntfs_inode *ni, const s64 start_vcn, s64 count,
 	up_write(&vol->lcnbmp_lock);
 	memalloc_nofs_restore(memalloc_flags);
 	ntfs_error(vol->sb, "Aborting (error %i).", err);
+out_error:
+	trace_ntfs_cluster_free_exit(ni, err);
 	return err;
 }
diff --git a/fs/ntfs/ntfs_trace.h b/fs/ntfs/ntfs_trace.h
index b77d99f7a87a..1dce2c2c05e0 100644
--- a/fs/ntfs/ntfs_trace.h
+++ b/fs/ntfs/ntfs_trace.h
@@ -82,6 +82,146 @@ TRACE_EVENT(ntfs_file_fsync_exit,
 		  __entry->error)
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
+	TP_PROTO(struct ntfs_volume *vol, struct runlist_element *const *rlp,
+		 const int *nr_runs, int error),
+	TP_ARGS(vol, rlp, nr_runs, error),
+	TP_STRUCT__entry(
+		__field(s64, allocated)
+		__field(s64, first_lcn)
+		__field(dev_t, dev)
+		__field(int, nr_runs)
+		__field(int, error)
+	),
+	TP_fast_assign(
+		const struct runlist_element *rl = error ? NULL : *rlp;
+
+		__entry->dev = vol->sb->s_dev;
+		__entry->allocated = error ? 0 : rl[*nr_runs].vcn - rl[0].vcn;
+		__entry->first_lcn = error ? LCN_HOLE : rl[0].lcn;
+		__entry->nr_runs = error ? 0 : *nr_runs;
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
+DECLARE_EVENT_CLASS(ntfs_inode_result_class,
+	TP_PROTO(struct ntfs_inode *ni, s64 ret),
+	TP_ARGS(ni, ret),
+	TP_STRUCT__entry(
+		__field(u64, ino)
+		__field(s64, ret)
+		__field(dev_t, dev)
+		__field(u32, attr_type)
+		__dynamic_array(u8, name, ni->name_len * sizeof(__le16))
+	),
+	TP_fast_assign(
+		__entry->dev = ni->vol->sb->s_dev;
+		__entry->ino = ni->mft_no;
+		__entry->attr_type = le32_to_cpu(ni->type);
+		if (ni->name_len)
+			memcpy(__get_dynamic_array(name), ni->name,
+			       ni->name_len * sizeof(__le16));
+		__entry->ret = ret;
+	),
+	TP_printk("dev %d:%d ino 0x%llx attr_type 0x%x name %s ret %lld",
+		  MAJOR(__entry->dev), MINOR(__entry->dev), __entry->ino,
+		  __entry->attr_type,
+		  __print_hex_str(__get_dynamic_array(name),
+				  __get_dynamic_array_len(name)), __entry->ret)
+);
+
+DEFINE_EVENT(ntfs_inode_result_class, ntfs_cluster_free_exit,
+	TP_PROTO(struct ntfs_inode *ni, s64 ret),
+	TP_ARGS(ni, ret)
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

