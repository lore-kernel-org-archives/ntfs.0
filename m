Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798095713;
	b=D9YSrGWLFWNnbCDZCnWz8lkqcmYBWQGJvUfdxwdwWK27EaVs0s7t1TLnt4skHSNNUq8N
	 jkPSNo4j4QuMWTshaKbkuSL3qZ4Bw2NzMtLZimTEs8vyHwNoDSSEaKW1Hk0d/yFni9g+w
	 IObk7vjIuf5OzC8OxOWSG3zmHaY4QhztVq+R/b3DKelia6i5mLN0uqatF/4qmM37/8SZ2
	 EO+vuFzDVVc9Wrk+tv6MCMST3aBINVKGxnPlQKuEhZ32gl+f4Nm7Ainmki5L7DYjnBP2K
	 3wpEeIiW68NqYd+J+7aMYUQmBybW/EK7aTg/DExhYQBM35mrbz5bNGxk7o3bAM04DuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798095713;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=XUE2qdNqzfD2YYBPzReh/WK/y0mNk2sEZY/UsPJOoAY=;
	b=Ah7Xkht9E1vm5wCWQco+dwCj5nnKDGSc2KvyqINFxPxK17ps+tY4eorHo4deo6nFYnRP
	 xrdV1mN8B3cmGDjdLi3mHvc9xZt5J5uJV/EzFLl98JRSB4Tba0vYGY6X2amYVhui8+5Yi
	 HiWtOm6P+/8vyuK7p45Px1RbyItRangBNH7whJePE0FzXw8SbhCrPbjfmk6Sv8A2WDNo8
	 Zqpfov562k7EWaqvHI2XGv2K/fJxWjrencdyY0WELmoSgt7O26tuAjtbIK33KHO4YXaLo
	 vbU3NHQnkedn6lMxviU5kpldxrpwK/K3ckrjaEl5pmQjYfbFOGvnl4UKwW6b9JjCGgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=iiBZ3MpE;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D79D2606A321
	for <ntfs@lists.linux.dev>; Thu, 24 Dec 2026 07:01:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D79D2606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=iiBZ3MpE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=XU
	E2qdNqzfD2YYBPzReh/WK/y0mNk2sEZY/UsPJOoAY=; b=iiBZ3MpE6sp3X1ByTu
	ipzHGqSQ1tax+0wCOaWEJZrIgfmrCI0WCDP7PBK8nI8snfRRbw2yn5QNl1hkc1RC
	yLsvESN8+Tn9nHiRs5bVnkEeUGIwLQ2jowZmAhdXZWn/RMMaVtZr4yMCkzp+ShAE
	dgmtPXI/NyHl/ns6yXziNw1nc=
Received: from localhost.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgD3v7tNwyxrfMVwNg--.18864S3;
	Thu, 24 Dec 2026 15:01:36 +0800 (CST)
From: Dandan Wu <dand_wu@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin12138@163.com
Cc: ntfs@lists.linux.dev,
	dand_wu@163.com,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v5 01/16] ntfs: add local trace events for fsync
Date: Thu, 24 Dec 2026 15:01:07 +0800
Message-Id: <20261224070122.1439722-2-dand_wu@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261224070122.1439722-1-dand_wu@163.com>
References: <20261224070122.1439722-1-dand_wu@163.com>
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
X-CM-TRANSID:QCgvCgD3v7tNwyxrfMVwNg--.18864S3
X-Coremail-Antispam: 1Uf129KBjvJXoW3AFWfGFWkWr4DCry5ZFy5Arb_yoW3Jr13pF
	9xAa4fKws5Jr42gwsaya1Yqw4S9ws3CrWUKr9rW34fAF1Iqr1DKrsrKr40vr95trZ5A34r
	XF4UKrW5CFyUZw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zkDUUUUUUUU=
X-CM-SenderInfo: xgdqvslzx6il2tof0z/xtbC6RHqgmssw1HlfwAA3f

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
index 0e168ed348be..a76ed0afe995 100644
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
@@ -312,21 +313,26 @@ int ntfs_file_fsync(struct file *filp, loff_t start, loff_t end,
 	struct inode *parent_vi, *ia_vi;
 	struct ntfs_attr_search_ctx *ctx;
 	struct ntfs_fsync_attr *attr, *next;
 	LIST_HEAD(attrs);
 	bool non_resident, stream;
 
+	trace_ntfs_file_fsync_enter(filp, start, end, datasync);
 	ntfs_debug("Entering for inode 0x%llx.", ni->mft_no);
 
 	err = ntfs_emergency_state(vol);
-	if (err)
-		return err;
+	if (err) {
+		ret = err;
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
@@ -334,14 +340,16 @@ int ntfs_file_fsync(struct file *filp, loff_t start, loff_t end,
 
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
@@ -437,12 +445,14 @@ int ntfs_file_fsync(struct file *filp, loff_t start, loff_t end,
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

