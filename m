Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796783794;
	b=Ex2ZUP3kmSFAsMRBw+mftAldKdZscJzqhEPcbXyAJGqiURD4sbjRiwurIpIDMyG0QVFS
	 IusIku2M6xoLwQigT2wJgQ1SJEM0+N4gf3b7lQmcHRgjXP4FQEHaFvRfyZU5fIgA2Q+zq
	 CI9Xidlj80YROCg+r9RoUf5p5BmbHrvyV2Cw9nL66oBf0/uv0z5yqoqGzM+21PCgRBR6Q
	 I/A5GFQ99eGi7hs9/bzbb2835hrv6oiQHReeGqnvxULLhtC+JkoA0u6sZarllMpoI2SBM
	 mG1yfAHqYFmPNWXjRbA5U1+XZEL0iVLEuaFGwvnp+8UaWicEaiIfVJ+w/FE7wRmAPFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796783794;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=iXg+9BDVGCtpElSaxb/6R+q3c1q0tOljS8ufauNJnF8=;
	b=T0w4anmVcwP6oT0XnhwJkygGjRl972wJ4y6ixbAiglCDum4MAqHsf7DIaLTpPseq9mcz
	 RP3E9Vq9KoucU853zVD+zxV8qjWEiywP5yIRXTvH+jAeELYL2MEnCRjE5ChZPp7Kopn7S
	 QmioyWJwGz0pAjBsAKBHnpZlSzXBk/i9+990VwOBA+S1VjnV5YKBxAvm23wRV9x9Vk+GX
	 fHSGWe0Q6ZgcYhF9zWplTfZ0Aw6I9SDDYptm9oNmu/tKilWyGmpTXJ5lMPLlfC+y2SQWk
	 P020Jt8S5wrwpbIUxr1aBeGJ6JXNCtWq2Ful9QlNCAaTqqu5Mv+N8vn8UWjiHCQ5GvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=DxsMfRRk;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D76E5606A31D
	for <ntfs@lists.linux.dev>; Wed,  9 Dec 2026 02:36:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D76E5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=DxsMfRRk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=iX
	g+9BDVGCtpElSaxb/6R+q3c1q0tOljS8ufauNJnF8=; b=DxsMfRRkRM2wgd40Kg
	lvhT0QIe4O+Si8l7ca+c0IfqSmeklmkBWsCidKb3mLxvMIDTTpLtch8hEcT0w+jQ
	hzWoWp90HPP0ikbwvR5snU0xYiWd7Wv5xCME8H53DtIs/R8FmBUZ1fVk1QREmh4C
	CYc0uGH9ol24mF/eww+duaYBo=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wAnn6KdvhhrmRl8NA--.65484S3;
	Wed, 09 Dec 2026 10:36:20 +0800 (CST)
From: Dandan Wu <dand_wu@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin12138@163.com
Cc: ntfs@lists.linux.dev,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v2 01/16] ntfs: add local trace events for fsync
Date: Wed,  9 Dec 2026 10:35:55 +0800
Message-Id: <20261209023610.1469006-2-dand_wu@163.com>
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
X-CM-TRANSID:_____wAnn6KdvhhrmRl8NA--.65484S3
X-Coremail-Antispam: 1Uf129KBjvJXoW3AFW3tr4xKF45CF4DWr4xCrg_yoWxXrWDpF
	nxZa4rKws5Jr47Kwsaya1Yqr4fu393urWUKr9rW34xAF1xXr1DKrsFgr40vr95trZ5A34r
	XF4jgrW5CFWUZw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jz385UUUUU=
X-CM-SenderInfo: xgdqvslzx6il2tof0z/xtbC6QW5UWsYvqV-AwAA3Q

From: Baolin Liu <liubaolin@kylinos.cn>

Add fsync entry and exit events to identify the stream being synced.
Record the range and datasync at entry and the return value at exit.

Keep the trace definitions and instantiation in fs/ntfs, following XFS.

Signed-off-by: Baolin Liu <liubaolin@kylinos.cn>
---
 fs/ntfs/Makefile     |  5 ++-
 fs/ntfs/file.c       | 22 ++++++++---
 fs/ntfs/ntfs_trace.c |  6 +++
 fs/ntfs/ntfs_trace.h | 91 ++++++++++++++++++++++++++++++++++++++++++++
 4 files changed, 117 insertions(+), 7 deletions(-)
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
index 612498b45fbb..281c44a1ea3b 100644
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
@@ -431,6 +439,8 @@ int ntfs_file_fsync(struct file *filp, loff_t start, loff_t end,
 		ntfs_warning(vi->i_sb,
 				"Failed to f%ssync inode 0x%llx.  Error %u.",
 				datasync ? "data" : "", ni->mft_no, -ret);
+out:
+	trace_ntfs_file_fsync_exit(filp, ret);
 	return ret;
 }
 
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
index 000000000000..b77d99f7a87a
--- /dev/null
+++ b/fs/ntfs/ntfs_trace.h
@@ -0,0 +1,91 @@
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
+TRACE_EVENT(ntfs_file_fsync_exit,
+	TP_PROTO(struct file *file, int error),
+	TP_ARGS(file, error),
+	TP_STRUCT__entry(
+		__field(u64, ino)
+		__field(dev_t, dev)
+		__field(u32, attr_type)
+		__dynamic_array(u8, name,
+				NTFS_I(file->f_mapping->host)->name_len * sizeof(__le16))
+		__field(int, error)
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
+#endif /* _NTFS_TRACE_H */
+
+#undef TRACE_INCLUDE_PATH
+#define TRACE_INCLUDE_PATH .
+#undef TRACE_INCLUDE_FILE
+#define TRACE_INCLUDE_FILE ntfs_trace
+#include <trace/define_trace.h>

