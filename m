Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796113670;
	b=DY7XS48hNvJxHrnl6jgAKJP2zou0cKegfZDUV2AnzLpZgbEKuEgrkExRhXSIKBTmE1uY
	 5vrXYiMdzTQCPaCvphOB56mOB8536MeB7OPckLG5DyR5EJ1A6PMl80AsjUUd0PjFZFDI7
	 rHZXU96VWAIBofM2IS4Gc4Ikz8UedygCYf17dtnM7MyJGBvvbFOiVwaAhPnwsHTynXh29
	 UfgRnbUTNi1v5AT/9+b1J2JL7J0aTOA3zIEEEKfA+Fil1J27Jvg0T0C9h3fyowEyHZt3o
	 goAfF6VfSxqqui6JdI79Hr9rgC11B7gE/PyAJcbmo5rkd837eP07N2m8zQDblCSdrbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113670;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=UZ9qPVz8BXB/RV/o0mYTyNE8K+74phk8S+zBW7X9Hfo=;
	b=ZThxmIxibmuHdfZOGLKB4FN6yEqM4UFDe8EUhHs7LQ8J/r3vL64/sJEtTgxO1Uhcx6P5
	 +ZiQqe2NC1L33SwgrAAAOrv5YiScugB7VoeODaj5wBuSMizNk1AJkqL63wLHmxwHnkIXd
	 MNaJMF8bR+gEZNqK+MFHaIzIWvFfUA+5nu7x5I19oTclZJ+kXkpYD9MPz4bfd9pQfDOjT
	 GpgGOI1pUpDsTYOCjOkF7oHSecTzKpbfjsRtBV8/d8Wr39UYqWwvYIrTok2PBdIfoVWOn
	 PCDSBg+TpzjbVF3akkanCsUxrq/2GZ0NyWZHli2Cs5bdMy83eZt9v99DzeppTE6+Jhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=QgiP0axo;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19A6E606A320
	for <ntfs@lists.linux.dev>; Tue,  1 Dec 2026 08:27:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19A6E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=QgiP0axo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=UZ
	9qPVz8BXB/RV/o0mYTyNE8K+74phk8S+zBW7X9Hfo=; b=QgiP0axoLAPVwRmZbD
	URVuJq4SY9eRi01pgiOhnh7VP455MR4zw7Io+zNTQFAPkz1hkvXZaJHKUBQaPzN3
	qvsXeZMcEZVL3UEeB7UgghUxmSodNkNrSYrbqej29xh4wwpr0Dbps4aZgK5hj6Et
	K525ZZ1Euzc9qowHtnpZ5Dews=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wCnljjuhA5rNgf+Lg--.40832S5;
	Tue, 01 Dec 2026 16:27:29 +0800 (CST)
From: Dandan Wu <dand_wu@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin12138@163.com
Cc: ntfs@lists.linux.dev,
	Dandan Wu <wudandan@kylinos.cn>,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v1 03/18] ntfs: trace cluster allocation and freeing
Date: Tue,  1 Dec 2026 16:27:09 +0800
Message-Id: <20261201082724.1167008-4-dand_wu@163.com>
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
X-CM-TRANSID:_____wCnljjuhA5rNgf+Lg--.40832S5
X-Coremail-Antispam: 1Uf129KBjvJXoW3JrW5Wr1UuryfWw17CFyUZFb_yoWfur1Up3
	WDAr9xGws5JrnrWws7t3yFyrWfua4kGa1UKr1xW34Iyws2vrnrKF4Dtr109ryvyrWvkw1v
	qF1q9a4q9a1UZ37anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zRNAwxUUUUU=
X-CM-SenderInfo: xgdqvslzx6il2tof0z/xtbC6hK7U2sOhPJdWQAA3H

From: Dandan Wu <wudandan@kylinos.cn>

Trace cluster allocation requests and results, inode-based freeing and
individual runlist frees to diagnose space allocation and rollback.
Record requested and actual allocation counts, first LCN, run count,
freeing results and errors. Preserve the original free request count
and avoid accessing a runlist after failed allocation cleanup.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Dandan Wu <wudandan@kylinos.cn>
---
 fs/ntfs/lcnalloc.c   |  41 ++++++++++----
 fs/ntfs/ntfs_trace.h | 124 +++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 155 insertions(+), 10 deletions(-)

diff --git a/fs/ntfs/lcnalloc.c b/fs/ntfs/lcnalloc.c
index 7e00016f42ad..b0f1102c63e0 100644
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
 
+	trace_ntfs_cluster_alloc(vol, start_vcn, count, start_lcn, zone,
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
 
@@ -805,6 +813,9 @@ switch_to_data1_zone:		search_zone = 2;
 	up_write(&vol->lcnbmp_lock);
 	memalloc_nofs_restore(memalloc_flags);
 
+out_trace:
+	trace_ntfs_cluster_alloc_exit(vol, start_vcn, count, err ? NULL : rl,
+				      err ? 0 : rlpos, err);
 	return err < 0 ? ERR_PTR(err) : rl;
 }
 
@@ -877,14 +888,18 @@ s64 __ntfs_cluster_free(struct ntfs_inode *ni, const s64 start_vcn, s64 count,
 	struct runlist_element *rl;
 	int err;
 	unsigned int memalloc_flags;
+	s64 requested_count = count;
 
+	trace_ntfs_cluster_free_enter(ni, start_vcn, count, is_rollback, 0);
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
@@ -911,7 +926,7 @@ s64 __ntfs_cluster_free(struct ntfs_inode *ni, const s64 start_vcn, s64 count,
 				up_write(&vol->lcnbmp_lock);
 				memalloc_nofs_restore(memalloc_flags);
 			}
-			return 0;
+			goto out_success;
 		}
 
 		if (!is_rollback)
@@ -1020,7 +1035,7 @@ s64 __ntfs_cluster_free(struct ntfs_inode *ni, const s64 start_vcn, s64 count,
 
 		rl = ntfs_attr_find_vcn_nolock(ni, start_vcn, ctx);
 		if (IS_ERR(rl))
-			return real_freed;
+			goto out_success;
 		rl_off = start_vcn - rl->vcn;
 		while (rl->length && total_discarded < total_freed) {
 			s64 to_discard = rl->length - rl_off;
@@ -1053,15 +1068,18 @@ s64 __ntfs_cluster_free(struct ntfs_inode *ni, const s64 start_vcn, s64 count,
 
 	/* We are done.  Return the number of actually freed clusters. */
 	ntfs_debug("Done.");
+out_success:
+	trace_ntfs_cluster_free_exit(ni, start_vcn, requested_count, is_rollback,
+				     real_freed);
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
@@ -1080,5 +1098,8 @@ s64 __ntfs_cluster_free(struct ntfs_inode *ni, const s64 start_vcn, s64 count,
 	up_write(&vol->lcnbmp_lock);
 	memalloc_nofs_restore(memalloc_flags);
 	ntfs_error(vol->sb, "Aborting (error %i).", err);
+out_error:
+	trace_ntfs_cluster_free_exit(ni, start_vcn, requested_count, is_rollback,
+				     err);
 	return err;
 }
diff --git a/fs/ntfs/ntfs_trace.h b/fs/ntfs/ntfs_trace.h
index ae6497ed6dcf..6f43ca8e274b 100644
--- a/fs/ntfs/ntfs_trace.h
+++ b/fs/ntfs/ntfs_trace.h
@@ -218,6 +218,130 @@ DEFINE_EVENT(ntfs_writepages_class, name, \
 DEFINE_NTFS_WRITEPAGES_EVENT(ntfs_writepages_enter);
 DEFINE_NTFS_WRITEPAGES_EVENT(ntfs_writepages_exit);
 
+TRACE_EVENT(ntfs_cluster_alloc,
+	TP_PROTO(struct ntfs_volume *vol, s64 vcn, s64 count, s64 lcn,
+		 int zone, bool extension, bool contig, bool dealloc),
+	TP_ARGS(vol, vcn, count, lcn, zone, extension, contig, dealloc),
+	TP_STRUCT__entry(
+		__field(dev_t, dev)
+		__field(s64, vcn)
+		__field(s64, count)
+		__field(s64, lcn)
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
+	TP_PROTO(struct ntfs_volume *vol, s64 vcn, s64 count,
+		 const struct runlist_element *rl, int nr_runs, int error),
+	TP_ARGS(vol, vcn, count, rl, nr_runs, error),
+	TP_STRUCT__entry(
+		__field(dev_t, dev)
+		__field(s64, vcn)
+		__field(s64, count)
+		__field(s64, allocated)
+		__field(s64, first_lcn)
+		__field(int, nr_runs)
+		__field(int, error)
+	),
+	TP_fast_assign(
+		__entry->dev = vol->sb->s_dev;
+		__entry->vcn = vcn;
+		__entry->count = count;
+		__entry->allocated = error ? 0 : rl[nr_runs].vcn - vcn;
+		__entry->first_lcn = error ? LCN_HOLE : rl[0].lcn;
+		__entry->nr_runs = nr_runs;
+		__entry->error = error;
+	),
+	TP_printk("dev %d:%d vcn %lld count %lld allocated %lld first_lcn %lld nr_runs %d error %d",
+		  MAJOR(__entry->dev), MINOR(__entry->dev), __entry->vcn,
+		  __entry->count, __entry->allocated, __entry->first_lcn,
+		  __entry->nr_runs, __entry->error)
+);
+
+DECLARE_EVENT_CLASS(ntfs_cluster_free_class,
+	TP_PROTO(struct ntfs_inode *ni, s64 vcn, s64 count, bool rollback,
+		 s64 ret),
+	TP_ARGS(ni, vcn, count, rollback, ret),
+	TP_STRUCT__entry(
+		__field(dev_t, dev)
+		__field(u64, ino)
+		__field(u32, attr_type)
+		__dynamic_array(u8, name, ni->name_len * sizeof(__le16))
+		__field(s64, vcn)
+		__field(s64, count)
+		__field(bool, rollback)
+		__field(s64, ret)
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
+		__entry->ret = ret;
+	),
+	TP_printk("dev %d:%d ino 0x%llx attr_type 0x%x name %s vcn %lld count %lld rollback %d ret %lld",
+		  MAJOR(__entry->dev), MINOR(__entry->dev), __entry->ino,
+		  __entry->attr_type,
+		  __print_hex_str(__get_dynamic_array(name),
+				  __get_dynamic_array_len(name)),
+		  __entry->vcn, __entry->count, __entry->rollback, __entry->ret)
+);
+
+#define DEFINE_NTFS_CLUSTER_FREE_EVENT(name) \
+DEFINE_EVENT(ntfs_cluster_free_class, name, \
+	TP_PROTO(struct ntfs_inode *ni, s64 vcn, s64 count, bool rollback, \
+		 s64 ret), \
+	TP_ARGS(ni, vcn, count, rollback, ret))
+
+DEFINE_NTFS_CLUSTER_FREE_EVENT(ntfs_cluster_free_enter);
+DEFINE_NTFS_CLUSTER_FREE_EVENT(ntfs_cluster_free_exit);
+
+TRACE_EVENT(ntfs_cluster_free_run,
+	TP_PROTO(struct ntfs_volume *vol, const struct runlist_element *rl,
+		 int error),
+	TP_ARGS(vol, rl, error),
+	TP_STRUCT__entry(
+		__field(dev_t, dev)
+		__field(s64, vcn)
+		__field(s64, lcn)
+		__field(s64, length)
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

