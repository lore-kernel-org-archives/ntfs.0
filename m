Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796113678;
	b=fxk5uiO3gW8NaDTyUw0h8VvthYlmp3S99dvdKeQ1rF9rwYvbBLcs/jCLzPtYc3v7R96T
	 cyeCshylPubRx7rwo2jjLVXG+h/aS6xV5med6leOYLNLNzRp+BEccEVgobDlYHOAN1mee
	 iD3dgU1Slvcy+j54KJPDf59wMexz6l6+BNjrZ2nOXfic4IDys45gB1qTIEYlyzzZz0fv0
	 BoBm9XyO/0sUxzr2jsQD3hJaInSVRqnKrZXo9WiQUPK0AjxOd/T7RoMyqs9quplEFUn4w
	 voIhJEAUcrvvT4RjYXVmHt47QQBVGIc1+ru28dM7DwrdAYhrD+UflMMncjm4geaqO8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113678;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=feT+wRLOEsnu/quNAJg8dnHj7BbM5R0vo73LJRITtes=;
	b=i3gvYOKQdkS37Kxt1SwpCtBQB9WPls15jfeg1zMlUHxmPsUk/wE+4FoJaZCevgKsJZU/
	 JFYwHkPpnbsj8aWfpE2pP9tg77upR53sJeaC1xuFxdzrzE6Die5QwQSi/Jde60ZQGt9EH
	 RF1SBwF1YK4/l4b91XwCacQvGsstkrMonRBbFsMlmmfK5WPZZbuJVxGfhOysGlC93luM/
	 cnfros/faos2lXDCVHJhld9/a76+rrjlrXmBWijfWkDYF/41xrHSXxwC0XyaaCw4WImGw
	 oxz/NYXQ0yPxtHjAoCxrXz3r8PL79UKS6ZDPs0Y4Jh4rN1oo7onmPXCZbxIRbx/NQEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=cD3kb4g5;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8465C606A327
	for <ntfs@lists.linux.dev>; Tue,  1 Dec 2026 08:27:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8465C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=cD3kb4g5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=fe
	T+wRLOEsnu/quNAJg8dnHj7BbM5R0vo73LJRITtes=; b=cD3kb4g5wJ0Wd08PBM
	w1VWisSZGEWU8y4O6KNAGIw39/x7KfN00cut8DtFXcwdQmNYTnXmOmKLnsJ6Vmsd
	MHv0CHs3eo+kswZGNUJgiTf1qAI+OhjnzQx1jhJNJeOa7i516cAwQABbz94b2uo0
	vtDG8D+gno0xq5ZT/Gm6r3WnM=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wCnljjuhA5rNgf+Lg--.40832S3;
	Tue, 01 Dec 2026 16:27:28 +0800 (CST)
From: Dandan Wu <dand_wu@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin12138@163.com
Cc: ntfs@lists.linux.dev,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v1 01/18] ntfs: add local trace events for file I/O and fsync
Date: Tue,  1 Dec 2026 16:27:07 +0800
Message-Id: <20261201082724.1167008-2-dand_wu@163.com>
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
X-CM-TRANSID:_____wCnljjuhA5rNgf+Lg--.40832S3
X-Coremail-Antispam: 1Uf129KBjvJXoW3JFyxuF4xCF4xZFyxAFWkZwb_yoW3AF43pF
	9rAa43Kws3Jr42gws3ta1Yqw4S9FZ7urWUKr9rW34xA3W8tr1DKr4UKr40qr95t395A34r
	XF4q9rZ8CFW5Xw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zNYL9nUUUUU=
X-CM-SenderInfo: xgdqvslzx6il2tof0z/xtbC6hC7U2sOhPBdFQAA3L

From: Baolin Liu <liubaolin@kylinos.cn>

Add read/write request and fsync entry/exit events to identify the
stream involved in NTFS file I/O. Record device, MFT number, attribute
type and UTF-16LE name, retaining the original stream on fsync exit.

Keep the definitions and instantiation in fs/ntfs and wire them into
the build. The events do not require CONFIG_NTFS_DEBUG.

Signed-off-by: Baolin Liu <liubaolin@kylinos.cn>
---
 fs/ntfs/Makefile     |   5 +-
 fs/ntfs/file.c       |  27 ++++++++---
 fs/ntfs/ntfs_trace.c |   6 +++
 fs/ntfs/ntfs_trace.h | 109 +++++++++++++++++++++++++++++++++++++++++++
 4 files changed, 140 insertions(+), 7 deletions(-)
 create mode 100644 fs/ntfs/ntfs_trace.c
 create mode 100644 fs/ntfs/ntfs_trace.h

diff --git a/fs/ntfs/Makefile b/fs/ntfs/Makefile
index 3e8549577653..47a84ebc6f8f 100644
--- a/fs/ntfs/Makefile
+++ b/fs/ntfs/Makefile
@@ -2,10 +2,13 @@
 
 obj-$(CONFIG_NTFS_FS) += ntfs.o
 
+ccflags-y += -I $(src)		# needed for trace events
+
 ntfs-y := aops.o attrib.o collate.o dir.o file.o index.o inode.o \
 	  mft.o mst.o namei.o runlist.o super.o unistr.o attrlist.o ea.o \
 	  upcase.o bitmap.o lcnalloc.o logfile.o reparse.o compress.o \
-	  iomap.o debug.o sysctl.o object_id.o bdev-io.o named_stream.o
+	  iomap.o debug.o sysctl.o object_id.o bdev-io.o named_stream.o \
+	  ntfs_trace.o
 
 ntfs-$(CONFIG_NTFS_FS_WOF_COMPRESSION) += wof.o \
 	lib/decompress_common.o lib/lzx_decompress.o lib/xpress_decompress.o
diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index 612498b45fbb..3abe87cd4335 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -33,6 +33,7 @@
 #include "volume.h"
 #include "mft.h"
 #include "stream.h"
+#include "ntfs_trace.h"
 
 /*
  * ntfs_file_open - called when an inode is about to be opened
@@ -307,14 +308,19 @@ int ntfs_file_fsync(struct file *filp, loff_t start, loff_t end,
 	LIST_HEAD(attrs);
 	bool non_resident, stream;
 
+	trace_ntfs_file_fsync_enter(ni, start, end, datasync, 0);
 	ntfs_debug("Entering for inode 0x%llx.", ni->mft_no);
 
-	if (NVolShutdown(vol))
-		return -EIO;
+	if (NVolShutdown(vol)) {
+		ret = -EIO;
+		goto out;
+	}
 
 	err = file_write_and_wait_range(filp, start, end);
-	if (err)
-		return err;
+	if (err) {
+		ret = err;
+		goto out;
+	}
 
 	stream = ntfs_inode_is_named_stream(ni);
 	non_resident = NInoNonResident(ni);
@@ -328,8 +334,10 @@ int ntfs_file_fsync(struct file *filp, loff_t start, loff_t end,
 	write_inode_now(vi, !datasync);
 
 	ctx = ntfs_attr_get_search_ctx(ni, NULL);
-	if (IS_ERR(ctx))
-		return PTR_ERR(ctx);
+	if (IS_ERR(ctx)) {
+		ret = PTR_ERR(ctx);
+		goto out;
+	}
 
 	mutex_lock_nested(&ni->mrec_lock, NTFS_INODE_MUTEX_NORMAL_CHILD);
 	while (!(err = ntfs_attr_lookup(AT_UNUSED, NULL, 0, 0, 0, NULL, 0, ctx))) {
@@ -431,6 +439,9 @@ int ntfs_file_fsync(struct file *filp, loff_t start, loff_t end,
 		ntfs_warning(vi->i_sb,
 				"Failed to f%ssync inode 0x%llx.  Error %u.",
 				datasync ? "data" : "", ni->mft_no, -ret);
+out:
+	trace_ntfs_file_fsync_exit(NTFS_I(filp->f_mapping->host), start, end,
+				   datasync, ret);
 	return ret;
 }
 
@@ -709,6 +720,8 @@ ssize_t ntfs_file_read_iter(struct kiocb *iocb, struct iov_iter *to)
 	struct super_block *sb = vi->i_sb;
 	ssize_t ret;
 
+	trace_ntfs_file_read_iter(NTFS_I(vi), iocb->ki_pos, iov_iter_count(to),
+				  iocb->ki_flags);
 	if (NVolShutdown(NTFS_SB(sb)))
 		return -EIO;
 
@@ -859,6 +872,8 @@ ssize_t ntfs_file_write_iter(struct kiocb *iocb, struct iov_iter *from)
 	int err;
 	loff_t old_data_size, old_init_size;
 
+	trace_ntfs_file_write_iter(ni, iocb->ki_pos, iov_iter_count(from),
+				   iocb->ki_flags);
 	if (NVolShutdown(vol))
 		return -EIO;
 
diff --git a/fs/ntfs/ntfs_trace.c b/fs/ntfs/ntfs_trace.c
new file mode 100644
index 000000000000..02fbf73e9326
--- /dev/null
+++ b/fs/ntfs/ntfs_trace.c
@@ -0,0 +1,6 @@
+// SPDX-License-Identifier: GPL-2.0
+
+#include "ntfs.h"
+
+#define CREATE_TRACE_POINTS
+#include "ntfs_trace.h"
diff --git a/fs/ntfs/ntfs_trace.h b/fs/ntfs/ntfs_trace.h
new file mode 100644
index 000000000000..3a5439e12f7b
--- /dev/null
+++ b/fs/ntfs/ntfs_trace.h
@@ -0,0 +1,109 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * NTFS trace events are not a stable ABI.
+ *
+ * File offsets and lengths are in bytes; VCNs, LCNs and cluster counts are
+ * in volume clusters.  Attribute names are recorded as raw UTF-16LE bytes
+ * to distinguish streams sharing an MFT record and attribute type.
+ */
+#undef TRACE_SYSTEM
+#define TRACE_SYSTEM ntfs
+
+#if !defined(_NTFS_TRACE_H) || defined(TRACE_HEADER_MULTI_READ)
+#define _NTFS_TRACE_H
+
+#include <linux/tracepoint.h>
+
+#include "ntfs.h"
+
+DECLARE_EVENT_CLASS(ntfs_io_class,
+	TP_PROTO(struct ntfs_inode *ni, loff_t pos, size_t count,
+		 unsigned int flags),
+	TP_ARGS(ni, pos, count, flags),
+	TP_STRUCT__entry(
+		__field(dev_t, dev)
+		__field(u64, ino)
+		__field(u32, attr_type)
+		__dynamic_array(u8, name, ni->name_len * sizeof(__le16))
+		__field(loff_t, pos)
+		__field(size_t, count)
+		__field(unsigned int, flags)
+	),
+	TP_fast_assign(
+		__entry->dev = ni->vol->sb->s_dev;
+		__entry->ino = ni->mft_no;
+		__entry->attr_type = le32_to_cpu(ni->type);
+		if (ni->name_len)
+			memcpy(__get_dynamic_array(name), ni->name,
+			       ni->name_len * sizeof(__le16));
+		__entry->pos = pos;
+		__entry->count = count;
+		__entry->flags = flags;
+	),
+	TP_printk("dev %d:%d ino 0x%llx attr_type 0x%x name %s pos %lld count %zu flags 0x%x",
+		  MAJOR(__entry->dev), MINOR(__entry->dev), __entry->ino,
+		  __entry->attr_type,
+		  __print_hex_str(__get_dynamic_array(name),
+				  __get_dynamic_array_len(name)),
+		  __entry->pos, __entry->count, __entry->flags)
+);
+
+#define DEFINE_NTFS_IO_EVENT(name) \
+DEFINE_EVENT(ntfs_io_class, name, \
+	TP_PROTO(struct ntfs_inode *ni, loff_t pos, size_t count, \
+		 unsigned int flags), \
+	TP_ARGS(ni, pos, count, flags))
+
+DEFINE_NTFS_IO_EVENT(ntfs_file_read_iter);
+DEFINE_NTFS_IO_EVENT(ntfs_file_write_iter);
+
+DECLARE_EVENT_CLASS(ntfs_fsync_class,
+	TP_PROTO(struct ntfs_inode *ni, loff_t start, loff_t end,
+		 int datasync, int error),
+	TP_ARGS(ni, start, end, datasync, error),
+	TP_STRUCT__entry(
+		__field(dev_t, dev)
+		__field(u64, ino)
+		__field(u32, attr_type)
+		__dynamic_array(u8, name, ni->name_len * sizeof(__le16))
+		__field(loff_t, start)
+		__field(loff_t, end)
+		__field(int, datasync)
+		__field(int, error)
+	),
+	TP_fast_assign(
+		__entry->dev = ni->vol->sb->s_dev;
+		__entry->ino = ni->mft_no;
+		__entry->attr_type = le32_to_cpu(ni->type);
+		if (ni->name_len)
+			memcpy(__get_dynamic_array(name), ni->name,
+			       ni->name_len * sizeof(__le16));
+		__entry->start = start;
+		__entry->end = end;
+		__entry->datasync = datasync;
+		__entry->error = error;
+	),
+	TP_printk("dev %d:%d ino 0x%llx attr_type 0x%x name %s start %lld end %lld datasync %d error %d",
+		  MAJOR(__entry->dev), MINOR(__entry->dev), __entry->ino,
+		  __entry->attr_type,
+		  __print_hex_str(__get_dynamic_array(name),
+				  __get_dynamic_array_len(name)),
+		  __entry->start, __entry->end, __entry->datasync, __entry->error)
+);
+
+#define DEFINE_NTFS_FSYNC_EVENT(name) \
+DEFINE_EVENT(ntfs_fsync_class, name, \
+	TP_PROTO(struct ntfs_inode *ni, loff_t start, loff_t end, \
+		 int datasync, int error), \
+	TP_ARGS(ni, start, end, datasync, error))
+
+DEFINE_NTFS_FSYNC_EVENT(ntfs_file_fsync_enter);
+DEFINE_NTFS_FSYNC_EVENT(ntfs_file_fsync_exit);
+
+#endif /* _NTFS_TRACE_H */
+
+#undef TRACE_INCLUDE_PATH
+#define TRACE_INCLUDE_PATH .
+#undef TRACE_INCLUDE_FILE
+#define TRACE_INCLUDE_FILE ntfs_trace
+#include <trace/define_trace.h>

