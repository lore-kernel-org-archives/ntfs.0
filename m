Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797846819;
	b=WyETgLJRuNqqxd+QVHIYv9VhMKlgORHDGJHCpXaG6E02wJlSTymlrTCTSNOcRM0XGJP9
	 HF+G0ADiw8F1Z4O1gUUx6eddCgfPxGb4yFzDX229o7RDuoUhdYgkafMNf2Q3aP3GdBNDd
	 MjqIWcNm/WQuP6p/NVk0D/KoBUkDdvR1Pp40SlNfDA6NcVcJmcwxc4NKmA7PnH9sGpniU
	 +6hg4SitHDcJTL0M3MbJ+sufX/GJ1+VOICRnHtEihZGGsRykG8865D9u+zPyIvx9EizOM
	 DtQD/QviH0STpXNtU9/hwovCioZyIHeXsQOhkQga28RRJq8MXikCQ8skqO5Ud5cgSLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797846819;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=1Yeq8/wMJeYbSH8ZCA0h3uRg9uc1sJ4vGuMLC9ydMxc=;
	b=M9J9gMdsXhGoe/oqz2kB/uWNH0N7tiREVHqAktX68+kjomICz+I9/DOD9wLNLnfY/u9l
	 WZBBUcs9A3rdonZjGBSw66b4d5OwTz7/FZpOvyB7AbMxafQ/6xJ0bZ3m7/g9Q1jiP4Y63
	 nwLjCmeksvF+RG78uSWG04yTgBzRniYZAjIAvgvP++9dpuatepT0rbKjMD2wo/zz5fk90
	 /cQbhgCO0be+jAHEZkaShNfhAKwl71K9WkbtnDBz8XPALka9PAIFdEeQhzWosSDifvAsl
	 fVRBwDU3jjZP4iuljY6WOvF//jcPV9hMuMIoAfc6GUUEV4OyFCh33JCDA3aTRRDir0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=VJrRpPco;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A747606A339
	for <ntfs@lists.linux.dev>; Mon, 21 Dec 2026 09:53:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A747606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=VJrRpPco
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=1Y
	eq8/wMJeYbSH8ZCA0h3uRg9uc1sJ4vGuMLC9ydMxc=; b=VJrRpPcoeu7HJqdq0y
	TEXLkGa14BFjU1dBppTn0NnJPuS3SVNVkmAnc9yeN29eMmnkpcv5v6NGDdxQthzT
	wqY3fklZSKUeRvqMDba8LNz4LnF1t2LR/S/oM1u6m+1iWgoF+mV46FUUVMKX1v9S
	4yzyPIqLCf3nF8zzMbC9w09dM=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wAnBRER9yhrHMUHQQ--.38103S5;
	Mon, 21 Dec 2026 17:53:25 +0800 (CST)
From: Dandan Wu <dand_wu@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin12138@163.com
Cc: ntfs@lists.linux.dev,
	dand_wu@163.com,
	Dandan Wu <wudandan@kylinos.cn>,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v4 11/16] ntfs: trace LZNT1 compressed reads and writes
Date: Mon, 21 Dec 2026 17:52:02 +0800
Message-Id: <20261221095207.2997647-12-dand_wu@163.com>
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
X-CM-TRANSID:_____wAnBRER9yhrHMUHQQ--.38103S5
X-Coremail-Antispam: 1Uf129KBjvJXoW3tryfZw4kAryUZw4UKr4DArb_yoWkXF4xpF
	y7Cas5Cws7JrnFyws7tws09w43uaykCFWUKry7W3sxA3Zaqrn7Kr1UKry09r95tr9Yywna
	qF4DCr95G3W5Xr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zRQAwfUUUUU=
X-CM-SenderInfo: xgdqvslzx6il2tof0z/xtbC6RXnf2so9xXY8AAA3t

From: Dandan Wu <wudandan@kylinos.cn>

Add LZNT1 read/write entry and exit events, plus block write results.
Record uncompressed and padded stored sizes to distinguish sparse,
compressed and incompressible blocks.

Co-developed-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Dandan Wu <wudandan@kylinos.cn>
---
 fs/ntfs/compress.c   |  45 +++++++++++----
 fs/ntfs/ntfs_trace.h | 127 +++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 160 insertions(+), 12 deletions(-)

diff --git a/fs/ntfs/compress.c b/fs/ntfs/compress.c
index 688d13239a8f..fa57f1370997 100644
--- a/fs/ntfs/compress.c
+++ b/fs/ntfs/compress.c
@@ -24,12 +24,13 @@
 #include "ntfs_codec.h"
 #include "inode.h"
 #include "debug.h"
 #include "ntfs.h"
 #include "lcnalloc.h"
 #include "mft.h"
+#include "ntfs_trace.h"
 
 /*
  * Constants used in the compression code
  */
 enum {
 	/* Token types and access mask. */
@@ -512,32 +513,35 @@ int ntfs_read_compressed_block(struct folio *folio)
 	int cb_max_page, err = 0;
 	struct page **pages;
 	int *completed_pages;
 	unsigned char xpage_done = 0;
 	struct page *lpage;
 
+	trace_ntfs_compress_read_enter(ni, folio);
 	ntfs_debug("Entering, page->index = 0x%lx, cb_size = 0x%x, nr_pages = %i.",
 			index, cb_size, nr_pages);
 	/*
 	 * Bad things happen if we get here for anything that is not an
 	 * unnamed $DATA attribute.
 	 */
 	if (ni->type != AT_DATA || ni->name_len) {
 		unlock_page(page);
-		return -EIO;
+		err = -EIO;
+		goto trace_out;
 	}
 
 	pages = kmalloc_objs(struct page *, nr_pages, GFP_NOFS);
 	completed_pages = kmalloc_objs(int, nr_pages + 1, GFP_NOFS);
 
 	if (unlikely(!pages || !completed_pages)) {
 		kfree(pages);
 		kfree(completed_pages);
 		unlock_page(page);
 		ntfs_error(vol->sb, "Failed to allocate internal buffers.");
-		return -ENOMEM;
+		err = -ENOMEM;
+		goto trace_out;
 	}
 
 	/*
 	 * We have already been given one page, this is the one we must do.
 	 * Once again, the alignment guarantees keep it simple.
 	 */
@@ -559,13 +563,14 @@ int ntfs_read_compressed_block(struct folio *folio)
 		kfree(pages);
 		kfree(completed_pages);
 		zero_user_segments(page, 0, PAGE_SIZE, 0, 0);
 		ntfs_debug("Compressed read outside i_size - truncated?");
 		SetPageUptodate(page);
 		unlock_page(page);
-		return 0;
+		err = 0;
+		goto trace_out;
 	}
 	if (nr_pages < max_page)
 		max_page = nr_pages;
 
 	for (i = 0; i < max_page; i++, offset++) {
 		if (i != xpage)
@@ -852,18 +857,21 @@ int ntfs_read_compressed_block(struct folio *folio)
 
 	/* We no longer need the list of pages. */
 	kfree(pages);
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
 	goto err_out;
 
 rl_err:
@@ -884,13 +892,16 @@ int ntfs_read_compressed_block(struct folio *folio)
 			if (i != xpage)
 				put_page(page);
 		}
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
  * Match length at or above which ntfs_best_match() will stop searching for
  * longer matches.
  */
@@ -1344,12 +1355,13 @@ static int ntfs_write_cb(struct ntfs_inode *ni, loff_t pos, struct page **pages,
 		struct compress_context *ctx, struct ntfs_compress_workspace *ws)
 {
 	struct ntfs_volume *vol = ni->vol;
 	char *outbuf = ws->outbuf, *pbuf;
 	u32 compsz, p, insz = ni->itype.compressed.block_size;
 	s32 rounded, bio_size;
+	u32 stored_size = 0;
 	int sz;
 	unsigned int bsz;
 	bool fail = false, allzeroes;
 	/* a single compressed zero */
 	static char onezero[] = {0x01, 0xb0, 0x00, 0x00};
 	/* a couple of compressed zeroes */
@@ -1426,12 +1438,13 @@ static int ntfs_write_cb(struct ntfs_inode *ni, loff_t pos, struct page **pages,
 		goto out;
 	} else {
 		ntfs_copy_cb(pages, pages_per_cb, page_offset, ws, insz);
 		bio_size = insz;
 	}
 
+	stored_size = bio_size;
 	new_length = ntfs_bytes_to_cluster(vol, round_up(bio_size, vol->cluster_size));
 
 	rlc = ntfs_cluster_alloc(vol, new_vcn, new_length, -1, DATA_ZONE,
 			false, true, true);
 	if (IS_ERR(rlc)) {
 		err = PTR_ERR(rlc);
@@ -1489,12 +1502,13 @@ static int ntfs_write_cb(struct ntfs_inode *ni, loff_t pos, struct page **pages,
 		ntfs_error(vol->sb, "Failed to free hot clusters.");
 	kvfree(rlc);
 out:
 	NInoSetFileNameDirty(ni);
 	mark_mft_record_dirty(ni);
 
+	trace_ntfs_compress_write_block(ni, pos, insz, stored_size, err);
 	return err;
 }
 
 int ntfs_compress_write(struct ntfs_inode *ni, loff_t pos, size_t count,
 		struct iov_iter *from)
 {
@@ -1505,28 +1519,32 @@ int ntfs_compress_write(struct ntfs_inode *ni, loff_t pos, size_t count,
 	int pages_per_cb;
 	int cb_size = ni->itype.compressed.block_size, cb_off, err = 0;
 	int i, ip;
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
 		pgoff_t index;
 		size_t copied, bytes;
 		unsigned int page_offset;
@@ -1633,13 +1651,16 @@ int ntfs_compress_write(struct ntfs_inode *ni, loff_t pos, size_t count,
 	ntfs_compress_workspace_free(&ws);
 	kvfree(ctx);
 	kfree(pages);
 	if (err < 0)
 		written = err;
 
-	return written;
+	err = written;
+trace_out:
+	trace_ntfs_compress_write_exit(ni, err);
+	return err;
 }
 
 const struct ntfs_codec_ops ntfs_lznt1_codec_ops = {
 	.id = NTFS_CODEC_LZNT1,
 	.name = "lznt1",
 	.decompress_pages = ntfs_decompress,
diff --git a/fs/ntfs/ntfs_trace.h b/fs/ntfs/ntfs_trace.h
index e77f9cf97c75..79fb552886ca 100644
--- a/fs/ntfs/ntfs_trace.h
+++ b/fs/ntfs/ntfs_trace.h
@@ -1122,12 +1122,139 @@ TRACE_EVENT(ntfs_index_reparent,
 	TP_printk("dev %d:%d ino 0x%llx name %s",
 		  MAJOR(__entry->dev), MINOR(__entry->dev), __entry->ino,
 		  __print_hex_str(__get_dynamic_array(name),
 				  __get_dynamic_array_len(name)))
 );
 
+DEFINE_EVENT(ntfs_inode_error_class, ntfs_compress_read_exit,
+	TP_PROTO(struct ntfs_inode *ni, int error),
+	TP_ARGS(ni, error)
+);
+
+TRACE_EVENT(ntfs_compress_write_exit,
+	TP_PROTO(struct ntfs_inode *ni, s64 ret),
+	TP_ARGS(ni, ret),
+	TP_STRUCT__entry(
+		__field(u64, ino)
+		__field(s64, written)
+		__field(dev_t, dev)
+		__field(u32, attr_type)
+		__dynamic_array(u8, name, ni->name_len * sizeof(__le16))
+		__field(int, error)
+	),
+	TP_fast_assign(
+		__entry->dev = ni->vol->sb->s_dev;
+		__entry->ino = ni->mft_no;
+		__entry->attr_type = le32_to_cpu(ni->type);
+		if (ni->name_len)
+			memcpy(__get_dynamic_array(name), ni->name,
+			       ni->name_len * sizeof(__le16));
+		__entry->written = ret < 0 ? 0 : ret;
+		__entry->error = ret < 0 ? ret : 0;
+	),
+	TP_printk("dev %d:%d ino 0x%llx attr_type 0x%x name %s written %lld error %d",
+		  MAJOR(__entry->dev), MINOR(__entry->dev), __entry->ino,
+		  __entry->attr_type,
+		  __print_hex_str(__get_dynamic_array(name),
+				  __get_dynamic_array_len(name)), __entry->written,
+		  __entry->error)
+);
+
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
 #define TRACE_INCLUDE_PATH .
 #undef TRACE_INCLUDE_FILE
 #define TRACE_INCLUDE_FILE ntfs_trace

