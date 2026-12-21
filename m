Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797846822;
	b=gMECfRpF2x8ZMi6W5j7xq5SA8OmFhpJR0LrRHO9UNOrjoGKgdIbrTejdqmvrE60BlzyU
	 HhyOCsEwSU5tgoHj1ezTSNTCh/LiE2en/7D25IaruBy1v+/3Pj0VyFE+lwQ72Np4KQ+4q
	 wr//CT6qTb0wAIg0ePABMiMQW4SPWzMCi/cySzTmHr42jbOY6Qlnt4wh3RgUie+qZITt3
	 6JRQyEXlPF/HGT5CfbVSgrdRsE0ibUa4jgVZe8l0pM8/uDEuh01u+0NLbgsMKP1ubpeQu
	 N1SeJukHMqeawa4qvqgLB6x2Fz6fF8GQy7p9hwHx2bUC4BX56xGx9RCCgCbFuEM54vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797846822;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=nDV4PUiG7nhuL4BB6VkQjvPSZB50ja4W7HaNTAQ+k6I=;
	b=tYdjo/So7DgGyDyUBcO6gXVZmYTtMWNKurhPhyryX5pukvMJMpWxRIn1UQ3TroLyn74Y
	 tOmCjwBDp+tYhJv+qCdRRtFc8kbAcqrbi0TP40BK5c9IYKUEpDPwNxpfjZnnDWvgUmrzA
	 YyR+LOki2Fn0CEsq73Dl7KCsWbAzphRaDZRvAbvRly5WJdO0ilETaBKxchzsVc3VN+24s
	 P1AVWW61VnrOqiQmMD9D2GSO5rm3F2mix/KvKNx3UGKx67y4/QKhGt9sQarI9e5SExLXG
	 dC5L01uOmnW8EZz7PIkqryXZNQvKl7FZn45RePij242MTczwWaS0M1797BzhE57k4FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=m5B4RBmo;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8788606A33F
	for <ntfs@lists.linux.dev>; Mon, 21 Dec 2026 09:53:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8788606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=m5B4RBmo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=nD
	V4PUiG7nhuL4BB6VkQjvPSZB50ja4W7HaNTAQ+k6I=; b=m5B4RBmoYiEqVw2TG1
	cdwaveOlihSlOli3pU4crLn3wx9gyfs7VyTZF6bF8keuO17gFGv+qcroLfjKXGQI
	5RX6VIhr9lNrIrVLDmDNH3B/30di2J0xvKQL8wd0dWGMbrwD060R93Dof26xGRWG
	s9YhXTZ+09a68HOjzf9wEu2Ik=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wAnBRER9yhrHMUHQQ--.38103S3;
	Mon, 21 Dec 2026 17:53:23 +0800 (CST)
From: Dandan Wu <dand_wu@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin12138@163.com
Cc: ntfs@lists.linux.dev,
	dand_wu@163.com,
	Dandan Wu <wudandan@kylinos.cn>,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v4 09/16] ntfs: trace delayed allocation reservation accounting
Date: Mon, 21 Dec 2026 17:52:00 +0800
Message-Id: <20261221095207.2997647-10-dand_wu@163.com>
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
X-CM-TRANSID:_____wAnBRER9yhrHMUHQQ--.38103S3
X-Coremail-Antispam: 1Uf129KBjvJXoW3XrW3WFWkZFW7tFyfCF1rJFb_yoWfXw15pr
	n7try3Jr4rJrnrWwsayw4DXryF93WfK34UK347G34fu3ZYvr18KF1DKFnYvF1vkrWrGwn8
	XF1jkw47ur9xuwUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pMiiShUUUUU=
X-CM-SenderInfo: xgdqvslzx6il2tof0z/xtbC6hPmfmso9xPXNgAA3n

From: Dandan Wu <wudandan@kylinos.cn>

Record cluster reservation and release counts with inode/stream identity
where available. Allocator-side releases set has_inode=0.

Return the actual decrement from ntfs_release_dirty_clusters() using a
cmpxchg loop, so release counts stay accurate when clamped to zero or
racing with other updates. Include the count cleared by allocator resets.
Skip empty releases and filter zero counts in the event definition.

Co-developed-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Dandan Wu <wudandan@kylinos.cn>
---
 fs/ntfs/inode.c      |  6 +++++-
 fs/ntfs/iomap.c      | 11 +++++++++--
 fs/ntfs/lcnalloc.c   | 11 +++++++----
 fs/ntfs/ntfs_trace.h | 43 +++++++++++++++++++++++++++++++++++++++++++
 fs/ntfs/volume.h     | 21 ++++++++++++++++-----
 5 files changed, 80 insertions(+), 12 deletions(-)

diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
index b575041d97bc..e1ef7a5a059a 100644
--- a/fs/ntfs/inode.c
+++ b/fs/ntfs/inode.c
@@ -399,12 +399,13 @@ void ntfs_free_big_inode(struct inode *inode)
 {
 	kmem_cache_free(ntfs_big_inode_cache, NTFS_I(inode));
 }
 
 static int ntfs_non_resident_dealloc_clusters(struct ntfs_inode *ni)
 {
+	s64 clusters;
 	struct super_block *sb = ni->vol->sb;
 	struct ntfs_attr_search_ctx *actx;
 	int err = 0;
 
 	actx = ntfs_attr_get_search_ctx(ni, NULL);
 	if (IS_ERR(actx))
@@ -443,13 +444,16 @@ static int ntfs_non_resident_dealloc_clusters(struct ntfs_inode *ni)
 				ntfs_error(sb,
 					   "Failed to free attribute clusters. Leaving inconsistent metadata.\n");
 			kvfree(rl);
 		}
 	}
 
-	ntfs_release_dirty_clusters(ni->vol, ni->i_dealloc_clusters);
+	if (ni->i_dealloc_clusters > 0) {
+		clusters = ntfs_release_dirty_clusters(ni->vol, ni->i_dealloc_clusters);
+		trace_ntfs_release_reserved_clusters(ni->vol, ni, clusters);
+	}
 	ntfs_attr_put_search_ctx(actx);
 	return err;
 }
 
 int ntfs_drop_big_inode(struct inode *inode)
 {
diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
index 616a40a7925a..37931ccc8bae 100644
--- a/fs/ntfs/iomap.c
+++ b/fs/ntfs/iomap.c
@@ -7,12 +7,13 @@
 
 #include <linux/writeback.h>
 
 #include "attrib.h"
 #include "mft.h"
 #include "ntfs.h"
+#include "ntfs_trace.h"
 #include "iomap.h"
 
 static void ntfs_iomap_put_folio_non_resident(struct inode *inode, loff_t pos,
 					      unsigned int len, struct folio *folio)
 {
 	struct ntfs_inode *ni = NTFS_I(inode);
@@ -501,14 +502,16 @@ static int ntfs_write_simple_iomap_begin_non_resident(struct inode *inode, loff_
 			ni->runlist.count = new_rl_count;
 			ni->i_dealloc_clusters += max_clu_count;
 		}
 		up_write(&ni->runlist.lock);
 		mutex_unlock(&mrec_ni->mrec_lock);
 
-		if (lcn < LCN_DELALLOC)
+		if (lcn < LCN_DELALLOC) {
 			ntfs_hold_dirty_clusters(vol, max_clu_count);
+			trace_ntfs_reserve_clusters(vol, ni, max_clu_count);
+		}
 
 		rl_length = ntfs_cluster_to_bytes(vol, max_clu_count);
 		if (length > rl_length - vcn_ofs)
 			iomap->length = rl_length - vcn_ofs;
 		else
 			iomap->length = length;
@@ -545,13 +548,17 @@ static int ntfs_write_simple_iomap_begin_non_resident(struct inode *inode, loff_
 							      z_end - z_start);
 			}
 
 			if (err == -EPERM)
 				err = 0;
 			if (err) {
-				ntfs_release_dirty_clusters(vol, max_clu_count);
+				s64 released;
+
+				released = ntfs_release_dirty_clusters(vol,
+							       max_clu_count);
+				trace_ntfs_release_reserved_clusters(vol, ni, released);
 				return err;
 			}
 		}
 	} else {
 		up_write(&ni->runlist.lock);
 		mutex_unlock(&mrec_ni->mrec_lock);
diff --git a/fs/ntfs/lcnalloc.c b/fs/ntfs/lcnalloc.c
index 659b37f4a38e..1aeca3399d02 100644
--- a/fs/ntfs/lcnalloc.c
+++ b/fs/ntfs/lcnalloc.c
@@ -188,13 +188,13 @@ struct runlist_element *ntfs_cluster_alloc(struct ntfs_volume *vol, const s64 st
 		const bool is_extension,
 		const bool is_contig,
 		const bool is_dealloc)
 {
 	s64 zone_start, zone_end, bmp_pos, bmp_initial_pos, last_read_pos, lcn;
 	s64 prev_lcn = 0, prev_run_len = 0, mft_zone_size;
-	s64 clusters, free_clusters;
+	s64 clusters, free_clusters, release_clusters;
 	loff_t i_size;
 	struct inode *lcnbmp_vi;
 	struct runlist_element *rl = NULL;
 	struct address_space *mapping;
 	struct folio *folio = NULL;
 	u8 *buf = NULL, *byte;
@@ -775,14 +775,16 @@ switch_to_data1_zone:		search_zone = 2;
 	}
 	if (likely(!err)) {
 		if (!rl) {
 			err = -EIO;
 			goto out_restore;
 		}
-		if (is_dealloc == true)
-			ntfs_release_dirty_clusters(vol, rl->length);
+		if (is_dealloc) {
+			release_clusters = ntfs_release_dirty_clusters(vol, rl->length);
+			trace_ntfs_release_reserved_clusters(vol, NULL, release_clusters);
+		}
 		ntfs_debug("Done.");
 		goto out_restore;
 	}
 	if (err != -ENOSPC)
 		ntfs_error(vol->sb,
 			"Failed to allocate clusters, aborting (error %i).",
@@ -805,13 +807,14 @@ switch_to_data1_zone:		search_zone = 2;
 		/* Free the runlist. */
 		kvfree(rl);
 		rl = NULL;
 	} else if (err == -ENOSPC)
 		ntfs_debug("No space left at all, err = -ENOSPC, first free lcn = 0x%llx.",
 				vol->data1_zone_pos);
-	atomic64_set(&vol->dirty_clusters, 0);
+	release_clusters = atomic64_xchg(&vol->dirty_clusters, 0);
+	trace_ntfs_release_reserved_clusters(vol, NULL, release_clusters);
 
 out_restore:
 	up_write(&vol->lcnbmp_lock);
 	memalloc_nofs_restore(memalloc_flags);
 
 out_trace:
diff --git a/fs/ntfs/ntfs_trace.h b/fs/ntfs/ntfs_trace.h
index c44428132eaa..2fe94a0cbc9b 100644
--- a/fs/ntfs/ntfs_trace.h
+++ b/fs/ntfs/ntfs_trace.h
@@ -937,12 +937,55 @@ TRACE_EVENT(ntfs_attr_map_cluster,
 		  __print_hex_str(__get_dynamic_array(name),
 				  __get_dynamic_array_len(name)),
 		  __entry->vcn, __entry->requested, __entry->lcn, __entry->count,
 		 __entry->allocated, __entry->error)
 );
 
+DECLARE_EVENT_CLASS(ntfs_reserve_clusters_class,
+	TP_PROTO(struct ntfs_volume *vol, const struct ntfs_inode *ni,
+		 s64 clusters),
+	TP_ARGS(vol, ni, clusters),
+	TP_STRUCT__entry(
+		__field(u64, ino)
+		__field(s64, clusters)
+		__field(dev_t, dev)
+		__field(u32, attr_type)
+		__dynamic_array(u8, name, ni ? ni->name_len * sizeof(__le16) : 0)
+		__field(bool, has_inode)
+	),
+	TP_fast_assign(
+		__entry->dev = vol->sb->s_dev;
+		__entry->has_inode = ni != NULL;
+		__entry->ino = ni ? ni->mft_no : 0;
+		__entry->attr_type = ni ? le32_to_cpu(ni->type) : 0;
+		if (ni && ni->name_len)
+			memcpy(__get_dynamic_array(name), ni->name,
+			       ni->name_len * sizeof(__le16));
+		__entry->clusters = clusters;
+	),
+	TP_printk("dev %d:%d has_inode %d ino 0x%llx attr_type 0x%x name %s clusters %lld",
+		  MAJOR(__entry->dev), MINOR(__entry->dev),
+		  __entry->has_inode, __entry->ino, __entry->attr_type,
+		  __print_hex_str(__get_dynamic_array(name),
+				  __get_dynamic_array_len(name)),
+		  __entry->clusters)
+);
+
+DEFINE_EVENT(ntfs_reserve_clusters_class, ntfs_reserve_clusters,
+	TP_PROTO(struct ntfs_volume *vol, const struct ntfs_inode *ni,
+		 s64 clusters),
+	TP_ARGS(vol, ni, clusters)
+);
+
+DEFINE_EVENT_CONDITION(ntfs_reserve_clusters_class, ntfs_release_reserved_clusters,
+	TP_PROTO(struct ntfs_volume *vol, const struct ntfs_inode *ni,
+		 s64 clusters),
+	TP_ARGS(vol, ni, clusters),
+	TP_CONDITION(clusters > 0)
+);
+
 #endif /* _NTFS_TRACE_H */
 
 #undef TRACE_INCLUDE_PATH
 #define TRACE_INCLUDE_PATH .
 #undef TRACE_INCLUDE_FILE
 #define TRACE_INCLUDE_FILE ntfs_trace
diff --git a/fs/ntfs/volume.h b/fs/ntfs/volume.h
index ed5c0ccb9cd9..f8a9d1c8c6b6 100644
--- a/fs/ntfs/volume.h
+++ b/fs/ntfs/volume.h
@@ -300,17 +300,28 @@ static inline void ntfs_set_lcn_empty_bits(struct ntfs_volume *vol, unsigned lon
 
 static __always_inline void ntfs_hold_dirty_clusters(struct ntfs_volume *vol, s64 nr_clusters)
 {
 	atomic64_add(nr_clusters, &vol->dirty_clusters);
 }
 
-static __always_inline void ntfs_release_dirty_clusters(struct ntfs_volume *vol, s64 nr_clusters)
+/* Return the number of reservations removed by this update. */
+static __always_inline s64 ntfs_release_dirty_clusters(struct ntfs_volume *vol,
+						     s64 nr_clusters)
 {
-	if (atomic64_read(&vol->dirty_clusters) < nr_clusters)
-		atomic64_set(&vol->dirty_clusters, 0);
-	else
-		atomic64_sub(nr_clusters, &vol->dirty_clusters);
+	s64 old, new;
+
+	if (nr_clusters <= 0)
+		return 0;
+
+	old = atomic64_read(&vol->dirty_clusters);
+	do {
+		if (old <= 0)
+			return 0;
+		new = old < nr_clusters ? 0 : old - nr_clusters;
+	} while (!atomic64_try_cmpxchg(&vol->dirty_clusters, &old, new));
+
+	return old - new;
 }
 
 s64 ntfs_available_clusters_count(struct ntfs_volume *vol, s64 nr_clusters);
 s64 get_nr_free_clusters(struct ntfs_volume *vol);
 #endif /* _LINUX_NTFS_VOLUME_H */

