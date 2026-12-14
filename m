Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797226732;
	b=cf6WI32QaB3+WKWLCGGWsLF/QAEv3m0eHPy2zRbQ/uzucpQQwpHl9azNTHeYFWyEYsaz
	 9og43hD7L7AE1E70Q0tQtdgZklRUgFdtobOGuQ98rCvmFQUToPNmPa8BJSDQmQ1J5MaZ1
	 dohCgOYp7v61fnTTFhUQ3FMDiRc/ETZFcn1z1FU04Rsse6agFg8jjJz9K3u2AHdhqtcIx
	 O0eVT1QZ5/swMGOzvNNRnBiB5flIVPc9KTvPJLVq2WVrFBRccA7t2HGvjMCka31+kdWMw
	 IXpUQg4Qqx3018pk+UlxZfOPPcXR5M4LkqNLpwY0SInoOfxYgJPm1V7zC/0DM1CdsUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797226732;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=PqsMI/KDlOF2rJMIWh3zopjp+/d6G3VSheUrhgNauZQ=;
	b=I3XCQPWjXkFmaYgLQ+o9sbVEWMoN5ansWdCf+LVmBjWo8qi5tvsPW3rmq1F0ILafuUjG
	 TqKL3m7Aq0Tc83uupqXE7L3hSDZDXnY5UINiiHJeM5/ZCEoi+/PlB7G8crY4VR60IeiJp
	 Ks7bwx/Vu2eLFtCT4EW/FQZBZjsmJGgtiXK3NAVZyA3NuNdED0ROI4gOQkXhH2SyP/qZ1
	 XIyqzvYz/P90I/fyeF7NoltQac342GMGVhye4kAoX6cutKv43nWp399He98X1NibWT6Em
	 g74ReSNixVt+i+/mhfyD9StW6hJjOK4TSq7jh3AgE4yk7YugO0DzPyHGJheSQOxcMRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=X9Jyq7qx;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D27C0606A329
	for <ntfs@lists.linux.dev>; Mon, 14 Dec 2026 05:38:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D27C0606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=X9Jyq7qx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Pq
	sMI/KDlOF2rJMIWh3zopjp+/d6G3VSheUrhgNauZQ=; b=X9Jyq7qxv3ObsUXxKl
	pH1BVRocs59Hkn+D4DjZdhDaMd1nlA5ZR1m3RFyKvBw4s1oQTWPiJiM+MDQtLWMy
	gGjFZQ4GeWYo6Evfl4pxE/cik0lcCUjdllFl+YFiBPh9mkXDBmbQlWwKqLVx+L2b
	GG1KuTyk2xcmUXIDZe0Yv6oB4=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wDnf8fbgB9rYP9BOw--.59679S3;
	Mon, 14 Dec 2026 13:38:37 +0800 (CST)
From: Dandan Wu <dand_wu@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin12138@163.com
Cc: ntfs@lists.linux.dev,
	dand_wu@163.com,
	Dandan Wu <wudandan@kylinos.cn>,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v3 09/16] ntfs: trace delayed allocation reservation accounting
Date: Mon, 14 Dec 2026 13:37:08 +0800
Message-Id: <20261214053715.1367049-10-dand_wu@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261214053715.1367049-1-dand_wu@163.com>
References: <20261214053715.1367049-1-dand_wu@163.com>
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
X-CM-TRANSID:_____wDnf8fbgB9rYP9BOw--.59679S3
X-Coremail-Antispam: 1Uf129KBjvJXoW3XrW3WFWkZFW7KrW8Ar4xJFb_yoWfGr43pr
	n7tr13Jr4rJrnrW39ayw4DXryF93WfK34UK34UG34fu3ZYvr18KF1DtFnYvF1vkrWrJwn8
	XF1jkw47ur9xZrUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zNeHgfUUUUU=
X-CM-SenderInfo: xgdqvslzx6il2tof0z/xtbC6R35kWsfgN01xQAA3F

From: Dandan Wu <wudandan@kylinos.cn>

Record cluster reservation and release counts with inode/stream identity
where available. Allocator-side releases set has_inode=0.

Return the actual decrement from ntfs_release_dirty_clusters() using a
cmpxchg loop, so release counts stay accurate when clamped to zero or
racing with other updates. Include the count cleared by allocator resets.

Co-developed-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Dandan Wu <wudandan@kylinos.cn>
---
 fs/ntfs/inode.c      |  4 +++-
 fs/ntfs/iomap.c      | 11 +++++++++--
 fs/ntfs/lcnalloc.c   | 12 ++++++++----
 fs/ntfs/ntfs_trace.h | 42 ++++++++++++++++++++++++++++++++++++++++++
 fs/ntfs/volume.h     | 15 ++++++++++-----
 5 files changed, 72 insertions(+), 12 deletions(-)

diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
index b575041d97bc..970186a60dcf 100644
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
@@ -443,13 +444,14 @@ static int ntfs_non_resident_dealloc_clusters(struct ntfs_inode *ni)
 				ntfs_error(sb,
 					   "Failed to free attribute clusters. Leaving inconsistent metadata.\n");
 			kvfree(rl);
 		}
 	}
 
-	ntfs_release_dirty_clusters(ni->vol, ni->i_dealloc_clusters);
+	clusters = ntfs_release_dirty_clusters(ni->vol, ni->i_dealloc_clusters);
+	trace_ntfs_release_reserved_clusters(ni->vol, ni, clusters);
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
index 49d99250ad52..204257c2361f 100644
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
@@ -805,13 +807,15 @@ switch_to_data1_zone:		search_zone = 2;
 		/* Free the runlist. */
 		kvfree(rl);
 		rl = NULL;
 	} else if (err == -ENOSPC)
 		ntfs_debug("No space left at all, err = -ENOSPC, first free lcn = 0x%llx.",
 				vol->data1_zone_pos);
-	atomic64_set(&vol->dirty_clusters, 0);
+	release_clusters = atomic64_xchg(&vol->dirty_clusters, 0);
+	if (release_clusters)
+		trace_ntfs_release_reserved_clusters(vol, NULL, release_clusters);
 
 out_restore:
 	up_write(&vol->lcnbmp_lock);
 	memalloc_nofs_restore(memalloc_flags);
 
 out_trace:
diff --git a/fs/ntfs/ntfs_trace.h b/fs/ntfs/ntfs_trace.h
index 0cee0d23e9e1..aa0132764b1c 100644
--- a/fs/ntfs/ntfs_trace.h
+++ b/fs/ntfs/ntfs_trace.h
@@ -966,12 +966,54 @@ TRACE_EVENT(ntfs_attr_map_cluster,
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
+DEFINE_EVENT(ntfs_reserve_clusters_class, ntfs_release_reserved_clusters,
+	TP_PROTO(struct ntfs_volume *vol, const struct ntfs_inode *ni,
+		 s64 clusters),
+	TP_ARGS(vol, ni, clusters)
+);
+
 #endif /* _NTFS_TRACE_H */
 
 #undef TRACE_INCLUDE_PATH
 #define TRACE_INCLUDE_PATH .
 #undef TRACE_INCLUDE_FILE
 #define TRACE_INCLUDE_FILE ntfs_trace
diff --git a/fs/ntfs/volume.h b/fs/ntfs/volume.h
index ed5c0ccb9cd9..9fd6b5ebad70 100644
--- a/fs/ntfs/volume.h
+++ b/fs/ntfs/volume.h
@@ -300,17 +300,22 @@ static inline void ntfs_set_lcn_empty_bits(struct ntfs_volume *vol, unsigned lon
 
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
+	s64 old = atomic64_read(&vol->dirty_clusters), new;
+
+	do {
+		new = old < nr_clusters ? 0 : old - nr_clusters;
+	} while (!atomic64_try_cmpxchg(&vol->dirty_clusters, &old, new));
+
+	return old - new;
 }
 
 s64 ntfs_available_clusters_count(struct ntfs_volume *vol, s64 nr_clusters);
 s64 get_nr_free_clusters(struct ntfs_volume *vol);
 #endif /* _LINUX_NTFS_VOLUME_H */

