Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796783871;
	b=1tzBQwJIQfRElvo5mLU+Fdp0PZHiqH9pbeV88JwzKByRyzV73CEDVsADfXruVCISBwbD
	 vaPA8IS6XtTf7e74WzmhNYttN/B5ael5igp49sNAC2oFvcvtFjFJUikE6d1IVW41BmN5O
	 ldPpfxvfvnWD84F+Q5bynEZ/K1l9eB0x/OnVy7N5Mk7sAcYGNBJeOKpMyqkbrWf5lFVlk
	 g+wMXeEUcDT8iSQg+5BGeQMuhMpOTmE5aP5yJKk+a75a+BP7Dc/PpKNmnVlykyz7/d2J2
	 gZYM1vQ0/yQwXXTu4hN+ZJDYuaF7nZZ6rZdSaaNdRK2ruc5ywo/Q5uxE8dmrk9chGog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796783871;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=byxHcY7z99nZ1mRjX88GV6T5yfEBf7KdIiLYihupbXI=;
	b=Z0GIa/btnf7KXHOSVe8rYDwFKcgkEO1fMLJ7OF1Ea90Pi/m9n2DxiG/kMn7kdSJUdF8b
	 Krv3IadJCImQygn5aZ2t3iO0CFYB3ZgRei/KOOUfw81lnzFP4FDUlwlB22gFGMuJw7tTw
	 8RnizVnT51BtwwAb2ULPiDwxWCgg+u/72EWah4yR5BWntqVZuMAXRc7jKtYvl7MJyhM3I
	 geQ0AGRc79v7rECVyaMBRuIbZqyScl0YY/r8lYxNggTUY84/g2P7RONyz6UYlt14QgISW
	 EkM+GUYOzb4n1Y6xeNgQfMhOfJ4QibhKfkM2ZvnLrrnQUVRlOn9o6G/WaYpTJrT9LSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=mg5KBpaF;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B758606A339
	for <ntfs@lists.linux.dev>; Wed,  9 Dec 2026 02:37:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B758606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=mg5KBpaF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=by
	xHcY7z99nZ1mRjX88GV6T5yfEBf7KdIiLYihupbXI=; b=mg5KBpaF4/6vK6X/Ar
	fZBSJ3yuIXs8qIRQZd6p+riISEPAcFUfmfGsyqCt+OGlHipPpu714QeaY0kwj6kM
	RRIa5gI+4YqjehR24is+8WO/0+e6QJBAh0IiabbzLtHXl50zfsQiI+ZuhH/az6rC
	FCkG7BtSvYZMEerRDIq1AOuvc=
Received: from localhost.localdomain (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgDHAXXwvhhrf2h+Jg--.9652S3;
	Wed, 09 Dec 2026 10:37:38 +0800 (CST)
From: Dandan Wu <dand_wu@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin12138@163.com
Cc: ntfs@lists.linux.dev,
	Dandan Wu <wudandan@kylinos.cn>,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v2 09/16] ntfs: trace delayed allocation reservation accounting
Date: Wed,  9 Dec 2026 10:36:03 +0800
Message-Id: <20261209023610.1469006-10-dand_wu@163.com>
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
X-CM-TRANSID:PCgvCgDHAXXwvhhrf2h+Jg--.9652S3
X-Coremail-Antispam: 1Uf129KBjvJXoWxuF48Ww4ruryrXFyrury3Jwb_yoWrKw4DpF
	nrtrW3Gw4rJrnFg39aqws0qryF93WfK3yUK34UG34fZ3ZYvr1xKFnrK3ZYvr97K395Jw15
	XF1j9w4Uu345Zw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j7hLnUUUUU=
X-CM-SenderInfo: xgdqvslzx6il2tof0z/xtbC6hLMZGsYvvKM5QAA3G

From: Dandan Wu <wudandan@kylinos.cn>

Record cluster reservation and release counts with inode/stream identity
where available. Releases from ntfs_cluster_alloc() have only volume
context and set has_inode=0. Each count describes the request.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Dandan Wu <wudandan@kylinos.cn>
---
 fs/ntfs/inode.c      |  5 ++++-
 fs/ntfs/iomap.c      |  6 +++++-
 fs/ntfs/lcnalloc.c   |  8 ++++++--
 fs/ntfs/ntfs_trace.h | 42 ++++++++++++++++++++++++++++++++++++++++++
 4 files changed, 57 insertions(+), 4 deletions(-)

diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
index 0655f94e5f62..f6f9465cbc01 100644
--- a/fs/ntfs/inode.c
+++ b/fs/ntfs/inode.c
@@ -402,6 +402,7 @@ void ntfs_free_big_inode(struct inode *inode)
 
 static int ntfs_non_resident_dealloc_clusters(struct ntfs_inode *ni)
 {
+	unsigned int clusters;
 	struct super_block *sb = ni->vol->sb;
 	struct ntfs_attr_search_ctx *actx;
 	int err = 0;
@@ -446,7 +447,9 @@ static int ntfs_non_resident_dealloc_clusters(struct ntfs_inode *ni)
 		}
 	}
 
-	ntfs_release_dirty_clusters(ni->vol, ni->i_dealloc_clusters);
+	clusters = ni->i_dealloc_clusters;
+	ntfs_release_dirty_clusters(ni->vol, clusters);
+	trace_ntfs_release_reserved_clusters(ni->vol, ni, clusters);
 	ntfs_attr_put_search_ctx(actx);
 	return err;
 }
diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
index ce916707f69b..af0ef3265851 100644
--- a/fs/ntfs/iomap.c
+++ b/fs/ntfs/iomap.c
@@ -10,6 +10,7 @@
 #include "attrib.h"
 #include "mft.h"
 #include "ntfs.h"
+#include "ntfs_trace.h"
 #include "iomap.h"
 
 static void ntfs_iomap_put_folio_non_resident(struct inode *inode, loff_t pos,
@@ -499,8 +500,10 @@ static int ntfs_write_simple_iomap_begin_non_resident(struct inode *inode, loff_
 		up_write(&ni->runlist.lock);
 		mutex_unlock(&mrec_ni->mrec_lock);
 
-		if (lcn < LCN_DELALLOC)
+		if (lcn < LCN_DELALLOC) {
 			ntfs_hold_dirty_clusters(vol, max_clu_count);
+			trace_ntfs_reserve_clusters(vol, ni, max_clu_count);
+		}
 
 		rl_length = ntfs_cluster_to_bytes(vol, max_clu_count);
 		if (length > rl_length - vcn_ofs)
@@ -544,6 +547,7 @@ static int ntfs_write_simple_iomap_begin_non_resident(struct inode *inode, loff_
 				err = 0;
 			if (err) {
 				ntfs_release_dirty_clusters(vol, max_clu_count);
+				trace_ntfs_release_reserved_clusters(vol, ni, max_clu_count);
 				return err;
 			}
 		}
diff --git a/fs/ntfs/lcnalloc.c b/fs/ntfs/lcnalloc.c
index a23382aeb603..aa828b39b349 100644
--- a/fs/ntfs/lcnalloc.c
+++ b/fs/ntfs/lcnalloc.c
@@ -778,8 +778,12 @@ switch_to_data1_zone:		search_zone = 2;
 			err = -EIO;
 			goto out_restore;
 		}
-		if (is_dealloc == true)
-			ntfs_release_dirty_clusters(vol, rl->length);
+		if (is_dealloc) {
+			s64 release_clusters = rl->length;
+
+			ntfs_release_dirty_clusters(vol, release_clusters);
+			trace_ntfs_release_reserved_clusters(vol, NULL, release_clusters);
+		}
 		ntfs_debug("Done.");
 		goto out_restore;
 	}
diff --git a/fs/ntfs/ntfs_trace.h b/fs/ntfs/ntfs_trace.h
index 2f8524842d76..b75974802609 100644
--- a/fs/ntfs/ntfs_trace.h
+++ b/fs/ntfs/ntfs_trace.h
@@ -998,6 +998,48 @@ TRACE_EVENT(ntfs_attr_map_cluster,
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

