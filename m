Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796113678;
	b=y4lj2D/3NYkWSFTSQPwoPm/XjLxcZSes2Z0aaT4Un0G3F+QuJ7aqZapJW6MBlYXW6A72
	 DgqAr+R+NAoBpQdYP4SGHg8AbN8QjZsxmpmiaA540sJDLW9uv8yANhAwSK7ADMgcQ1mNX
	 rWkBJCG9xNLu1/gg3nBMQW1EOBdImyqaEkhJdTCB3FJa1e8F++6kxlf00QjwRZparq11K
	 0smfg456J37TTqLLExm/3HNuczdIgA6Eivhk/BTQqjwR4itHcSvn9Yru1GRaEmkGdRgae
	 05sn1v8Fqy+bmXGa+wT+U5f8pJfkZa+JHb0h5yajxK5ntnLc1SISHdfM+IGHPmeQW9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113678;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=sQFU81d9ZQHmqiagvUboV5iAhdj+PVzGr7ZHKaiwny4=;
	b=H3jic51MEBX+3bi4zx9raXjepjEYredu2xa5O8f92CE7RCvNcV991Tq49FH7UYae5gNp
	 5Zc3VHMSYJ4xZja5cvOrx6A82amKCFRcUxH+CZSmRsMOc/CeaZVow4ny0qapDVYGRUQzz
	 o3zLcChTDdhU8aSWRjrYe62mbbm9VjnNA8gaq1m62Pg7+Ri4YdY7CJklg1KIr/v1OUemc
	 UVjsRt5f4oQsenNCUcNE1OG3MgCxYfOdcwLcsNYRn8IiwZsKZ9RW6SrRNAhc3BthN6C/c
	 XWCMVtQ8esfzCFDQIyytcGZciWGJOCE/gj5aXX4teOkafVeULBg+7hgwOn+I/Ho/3Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ia5FW6Da;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E7BE606A325
	for <ntfs@lists.linux.dev>; Tue,  1 Dec 2026 08:27:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E7BE606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ia5FW6Da
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=sQ
	FU81d9ZQHmqiagvUboV5iAhdj+PVzGr7ZHKaiwny4=; b=ia5FW6DaCBIKz8SsQT
	4x8lqwYYjAS+wq9uk6eEU+SPN2dIujubVbNeZGWRNq8lpp+IDEUAHnlYEz29BKfn
	/B9JUI8j3rh/Jq5VRu37/J4/LA6BcumkGisaDsagTqNLbwpYBI6d1vbhGQXAAlMf
	7H3MBCATOAiajRbzqqLeyRKoI=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wCnljjuhA5rNgf+Lg--.40832S4;
	Tue, 01 Dec 2026 16:27:29 +0800 (CST)
From: Dandan Wu <dand_wu@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin12138@163.com
Cc: ntfs@lists.linux.dev,
	Dandan Wu <wudandan@kylinos.cn>,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v1 02/18] ntfs: trace iomap mappings and writeback
Date: Tue,  1 Dec 2026 16:27:08 +0800
Message-Id: <20261201082724.1167008-3-dand_wu@163.com>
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
X-CM-TRANSID:_____wCnljjuhA5rNgf+Lg--.40832S4
X-Coremail-Antispam: 1Uf129KBjvJXoW3tr4ftFy5AF17Zry8ZFyUGFg_yoWkAw4UpF
	yv9as8Ga1fJry7Wws7tFWYvr4Fv3WkKrW8Jry5W3sxA3Wxtr17KFW8KFyFvrn5t3sxAw1x
	KFs09rWkGw15ZF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zReMKAUUUUU=
X-CM-SenderInfo: xgdqvslzx6il2tof0z/xtbC6hG7U2sOhPFdOgAA3k

From: Dandan Wu <wudandan@kylinos.cn>

Add stream-aware iomap results for reads, buffered/direct/mmap writes
and writeback, plus writepages entry/exit events. This relates mapping
and writeback activity to the originating NTFS attribute.

Capture ranges, mapping types and errors without reading mapping outputs
on failure. The writepages exit reports submission, not I/O completion.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Dandan Wu <wudandan@kylinos.cn>
---
 fs/ntfs/aops.c       |  17 +++++--
 fs/ntfs/iomap.c      |  50 +++++++++++++-----
 fs/ntfs/ntfs_trace.c |   3 ++
 fs/ntfs/ntfs_trace.h | 118 +++++++++++++++++++++++++++++++++++++++++++
 4 files changed, 170 insertions(+), 18 deletions(-)

diff --git a/fs/ntfs/aops.c b/fs/ntfs/aops.c
index d0d1a8402bc4..b4f77e26c2cc 100644
--- a/fs/ntfs/aops.c
+++ b/fs/ntfs/aops.c
@@ -15,6 +15,7 @@
 #include "ntfs.h"
 #include "debug.h"
 #include "iomap.h"
+#include "ntfs_trace.h"
 
 static void ntfs_iomap_read_end_io(struct bio *bio)
 {
@@ -262,13 +263,16 @@ static int ntfs_writepages(struct address_space *mapping,
 		.ops		= &ntfs_writeback_ops,
 	};
 	bool need_iput = false;
-	int ret;
+	int ret = 0;
 
-	if (NVolShutdown(ni->vol))
-		return -EIO;
+	trace_ntfs_writepages_enter(ni, wbc, 0);
+	if (NVolShutdown(ni->vol)) {
+		ret = -EIO;
+		goto out;
+	}
 
 	if (!NInoNonResident(ni))
-		return 0;
+		goto out;
 
 	/*
 	 * EFS-encrypted files are not supported.
@@ -276,7 +280,8 @@ static int ntfs_writepages(struct address_space *mapping,
 	 */
 	if (NInoEncrypted(ni)) {
 		ntfs_debug("Encrypted I/O not supported");
-		return -EOPNOTSUPP;
+		ret = -EOPNOTSUPP;
+		goto out;
 	}
 
 	/*
@@ -289,6 +294,8 @@ static int ntfs_writepages(struct address_space *mapping,
 
 	ret = iomap_writepages(&wpc);
 
+out:
+	trace_ntfs_writepages_exit(ni, wbc, ret);
 	if (need_iput)
 		iput(inode);
 
diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
index ce916707f69b..8f38763f4776 100644
--- a/fs/ntfs/iomap.c
+++ b/fs/ntfs/iomap.c
@@ -11,6 +11,7 @@
 #include "mft.h"
 #include "ntfs.h"
 #include "iomap.h"
+#include "ntfs_trace.h"
 
 static void ntfs_iomap_put_folio_non_resident(struct inode *inode, loff_t pos,
 					      unsigned int len, struct folio *folio)
@@ -270,11 +271,17 @@ static int __ntfs_read_iomap_begin(struct inode *inode, loff_t offset, loff_t le
 		unsigned int flags, struct iomap *iomap, struct iomap *srcmap,
 		bool need_unwritten, bool keep_mrec_lock)
 {
+	int error;
+
 	if (NInoNonResident(NTFS_I(inode)))
-		return ntfs_read_iomap_begin_non_resident(inode, offset, length,
-				flags, iomap, need_unwritten);
-	return ntfs_read_iomap_begin_resident(inode, offset, length,
-					     flags, iomap, keep_mrec_lock);
+		error = ntfs_read_iomap_begin_non_resident(inode, offset, length,
+							   flags, iomap, need_unwritten);
+	else
+		error = ntfs_read_iomap_begin_resident(inode, offset, length,
+						       flags, iomap, keep_mrec_lock);
+	trace_ntfs_read_iomap_begin(NTFS_I(inode), offset, length, flags,
+				    iomap, error);
+	return error;
 }
 
 static int ntfs_read_iomap_begin(struct inode *inode, loff_t offset, loff_t length,
@@ -747,8 +754,13 @@ static int ntfs_write_iomap_begin(struct inode *inode, loff_t offset,
 				  loff_t length, unsigned int flags,
 				  struct iomap *iomap, struct iomap *srcmap)
 {
-	return __ntfs_write_iomap_begin(inode, offset, length, flags, iomap,
-			NTFS_IOMAP_FLAGS_BEGIN);
+	int error;
+
+	error = __ntfs_write_iomap_begin(inode, offset, length, flags, iomap,
+					 NTFS_IOMAP_FLAGS_BEGIN);
+	trace_ntfs_write_iomap_begin(NTFS_I(inode), offset, length, flags,
+				     iomap, error);
+	return error;
 }
 
 static int ntfs_write_iomap_end_resident(struct inode *inode, loff_t pos,
@@ -779,8 +791,13 @@ static int ntfs_page_mkwrite_iomap_begin(struct inode *inode, loff_t offset,
 				  loff_t length, unsigned int flags,
 				  struct iomap *iomap, struct iomap *srcmap)
 {
-	return __ntfs_write_iomap_begin(inode, offset, length, flags, iomap,
-			NTFS_IOMAP_FLAGS_MKWRITE);
+	int error;
+
+	error = __ntfs_write_iomap_begin(inode, offset, length, flags, iomap,
+					 NTFS_IOMAP_FLAGS_MKWRITE);
+	trace_ntfs_page_mkwrite_iomap_begin(NTFS_I(inode), offset, length, flags,
+					    iomap, error);
+	return error;
 }
 
 DEFINE_IOMAP_ITER_NEXT_END(ntfs_page_mkwrite_iomap_next,
@@ -790,8 +807,13 @@ static int ntfs_dio_iomap_begin(struct inode *inode, loff_t offset,
 				  loff_t length, unsigned int flags,
 				  struct iomap *iomap, struct iomap *srcmap)
 {
-	return __ntfs_write_iomap_begin(inode, offset, length, flags, iomap,
-			NTFS_IOMAP_FLAGS_DIO);
+	int error;
+
+	error = __ntfs_write_iomap_begin(inode, offset, length, flags, iomap,
+					 NTFS_IOMAP_FLAGS_DIO);
+	trace_ntfs_dio_iomap_begin(NTFS_I(inode), offset, length, flags,
+				   iomap, error);
+	return error;
 }
 
 DEFINE_IOMAP_ITER_NEXT_END(ntfs_dio_iomap_next, ntfs_dio_iomap_begin,
@@ -802,12 +824,14 @@ static ssize_t ntfs_writeback_range(struct iomap_writepage_ctx *wpc,
 {
 	if (offset < wpc->iomap.offset ||
 	    offset >= wpc->iomap.offset + wpc->iomap.length) {
+		loff_t length = NTFS_I(wpc->inode)->allocated_size - offset;
 		int error;
 
 		error = __ntfs_write_iomap_begin(wpc->inode, offset,
-				NTFS_I(wpc->inode)->allocated_size - offset,
-				IOMAP_WRITE, &wpc->iomap,
-				NTFS_IOMAP_FLAGS_WRITEBACK);
+						 length, IOMAP_WRITE, &wpc->iomap,
+						 NTFS_IOMAP_FLAGS_WRITEBACK);
+		trace_ntfs_writeback_iomap_begin(NTFS_I(wpc->inode), offset,
+						 length, IOMAP_WRITE, &wpc->iomap, error);
 		if (error)
 			return error;
 	}
diff --git a/fs/ntfs/ntfs_trace.c b/fs/ntfs/ntfs_trace.c
index 02fbf73e9326..d6e99c394f57 100644
--- a/fs/ntfs/ntfs_trace.c
+++ b/fs/ntfs/ntfs_trace.c
@@ -1,5 +1,8 @@
 // SPDX-License-Identifier: GPL-2.0
 
+#include <linux/iomap.h>
+#include <linux/writeback.h>
+
 #include "ntfs.h"
 
 #define CREATE_TRACE_POINTS
diff --git a/fs/ntfs/ntfs_trace.h b/fs/ntfs/ntfs_trace.h
index 3a5439e12f7b..ae6497ed6dcf 100644
--- a/fs/ntfs/ntfs_trace.h
+++ b/fs/ntfs/ntfs_trace.h
@@ -12,7 +12,9 @@
 #if !defined(_NTFS_TRACE_H) || defined(TRACE_HEADER_MULTI_READ)
 #define _NTFS_TRACE_H
 
+#include <linux/iomap.h>
 #include <linux/tracepoint.h>
+#include <linux/writeback.h>
 
 #include "ntfs.h"
 
@@ -57,6 +59,74 @@ DEFINE_EVENT(ntfs_io_class, name, \
 DEFINE_NTFS_IO_EVENT(ntfs_file_read_iter);
 DEFINE_NTFS_IO_EVENT(ntfs_file_write_iter);
 
+DECLARE_EVENT_CLASS(ntfs_iomap_class,
+	TP_PROTO(struct ntfs_inode *ni, loff_t pos, loff_t length,
+		 unsigned int flags, const struct iomap *iomap, int error),
+	TP_ARGS(ni, pos, length, flags, iomap, error),
+	TP_STRUCT__entry(
+		__field(dev_t, dev)
+		__field(u64, ino)
+		__field(u32, attr_type)
+		__dynamic_array(u8, name, ni->name_len * sizeof(__le16))
+		__field(loff_t, pos)
+		__field(loff_t, length)
+		__field(unsigned int, flags)
+		__field(u64, addr)
+		__field(loff_t, map_offset)
+		__field(u64, map_length)
+		__field(unsigned int, map_type)
+		__field(unsigned int, map_flags)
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
+		__entry->length = length;
+		__entry->flags = flags;
+		/* A failed lookup need not have initialized any iomap fields. */
+		__entry->addr = !error && (iomap->type == IOMAP_MAPPED ||
+					 iomap->type == IOMAP_UNWRITTEN) ?
+				iomap->addr : IOMAP_NULL_ADDR;
+		__entry->map_offset = error ? 0 : iomap->offset;
+		__entry->map_length = error ? 0 : iomap->length;
+		__entry->map_type = error ? 0 : iomap->type;
+		__entry->map_flags = error ? 0 : iomap->flags;
+		__entry->error = error;
+	),
+	TP_printk("dev %d:%d ino 0x%llx attr_type 0x%x name %s pos %lld length %lld flags 0x%x addr 0x%llx map_offset %lld map_length %llu map_type %s map_flags 0x%x error %d",
+		  MAJOR(__entry->dev), MINOR(__entry->dev), __entry->ino,
+		  __entry->attr_type,
+		  __print_hex_str(__get_dynamic_array(name),
+				  __get_dynamic_array_len(name)),
+		  __entry->pos, __entry->length, __entry->flags, __entry->addr,
+		  __entry->map_offset, __entry->map_length,
+		  __entry->error ? "INVALID" :
+		  __print_symbolic(__entry->map_type,
+			{ IOMAP_HOLE, "HOLE" },
+			{ IOMAP_DELALLOC, "DELALLOC" },
+			{ IOMAP_MAPPED, "MAPPED" },
+			{ IOMAP_UNWRITTEN, "UNWRITTEN" },
+			{ IOMAP_INLINE, "INLINE" }),
+		  __entry->map_flags, __entry->error)
+);
+
+#define DEFINE_NTFS_IOMAP_EVENT(name) \
+DEFINE_EVENT(ntfs_iomap_class, name, \
+	TP_PROTO(struct ntfs_inode *ni, loff_t pos, loff_t length, \
+		 unsigned int flags, const struct iomap *iomap, int error), \
+	TP_ARGS(ni, pos, length, flags, iomap, error))
+
+DEFINE_NTFS_IOMAP_EVENT(ntfs_read_iomap_begin);
+DEFINE_NTFS_IOMAP_EVENT(ntfs_write_iomap_begin);
+DEFINE_NTFS_IOMAP_EVENT(ntfs_dio_iomap_begin);
+DEFINE_NTFS_IOMAP_EVENT(ntfs_page_mkwrite_iomap_begin);
+DEFINE_NTFS_IOMAP_EVENT(ntfs_writeback_iomap_begin);
+
 DECLARE_EVENT_CLASS(ntfs_fsync_class,
 	TP_PROTO(struct ntfs_inode *ni, loff_t start, loff_t end,
 		 int datasync, int error),
@@ -100,6 +170,54 @@ DEFINE_EVENT(ntfs_fsync_class, name, \
 DEFINE_NTFS_FSYNC_EVENT(ntfs_file_fsync_enter);
 DEFINE_NTFS_FSYNC_EVENT(ntfs_file_fsync_exit);
 
+DECLARE_EVENT_CLASS(ntfs_writepages_class,
+	TP_PROTO(struct ntfs_inode *ni, struct writeback_control *wbc,
+		 int error),
+	TP_ARGS(ni, wbc, error),
+	TP_STRUCT__entry(
+		__field(dev_t, dev)
+		__field(u64, ino)
+		__field(u32, attr_type)
+		__dynamic_array(u8, name, ni->name_len * sizeof(__le16))
+		__field(loff_t, range_start)
+		__field(loff_t, range_end)
+		__field(long, nr_to_write)
+		__field(int, sync_mode)
+		__field(bool, range_cyclic)
+		__field(int, error)
+	),
+	TP_fast_assign(
+		__entry->dev = ni->vol->sb->s_dev;
+		__entry->ino = ni->mft_no;
+		__entry->attr_type = le32_to_cpu(ni->type);
+		if (ni->name_len)
+			memcpy(__get_dynamic_array(name), ni->name,
+			       ni->name_len * sizeof(__le16));
+		__entry->range_start = wbc->range_start;
+		__entry->range_end = wbc->range_end;
+		__entry->nr_to_write = wbc->nr_to_write;
+		__entry->sync_mode = wbc->sync_mode;
+		__entry->range_cyclic = wbc->range_cyclic;
+		__entry->error = error;
+	),
+	TP_printk("dev %d:%d ino 0x%llx attr_type 0x%x name %s range_start %lld range_end %lld nr_to_write %ld sync_mode %d range_cyclic %d error %d",
+		  MAJOR(__entry->dev), MINOR(__entry->dev), __entry->ino,
+		  __entry->attr_type,
+		  __print_hex_str(__get_dynamic_array(name),
+				  __get_dynamic_array_len(name)),
+		  __entry->range_start, __entry->range_end, __entry->nr_to_write,
+		  __entry->sync_mode, __entry->range_cyclic, __entry->error)
+);
+
+#define DEFINE_NTFS_WRITEPAGES_EVENT(name) \
+DEFINE_EVENT(ntfs_writepages_class, name, \
+	TP_PROTO(struct ntfs_inode *ni, struct writeback_control *wbc, \
+		 int error), \
+	TP_ARGS(ni, wbc, error))
+
+DEFINE_NTFS_WRITEPAGES_EVENT(ntfs_writepages_enter);
+DEFINE_NTFS_WRITEPAGES_EVENT(ntfs_writepages_exit);
+
 #endif /* _NTFS_TRACE_H */
 
 #undef TRACE_INCLUDE_PATH

