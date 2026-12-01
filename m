Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796113737;
	b=g+Jw280ZfRoffAVOGUCodaESCUuFXPs7laIihggngvAwTthb5OaeQzA+R4Spu4dB/Z1G
	 2AfMS1vLOisWELbjLdiV3mHQ7GzxBXOLRvT7i4wqxlrHbz7Ovi6muNDJJqZMErH/PYlH9
	 ZEZxCseIwQS1VGD0RcBfBrZ6g7VlxgjFfrFQc+Hg3gLseyEA5n16wYXszAsOigPvO/1zS
	 fyGtIvmoAnpq3gj4N4yCchdXR8kqxC8cDHWXQ/ETnyMcFV9gFZglhjwvQM9Wu/orFSEO9
	 GciWZN4waIVIKe5cCLkWnvTyP5CUNV+8gmKuMDwG9vi7miKsVFa3Eei153bsQdTFzig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113737;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=zoM6xEkolRDN2GbYJeuwbP4yplMowxvuLxNt3K90ZD0=;
	b=WmsuY+xClmnNTahezXtIOHyS4zKUkK3ZRiFvB5S4jRDVtYyv7zGRm8BvD7ZQ9c+5o6/z
	 UmWq1HwuZZvY8yuiBbeECjdwfFjCwiUUC033goD09VIvk5PzhMjvB43H/4Nc1pzdeYHi9
	 uEngkbnOEh7itilbOSU9fu5BqGfobizCk5WCNN/M0qWP5gKxuRA/4Ul+EIf1PRe6CUWq9
	 0s3lGqHZhtZu4tceE/scqyvhv5yQXaZdr78l6Yyg+87WWzdK5jk5sYz5NLXADSAIYRQ2R
	 UsU5fkoF1LnAn0pGF70W/L4enwqQK0KhQshElEn3AZS5BWYV7B6ydeM5C2n8EC5hHOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=mu0asEjd;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB138606A325
	for <ntfs@lists.linux.dev>; Tue,  1 Dec 2026 08:28:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB138606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=mu0asEjd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=zo
	M6xEkolRDN2GbYJeuwbP4yplMowxvuLxNt3K90ZD0=; b=mu0asEjdltN+4Qw3w0
	BX9Yhgo+By67XCuwvHfGAr00I6BDV7ipZRSnYxyqZNMWsDs2HeGyyXWWzt59vjCv
	vmvZHS6RxNfGFvmg+jAZM8sl4JmZQ81MZ0Hi+CgPb1guzO6GNj+hsbufL5GA0bQD
	K9SMEk0c2UnAYkH2FEr+jdOWQ=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD336owhQ5rlKDwLg--.51742S7;
	Tue, 01 Dec 2026 16:28:37 +0800 (CST)
From: Dandan Wu <dand_wu@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin12138@163.com
Cc: ntfs@lists.linux.dev,
	Dandan Wu <wudandan@kylinos.cn>,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v1 13/18] ntfs: trace LZNT1 compressed reads and writes
Date: Tue,  1 Dec 2026 16:27:19 +0800
Message-Id: <20261201082724.1167008-14-dand_wu@163.com>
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
X-CM-TRANSID:_____wD336owhQ5rlKDwLg--.51742S7
X-Coremail-Antispam: 1Uf129KBjvJXoW3AF1DWFyrCryfuFWkJw1kKrg_yoWfAry3pa
	9rCas5Cw48XrnrKws7tws09w43uFWxGFWUKry7W3say3Z3trn7KryUKFyFgrWrtr95Awna
	qF4DCrWrW3W5Xw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0z_rWr_UUUUU=
X-CM-SenderInfo: xgdqvslzx6il2tof0z/xtbC6hXMZGsOhTVrOgAA3T

From: Dandan Wu <wudandan@kylinos.cn>

Trace LZNT1 read/write requests and results to expose I/O that bypasses
normal iomap data paths. Record block-write results with uncompressed
and padded stored sizes to distinguish sparse, compressed and
incompressible blocks. Save the request range and stored length before
loops advance positions or consume the bio byte counter.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Dandan Wu <wudandan@kylinos.cn>
---
 fs/ntfs/compress.c   | 50 +++++++++++++++++++-------
 fs/ntfs/ntfs_trace.h | 84 ++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 122 insertions(+), 12 deletions(-)

diff --git a/fs/ntfs/compress.c b/fs/ntfs/compress.c
index c7c520d31c53..10fe07b1ab17 100644
--- a/fs/ntfs/compress.c
+++ b/fs/ntfs/compress.c
@@ -27,6 +27,7 @@
 #include "ntfs.h"
 #include "lcnalloc.h"
 #include "mft.h"
+#include "ntfs_trace.h"
 
 /*
  * Constants used in the compression code
@@ -469,6 +470,8 @@ int ntfs_read_compressed_block(struct folio *folio)
 {
 	struct page *page = &folio->page;
 	loff_t i_size;
+	loff_t request_pos = folio_pos(folio);
+	size_t request_size = folio_size(folio);
 	s64 initialized_size;
 	struct address_space *mapping = folio->mapping;
 	struct ntfs_inode *ni = NTFS_I(mapping->host);
@@ -508,6 +511,7 @@ int ntfs_read_compressed_block(struct folio *folio)
 	unsigned char xpage_done = 0;
 	struct page *lpage;
 
+	trace_ntfs_compress_read_enter(ni, request_pos, request_size, 0);
 	ntfs_debug("Entering, page->index = 0x%lx, cb_size = 0x%x, nr_pages = %i.",
 			index, cb_size, nr_pages);
 	/*
@@ -516,7 +520,8 @@ int ntfs_read_compressed_block(struct folio *folio)
 	 */
 	if (ni->type != AT_DATA || ni->name_len) {
 		unlock_page(page);
-		return -EIO;
+		err = -EIO;
+		goto trace_out;
 	}
 
 	pages = kmalloc_objs(struct page *, nr_pages, GFP_NOFS);
@@ -527,7 +532,8 @@ int ntfs_read_compressed_block(struct folio *folio)
 		kfree(completed_pages);
 		unlock_page(page);
 		ntfs_error(vol->sb, "Failed to allocate internal buffers.");
-		return -ENOMEM;
+		err = -ENOMEM;
+		goto trace_out;
 	}
 
 	/*
@@ -555,7 +561,8 @@ int ntfs_read_compressed_block(struct folio *folio)
 		ntfs_debug("Compressed read outside i_size - truncated?");
 		SetPageUptodate(page);
 		unlock_page(page);
-		return 0;
+		err = 0;
+		goto trace_out;
 	}
 	if (nr_pages < max_page)
 		max_page = nr_pages;
@@ -832,12 +839,15 @@ int ntfs_read_compressed_block(struct folio *folio)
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
@@ -864,7 +874,10 @@ int ntfs_read_compressed_block(struct folio *folio)
 	}
 	kfree(pages);
 	kfree(completed_pages);
-	return -EIO;
+	err = -EIO;
+trace_out:
+	trace_ntfs_compress_read_exit(ni, request_pos, request_size, err);
+	return err;
 }
 
 /*
@@ -1324,6 +1337,7 @@ static int ntfs_write_cb(struct ntfs_inode *ni, loff_t pos, struct page **pages,
 	char *outbuf = ws->outbuf, *pbuf;
 	u32 compsz, p, insz = ni->itype.compressed.block_size;
 	s32 rounded, bio_size;
+	u32 stored_size = 0;
 	int sz;
 	unsigned int bsz;
 	bool fail = false, allzeroes;
@@ -1406,6 +1420,7 @@ static int ntfs_write_cb(struct ntfs_inode *ni, loff_t pos, struct page **pages,
 		bio_size = insz;
 	}
 
+	stored_size = bio_size;
 	new_length = ntfs_bytes_to_cluster(vol, round_up(bio_size, vol->cluster_size));
 
 	rlc = ntfs_cluster_alloc(vol, new_vcn, new_length, -1, DATA_ZONE,
@@ -1469,6 +1484,8 @@ static int ntfs_write_cb(struct ntfs_inode *ni, loff_t pos, struct page **pages,
 	NInoSetFileNameDirty(ni);
 	mark_mft_record_dirty(ni);
 
+	trace_ntfs_compress_write_block(ni, pos & ~((loff_t)insz - 1),
+					insz, stored_size, err);
 	return err;
 }
 
@@ -1483,24 +1500,30 @@ int ntfs_compress_write(struct ntfs_inode *ni, loff_t pos, size_t count,
 	int cb_size = ni->itype.compressed.block_size, cb_off, err = 0;
 	int i, ip;
 	size_t written = 0;
+	loff_t request_pos = pos;
+	size_t request_size = count;
 	struct address_space *mapping = VFS_I(ni)->i_mapping;
 
+	trace_ntfs_compress_write_enter(ni, request_pos, request_size, 0);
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
@@ -1613,7 +1636,10 @@ int ntfs_compress_write(struct ntfs_inode *ni, loff_t pos, size_t count,
 	if (err < 0)
 		written = err;
 
-	return written;
+	err = written;
+trace_out:
+	trace_ntfs_compress_write_exit(ni, request_pos, request_size, err);
+	return err;
 }
 
 const struct ntfs_codec_ops ntfs_lznt1_codec_ops = {
diff --git a/fs/ntfs/ntfs_trace.h b/fs/ntfs/ntfs_trace.h
index f60617c5f0b4..1eae51f37450 100644
--- a/fs/ntfs/ntfs_trace.h
+++ b/fs/ntfs/ntfs_trace.h
@@ -1299,6 +1299,90 @@ DEFINE_EVENT(ntfs_index_split_class, name, \
 DEFINE_NTFS_INDEX_SPLIT_EVENT(ntfs_index_split);
 DEFINE_NTFS_INDEX_SPLIT_EVENT(ntfs_index_reparent);
 
+DECLARE_EVENT_CLASS(ntfs_compress_io_class,
+	TP_PROTO(struct ntfs_inode *ni, loff_t pos, size_t length, s64 ret),
+	TP_ARGS(ni, pos, length, ret),
+	TP_STRUCT__entry(
+		__field(dev_t, dev)
+		__field(u64, ino)
+		__field(u32, attr_type)
+		__dynamic_array(u8, name, ni->name_len * sizeof(__le16))
+		__field(loff_t, pos)
+		__field(size_t, length)
+		__field(s64, ret)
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
+		__entry->ret = ret;
+	),
+	TP_printk("dev %d:%d ino 0x%llx attr_type 0x%x name %s pos %lld length %zu ret %lld",
+		  MAJOR(__entry->dev), MINOR(__entry->dev), __entry->ino,
+		  __entry->attr_type,
+		  __print_hex_str(__get_dynamic_array(name),
+				  __get_dynamic_array_len(name)),
+		  __entry->pos, __entry->length, __entry->ret)
+);
+
+#define DEFINE_NTFS_COMPRESS_IO_EVENT(name) \
+DEFINE_EVENT(ntfs_compress_io_class, name, \
+	TP_PROTO(struct ntfs_inode *ni, loff_t pos, size_t length, s64 ret), \
+	TP_ARGS(ni, pos, length, ret))
+
+DEFINE_NTFS_COMPRESS_IO_EVENT(ntfs_compress_read_enter);
+DEFINE_NTFS_COMPRESS_IO_EVENT(ntfs_compress_read_exit);
+DEFINE_NTFS_COMPRESS_IO_EVENT(ntfs_compress_write_enter);
+DEFINE_NTFS_COMPRESS_IO_EVENT(ntfs_compress_write_exit);
+
+DECLARE_EVENT_CLASS(ntfs_compress_block_class,
+	TP_PROTO(struct ntfs_inode *ni, loff_t pos, u32 uncompressed_size,
+		 u32 stored_size, int error),
+	TP_ARGS(ni, pos, uncompressed_size, stored_size, error),
+	TP_STRUCT__entry(
+		__field(dev_t, dev)
+		__field(u64, ino)
+		__field(u32, attr_type)
+		__dynamic_array(u8, name, ni->name_len * sizeof(__le16))
+		__field(loff_t, pos)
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
+		__entry->pos = pos;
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
+#define DEFINE_NTFS_COMPRESS_BLOCK_EVENT(name) \
+DEFINE_EVENT(ntfs_compress_block_class, name, \
+	TP_PROTO(struct ntfs_inode *ni, loff_t pos, u32 uncompressed_size, \
+		 u32 stored_size, int error), \
+	TP_ARGS(ni, pos, uncompressed_size, stored_size, error))
+
+DEFINE_NTFS_COMPRESS_BLOCK_EVENT(ntfs_compress_write_block);
+
 #endif /* _NTFS_TRACE_H */
 
 #undef TRACE_INCLUDE_PATH

