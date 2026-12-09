Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796783870;
	b=wU22S108yKFjsOSD0FG+nYG4pv4PjWGE4MSNT6WA3/J58gm82dbdEVJGAFRDm192Uy66
	 RZPfkcwhPQTR+kr5aNCgAMaRKCkHdzewTm8+C/b/JqEOd99qSsY8H+Vu/DDK4aQWozPQH
	 M5exbQvmuqEX1IX2yLFGBiQXm74G13jt8vgZPDpFohxw1696nvEnUzMcTKGV4TELPg1F9
	 j/uLHYPIH3zoWm8HCRuCBnhAgpF+ZbwH5FZlfYEILRMBdwfFKL+FLWUoTYh56bQw00uAp
	 4cPv/nmo3mwM6uHX/7idb5cLlEk8i4zzM5LstDB4LF1xXh5H2rOfi1i2gkw/YAWblzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796783870;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=ytF0dL3Gsohx080D2FznbxHhuE2GlHXFlWYcGOo5/kY=;
	b=HF3jbaqET0aPhLXdmvkqkqYUvp93jFUryPekcmRXDaI5bvvdX4g+W7+zAxCscwCUxsvw
	 DD4irybeuOOOiNU2LcMYuIhGohQberxIZenq8UXHdWPfMgfdpw3PP6LtEFrzgtYmeSyjP
	 04ggu9+L6+00OgI9148MrxDXkyDTqAdOF8iVdTA7D/1HJRAYNumyV26FVor7IvA3duhAN
	 gWEHERfx3ZoX62C5Qi8Q6qvDZBpqGzED2JAC1ZcVHB7u4wJ+UZdCQ6HNE+364q7sDCMY3
	 Q57qbXjA4JD3RgGVRHMAh6crfEHCIOWCSkxIfRdurZAtGHA/fpvncrRkF3hPUzKNiNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=QHdFoVkM;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F79B606A681
	for <ntfs@lists.linux.dev>; Wed,  9 Dec 2026 02:37:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F79B606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=QHdFoVkM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=yt
	F0dL3Gsohx080D2FznbxHhuE2GlHXFlWYcGOo5/kY=; b=QHdFoVkMX8WtlWSH/d
	fXmMLJEzuucb+arK9Egvm36FJOCYxv4heuJHeyBxz4OljVPq6GFrkYzvt6Rjolzi
	PM6c7g1RRlbSYrSTy9NoqWEB6FMk3Pzejc0kh17ZYGq+bHEbBG80lKnYww409RQd
	cduOv3zIOb+qe6++xsjxA31JI=
Received: from localhost.localdomain (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgDHAXXwvhhrf2h+Jg--.9652S5;
	Wed, 09 Dec 2026 10:37:40 +0800 (CST)
From: Dandan Wu <dand_wu@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin12138@163.com
Cc: ntfs@lists.linux.dev,
	Dandan Wu <wudandan@kylinos.cn>,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v2 11/16] ntfs: trace LZNT1 compressed reads and writes
Date: Wed,  9 Dec 2026 10:36:05 +0800
Message-Id: <20261209023610.1469006-12-dand_wu@163.com>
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
X-CM-TRANSID:PCgvCgDHAXXwvhhrf2h+Jg--.9652S5
X-Coremail-Antispam: 1Uf129KBjvJXoW3AF1DWFy8Cw1kKFy8Wr4rXwb_yoWfGw4fpa
	srCas5Cw48JrnrKws7trs09w43uFWxuFWUKry7W3sIy3Zaqrn7Kr1UKry0vr95tr90ywna
	qF4qk3s5G3W5Xw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jLL05UUUUU=
X-CM-SenderInfo: xgdqvslzx6il2tof0z/xtbC6hTNZWsYvvSNggAA3g

From: Dandan Wu <wudandan@kylinos.cn>

Add LZNT1 read/write entry and exit events, plus block write results.
Record uncompressed and padded stored sizes to distinguish sparse,
compressed and incompressible blocks.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Dandan Wu <wudandan@kylinos.cn>
---
 fs/ntfs/compress.c   |  45 ++++++++++++++-----
 fs/ntfs/ntfs_trace.h | 103 +++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 136 insertions(+), 12 deletions(-)

diff --git a/fs/ntfs/compress.c b/fs/ntfs/compress.c
index c7c520d31c53..973183340e0d 100644
--- a/fs/ntfs/compress.c
+++ b/fs/ntfs/compress.c
@@ -27,6 +27,7 @@
 #include "ntfs.h"
 #include "lcnalloc.h"
 #include "mft.h"
+#include "ntfs_trace.h"
 
 /*
  * Constants used in the compression code
@@ -508,6 +509,7 @@ int ntfs_read_compressed_block(struct folio *folio)
 	unsigned char xpage_done = 0;
 	struct page *lpage;
 
+	trace_ntfs_compress_read_enter(ni, folio);
 	ntfs_debug("Entering, page->index = 0x%lx, cb_size = 0x%x, nr_pages = %i.",
 			index, cb_size, nr_pages);
 	/*
@@ -516,7 +518,8 @@ int ntfs_read_compressed_block(struct folio *folio)
 	 */
 	if (ni->type != AT_DATA || ni->name_len) {
 		unlock_page(page);
-		return -EIO;
+		err = -EIO;
+		goto trace_out;
 	}
 
 	pages = kmalloc_objs(struct page *, nr_pages, GFP_NOFS);
@@ -527,7 +530,8 @@ int ntfs_read_compressed_block(struct folio *folio)
 		kfree(completed_pages);
 		unlock_page(page);
 		ntfs_error(vol->sb, "Failed to allocate internal buffers.");
-		return -ENOMEM;
+		err = -ENOMEM;
+		goto trace_out;
 	}
 
 	/*
@@ -555,7 +559,8 @@ int ntfs_read_compressed_block(struct folio *folio)
 		ntfs_debug("Compressed read outside i_size - truncated?");
 		SetPageUptodate(page);
 		unlock_page(page);
-		return 0;
+		err = 0;
+		goto trace_out;
 	}
 	if (nr_pages < max_page)
 		max_page = nr_pages;
@@ -832,12 +837,15 @@ int ntfs_read_compressed_block(struct folio *folio)
 	kfree(completed_pages);
 
 	/* If we have completed the requested page, we return success. */
-	if (likely(xpage_done))
-		return 0;
+	if (likely(xpage_done)) {
+		err = 0;
+		goto trace_out;
+	}
 
 	ntfs_debug("Failed. Returning error code %s.", err == -EOVERFLOW ?
 			"EOVERFLOW" : (!err ? "EIO" : "unknown error"));
-	return err < 0 ? err : -EIO;
+	err = err < 0 ? err : -EIO;
+	goto trace_out;
 
 map_rl_err:
 	ntfs_error(vol->sb, "ntfs_map_runlist() failed. Cannot read compression block.");
@@ -864,7 +872,10 @@ int ntfs_read_compressed_block(struct folio *folio)
 	}
 	kfree(pages);
 	kfree(completed_pages);
-	return -EIO;
+	err = -EIO;
+trace_out:
+	trace_ntfs_compress_read_exit(ni, err);
+	return err;
 }
 
 /*
@@ -1324,6 +1335,7 @@ static int ntfs_write_cb(struct ntfs_inode *ni, loff_t pos, struct page **pages,
 	char *outbuf = ws->outbuf, *pbuf;
 	u32 compsz, p, insz = ni->itype.compressed.block_size;
 	s32 rounded, bio_size;
+	u32 stored_size = 0;
 	int sz;
 	unsigned int bsz;
 	bool fail = false, allzeroes;
@@ -1406,6 +1418,7 @@ static int ntfs_write_cb(struct ntfs_inode *ni, loff_t pos, struct page **pages,
 		bio_size = insz;
 	}
 
+	stored_size = bio_size;
 	new_length = ntfs_bytes_to_cluster(vol, round_up(bio_size, vol->cluster_size));
 
 	rlc = ntfs_cluster_alloc(vol, new_vcn, new_length, -1, DATA_ZONE,
@@ -1469,6 +1482,7 @@ static int ntfs_write_cb(struct ntfs_inode *ni, loff_t pos, struct page **pages,
 	NInoSetFileNameDirty(ni);
 	mark_mft_record_dirty(ni);
 
+	trace_ntfs_compress_write_block(ni, pos, insz, stored_size, err);
 	return err;
 }
 
@@ -1485,22 +1499,26 @@ int ntfs_compress_write(struct ntfs_inode *ni, loff_t pos, size_t count,
 	size_t written = 0;
 	struct address_space *mapping = VFS_I(ni)->i_mapping;
 
+	trace_ntfs_compress_write_enter(ni, pos, count);
 	pages_per_cb = DIV_ROUND_UP(offset_in_page(pos & ~(cb_size - 1)) +
 			cb_size, PAGE_SIZE);
 
 	pages = kmalloc_objs(struct page *, pages_per_cb, GFP_NOFS);
-	if (!pages)
-		return -ENOMEM;
+	if (!pages) {
+		err = -ENOMEM;
+		goto trace_out;
+	}
 	ctx = kvzalloc_obj(*ctx, GFP_NOFS);
 	if (!ctx) {
 		kfree(pages);
-		return -ENOMEM;
+		err = -ENOMEM;
+		goto trace_out;
 	}
 	err = ntfs_compress_workspace_init(ni, &ws);
 	if (err) {
 		kvfree(ctx);
 		kfree(pages);
-		return err;
+		goto trace_out;
 	}
 
 	while (count) {
@@ -1613,7 +1631,10 @@ int ntfs_compress_write(struct ntfs_inode *ni, loff_t pos, size_t count,
 	if (err < 0)
 		written = err;
 
-	return written;
+	err = written;
+trace_out:
+	trace_ntfs_compress_write_exit(ni, err);
+	return err;
 }
 
 const struct ntfs_codec_ops ntfs_lznt1_codec_ops = {
diff --git a/fs/ntfs/ntfs_trace.h b/fs/ntfs/ntfs_trace.h
index 7efba9b4c8c6..27aafc193a17 100644
--- a/fs/ntfs/ntfs_trace.h
+++ b/fs/ntfs/ntfs_trace.h
@@ -199,6 +199,16 @@ DEFINE_EVENT(ntfs_inode_result_class, ntfs_cluster_free_exit,
 	TP_ARGS(ni, ret)
 );
 
+DEFINE_EVENT(ntfs_inode_result_class, ntfs_compress_read_exit,
+	TP_PROTO(struct ntfs_inode *ni, s64 ret),
+	TP_ARGS(ni, ret)
+);
+
+DEFINE_EVENT(ntfs_inode_result_class, ntfs_compress_write_exit,
+	TP_PROTO(struct ntfs_inode *ni, s64 ret),
+	TP_ARGS(ni, ret)
+);
+
 TRACE_EVENT(ntfs_cluster_free_run,
 	TP_PROTO(struct ntfs_volume *vol, const struct runlist_element *rl,
 		 int error),
@@ -1181,6 +1191,99 @@ TRACE_EVENT(ntfs_index_reparent,
 				  __get_dynamic_array_len(name)))
 );
 
+TRACE_EVENT(ntfs_compress_read_enter,
+	TP_PROTO(struct ntfs_inode *ni, struct folio *folio),
+	TP_ARGS(ni, folio),
+	TP_STRUCT__entry(
+		__field(u64, ino)
+		__field(loff_t, pos)
+		__field(size_t, length)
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
+		__entry->pos = folio_pos(folio);
+		__entry->length = folio_size(folio);
+	),
+	TP_printk("dev %d:%d ino 0x%llx attr_type 0x%x name %s pos %lld length %zu",
+		  MAJOR(__entry->dev), MINOR(__entry->dev), __entry->ino,
+		  __entry->attr_type,
+		  __print_hex_str(__get_dynamic_array(name),
+				  __get_dynamic_array_len(name)),
+		  __entry->pos, __entry->length)
+);
+
+TRACE_EVENT(ntfs_compress_write_enter,
+	TP_PROTO(struct ntfs_inode *ni, loff_t pos, size_t length),
+	TP_ARGS(ni, pos, length),
+	TP_STRUCT__entry(
+		__field(u64, ino)
+		__field(loff_t, pos)
+		__field(size_t, length)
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
+		__entry->pos = pos;
+		__entry->length = length;
+	),
+	TP_printk("dev %d:%d ino 0x%llx attr_type 0x%x name %s pos %lld length %zu",
+		  MAJOR(__entry->dev), MINOR(__entry->dev), __entry->ino,
+		  __entry->attr_type,
+		  __print_hex_str(__get_dynamic_array(name),
+				  __get_dynamic_array_len(name)),
+		  __entry->pos, __entry->length)
+);
+
+TRACE_EVENT(ntfs_compress_write_block,
+	TP_PROTO(struct ntfs_inode *ni, loff_t pos, u32 uncompressed_size,
+		 u32 stored_size, int error),
+	TP_ARGS(ni, pos, uncompressed_size, stored_size, error),
+	TP_STRUCT__entry(
+		__field(u64, ino)
+		__field(loff_t, pos)
+		__field(dev_t, dev)
+		__field(u32, attr_type)
+		__dynamic_array(u8, name, ni->name_len * sizeof(__le16))
+		__field(u32, uncompressed_size)
+		__field(u32, stored_size)
+		__field(int, error)
+	),
+	TP_fast_assign(
+		__entry->dev = ni->vol->sb->s_dev;
+		__entry->ino = ni->mft_no;
+		__entry->attr_type = le32_to_cpu(ni->type);
+		if (ni->name_len)
+			memcpy(__get_dynamic_array(name), ni->name,
+			       ni->name_len * sizeof(__le16));
+		__entry->pos = pos & ~((loff_t)uncompressed_size - 1);
+		__entry->uncompressed_size = uncompressed_size;
+		__entry->stored_size = stored_size;
+		__entry->error = error;
+	),
+	TP_printk("dev %d:%d ino 0x%llx attr_type 0x%x name %s pos %lld uncompressed_size %u stored_size %u error %d",
+		  MAJOR(__entry->dev), MINOR(__entry->dev), __entry->ino,
+		  __entry->attr_type,
+		  __print_hex_str(__get_dynamic_array(name),
+				  __get_dynamic_array_len(name)),
+		  __entry->pos, __entry->uncompressed_size, __entry->stored_size,
+		 __entry->error)
+);
+
 #endif /* _NTFS_TRACE_H */
 
 #undef TRACE_INCLUDE_PATH

