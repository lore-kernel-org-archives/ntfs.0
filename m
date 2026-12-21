Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797846758;
	b=A/tk8u/zKQBNFSh9YTkolyU7DWd4EeN6zkV/STioXYSDjj7vqqvJD0dtKXXCYAGeSHWf
	 qbbssfJsjoXctxhwNumHwbXK938vYD5T+MTGAPhkTraOLrrcUHtj9byMIerlog090dbt2
	 TNFnZ6PvN+Dhz8IpsjYKT9K7P3rzKvL4cXBN0Qa264WbRX72LjxinR/g5xwNUNM7aX6Ct
	 PH8Tni1WIgSxXXESkAtb/gz965JN5f3GxXo+7loccDemERbAMuPfxm/Ob8Ggc274WyQSU
	 5l1ksPMt5ZKOzR//Ui3NRY6MEHGZF00IC1IsEAlCnlBBznXZE+AusniksTh0jkg976Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797846758;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=8ARLrBXBqQVRG7Sh7Tr6P40WpxKI7NH22u3IxBWMa40=;
	b=a7foAYfXhJw+DpJQx4v5grpnpOdzqc38iIEu9hr29bRhZLF8kLE+zp6mZ18e0LNwTt4Y
	 i72MBY0sAXccc8IcvZdM0jovE/XtJbjfWvopxKk/e7oKXsuTQcGc1dF2ncsqnwHlHfxR7
	 1UnBEO0IlMT6g2VHYbFQEfsU++QhxO3Nij5DsXUZvLNnJ6rSKhsketuoWbx8Qa+KbJ8fE
	 F6j10gRVOEwDW7C8+YO2ibsHTp2h7fe30n1f4zvSmgDJXz9eKtm/NpEu5aJTxMJkJi3uy
	 JpZUri9CcDjJmJ2WiB5FpVI8LfRjXFOK7m7v21GnhGyqNr0Qbcslm/nHwHVYMil4utQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Ep5M3tVy;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE54A606A334
	for <ntfs@lists.linux.dev>; Mon, 21 Dec 2026 09:52:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE54A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Ep5M3tVy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=8A
	RLrBXBqQVRG7Sh7Tr6P40WpxKI7NH22u3IxBWMa40=; b=Ep5M3tVyER2hd3qw5j
	+KIdEiyUuc1bUc6XMBTXxHt3zzQyj3+CxV2dQb/vg8GM2SE1Mkp0dDd6QwURKfoH
	UAMBnjAphPjEwdwyzIU/QJxXCelZMx10cQOJfJy770Ir+h7yGxmcdQ+gAAAzzWcP
	H9om6UU5cKf4wXn56jAsypVQE=
Received: from localhost.localdomain (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgDXmgrO9ihrF4NPMQ--.53469S3;
	Mon, 21 Dec 2026 17:52:16 +0800 (CST)
From: Dandan Wu <dand_wu@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin12138@163.com
Cc: ntfs@lists.linux.dev,
	dand_wu@163.com,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v4 01/16] ntfs: add local trace events for fsync
Date: Mon, 21 Dec 2026 17:51:52 +0800
Message-Id: <20261221095207.2997647-2-dand_wu@163.com>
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
X-CM-TRANSID:PSgvCgDXmgrO9ihrF4NPMQ--.53469S3
X-Coremail-Antispam: 1Uf129KBjvJXoW3AFWfGFWkWr4DCry5ZFy5Arb_yoW3Jr13pF
	9rZa4fKws5Jr47Kwsaya1Yqr4S9an3urWUKr9rW34fA3WIqr1kKrsrKr40vr95trZ5Aryr
	XF4UK3y5CFyUZw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pME_MOUUUUU=
X-CM-SenderInfo: xgdqvslzx6il2tof0z/xtbC6hDWbmso9tDLoQAA3N

From: Baolin Liu <liubaolin@kylinos.cn>

Add fsync entry and exit events to identify the stream being synced.
Record the range and datasync at entry and the return value at exit.

Keep the trace definitions and instantiation in fs/ntfs, following XFS.

Signed-off-by: Baolin Liu <liubaolin@kylinos.cn>
---
 fs/ntfs/Makefile     |  5 ++-
 fs/ntfs/file.c       | 22 ++++++++---
 fs/ntfs/ntfs_trace.c |  6 +++
 fs/ntfs/ntfs_trace.h | 93 ++++++++++++++++++++++++++++++++++++++++++++
 4 files changed, 119 insertions(+), 7 deletions(-)
 create mode 100644 fs/ntfs/ntfs_trace.c
 create mode 100644 fs/ntfs/ntfs_trace.h

diff --git a/fs/ntfs/Makefile b/fs/ntfs/Makefile
index 3e8549577653..47a84ebc6f8f 100644
--- a/fs/ntfs/Makefile
+++ b/fs/ntfs/Makefile
@@ -1,13 +1,16 @@
 # SPDX-License-Identifier: GPL-2.0
 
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
 
 ccflags-$(CONFIG_NTFS_DEBUG) += -DDEBUG
diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index 5a041108cecf..60f32321b437 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -32,12 +32,13 @@
 #include "ea.h"
 #include "iomap.h"
 #include "bitmap.h"
 #include "volume.h"
 #include "mft.h"
 #include "stream.h"
+#include "ntfs_trace.h"
 
 /*
  * ntfs_file_open - called when an inode is about to be opened
  * @vi:		inode to be opened
  * @filp:	file structure describing the inode
  *
@@ -306,20 +307,25 @@ int ntfs_file_fsync(struct file *filp, loff_t start, loff_t end,
 	struct inode *parent_vi, *ia_vi;
 	struct ntfs_attr_search_ctx *ctx;
 	struct ntfs_fsync_attr *attr, *next;
 	LIST_HEAD(attrs);
 	bool non_resident, stream;
 
+	trace_ntfs_file_fsync_enter(filp, start, end, datasync);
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
 	if (stream) {
 		ni = ni->ext.base_ntfs_ino;
 		vi = VFS_I(ni);
@@ -327,14 +333,16 @@ int ntfs_file_fsync(struct file *filp, loff_t start, loff_t end,
 
 	if (!datasync || !non_resident)
 		ret = __ntfs_write_inode(vi, 1);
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
 		if (ctx->attr->type == AT_FILE_NAME) {
 			struct file_name_attr *fn = (struct file_name_attr *)((u8 *)ctx->attr +
 					le16_to_cpu(ctx->attr->data.resident.value_offset));
@@ -430,12 +438,14 @@ int ntfs_file_fsync(struct file *filp, loff_t start, loff_t end,
 	if (likely(!ret))
 		ntfs_debug("Done.");
 	else
 		ntfs_warning(vi->i_sb,
 				"Failed to f%ssync inode 0x%llx.  Error %u.",
 				datasync ? "data" : "", ni->mft_no, -ret);
+out:
+	trace_ntfs_file_fsync_exit(NTFS_I(filp->f_mapping->host), ret);
 	return ret;
 }
 
 /*
  * Prepare the folio that holds the end of file @vi had before its size is
  * raised to @to: write-protect it in every shared mapping and zero it from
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
index 000000000000..85a08bfe2cf3
--- /dev/null
+++ b/fs/ntfs/ntfs_trace.h
@@ -0,0 +1,93 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * NTFS trace events are not a stable ABI.
+ *
+ * File offsets and lengths are in bytes; VCNs, LCNs and cluster counts are
+ * in volume clusters, except index block VCNs, which use the index VCN unit.
+ * Attribute names are recorded as raw UTF-16LE bytes to distinguish streams
+ * sharing an MFT record and attribute type.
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
+#include "index.h"
+
+TRACE_EVENT(ntfs_file_fsync_enter,
+	TP_PROTO(struct file *file, loff_t start, loff_t end, int datasync),
+	TP_ARGS(file, start, end, datasync),
+	TP_STRUCT__entry(
+		__field(u64, ino)
+		__field(loff_t, start)
+		__field(loff_t, end)
+		__field(dev_t, dev)
+		__field(u32, attr_type)
+		__dynamic_array(u8, name,
+				NTFS_I(file->f_mapping->host)->name_len * sizeof(__le16))
+		__field(int, datasync)
+	),
+	TP_fast_assign(
+		struct ntfs_inode *ni = NTFS_I(file->f_mapping->host);
+
+		__entry->dev = ni->vol->sb->s_dev;
+		__entry->ino = ni->mft_no;
+		__entry->attr_type = le32_to_cpu(ni->type);
+		if (ni->name_len)
+			memcpy(__get_dynamic_array(name), ni->name,
+			       ni->name_len * sizeof(__le16));
+		__entry->start = start;
+		__entry->end = end;
+		__entry->datasync = datasync;
+	),
+	TP_printk("dev %d:%d ino 0x%llx attr_type 0x%x name %s start %lld end %lld datasync %d",
+		  MAJOR(__entry->dev), MINOR(__entry->dev), __entry->ino,
+		  __entry->attr_type,
+		  __print_hex_str(__get_dynamic_array(name),
+				  __get_dynamic_array_len(name)),
+		  __entry->start, __entry->end, __entry->datasync)
+);
+
+DECLARE_EVENT_CLASS(ntfs_inode_error_class,
+	TP_PROTO(struct ntfs_inode *ni, int error),
+	TP_ARGS(ni, error),
+	TP_STRUCT__entry(
+		__field(u64, ino)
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
+		__entry->error = error;
+	),
+	TP_printk("dev %d:%d ino 0x%llx attr_type 0x%x name %s error %d",
+		  MAJOR(__entry->dev), MINOR(__entry->dev), __entry->ino,
+		  __entry->attr_type,
+		  __print_hex_str(__get_dynamic_array(name),
+				  __get_dynamic_array_len(name)),
+		  __entry->error)
+);
+
+DEFINE_EVENT(ntfs_inode_error_class, ntfs_file_fsync_exit,
+	TP_PROTO(struct ntfs_inode *ni, int error),
+	TP_ARGS(ni, error)
+);
+
+#endif /* _NTFS_TRACE_H */
+
+#undef TRACE_INCLUDE_PATH
+#define TRACE_INCLUDE_PATH .
+#undef TRACE_INCLUDE_FILE
+#define TRACE_INCLUDE_FILE ntfs_trace
+#include <trace/define_trace.h>

