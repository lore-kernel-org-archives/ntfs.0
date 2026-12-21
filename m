Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797846818;
	b=uYYqkLK0wCcHmvMdDIMTZFItP3vBATbOy8DXqQcGztIutnH/Aqfpu/9HXTJNSgPSixG/
	 Mi3w0IGOt4Xxg9zmwS2ccbDCwRTa2zr3tyiSHYFIk0ACkpTDoFwCAJ9nFbyui7NabXPGE
	 EvvjT6sNw5EtVueUEkBY4j6Q+so6d5MBBAjFz8hX70qeniiU1bkQT4VJ9U+5T6nonD4k7
	 bASMs4TTO1kPz2pXgGAXcEzAfWj8saQzFJ12pPlUqw+uQseDySVNpCeIWJah6IfU7a+PE
	 0pQx7BrGvMfso3fnPQNQDfVyYLJJx2cMBWUDfeOEn/7JVtZhoV34D23mnQzxhnUPFWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797846818;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=dqwF1eucFtc0ld0cPdToZvsYDSfAcSXHJHNTyMm2gO8=;
	b=DNpRLvn3tmskePCdFyD1ykBkOdEZ9KFGTyE9MKkjR1uyhJ+UrEUk3q4V8a9WbvOul043
	 oKSDhxy1XhHY4pWsatVM6D61cJhTG3ChpmuFTnwJj6DNq6xSGCwMhTUa+Md9Ov36zJU8E
	 uohgEPOYKjJMOGoTczOJ+qmUxEGZoAlChcJptUSVscqEAiRMmhC62Zn6odvQVm4Iec/Wk
	 8M6Nv2XpzejmYULx75b0DhdYO+Reu6E/oPHbC4cs93PPR1ld9xBbeSpM2deA0Y0phdV/t
	 UvC9v1t3lyopO6QWCJmMQDIc4wwj9bzOD6uJ6wGeM1bqa2fg0CvPM0H4wUfDhaf3Qmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="Q/vzw/5w";
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF6A2606A68D
	for <ntfs@lists.linux.dev>; Mon, 21 Dec 2026 09:53:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF6A2606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Q/vzw/5w
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=dq
	wF1eucFtc0ld0cPdToZvsYDSfAcSXHJHNTyMm2gO8=; b=Q/vzw/5wAGxl4IVg+2
	+NF0daWsc+raG1+PLTK5OmPCRiMoK8CmZEwqPIOgvPz43/p8TjH0vBrMJoY5kuEs
	UFpS3nAErQBUdRhjxM3m5VP/T2TvZqzfCEINUNApDhpRDydc677+wyv4ZHSsFDBf
	sjZMe+75FmUOs4wWxHTTSs41Q=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wAnBRER9yhrHMUHQQ--.38103S6;
	Mon, 21 Dec 2026 17:53:26 +0800 (CST)
From: Dandan Wu <dand_wu@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin12138@163.com
Cc: ntfs@lists.linux.dev,
	dand_wu@163.com,
	Dandan Wu <wudandan@kylinos.cn>,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v4 12/16] ntfs: trace volume synchronization, shutdown and errors
Date: Mon, 21 Dec 2026 17:52:03 +0800
Message-Id: <20261221095207.2997647-13-dand_wu@163.com>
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
X-CM-TRANSID:_____wAnBRER9yhrHMUHQQ--.38103S6
X-Coremail-Antispam: 1Uf129KBjvJXoWxuFWxXFyxCr4kCr47Gr17Wrg_yoWfZr43pa
	n2yF9xGr48Jr42v39aq3ySqr4fZ34rCr4UKryUW343Zws2qr1DWr48tFyF9asYkrWvkw1f
	XF4j93909ay7ur7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRnZ27UUUUU=
X-CM-SenderInfo: xgdqvslzx6il2tof0z/xtbC6hbnf2so9xbX1gAA3H

From: Dandan Wu <wudandan@kylinos.cn>

Trace sync_fs, shutdown and volume flag changes with their results.
Skip flag requests that leave the state unchanged.
Record the error policy and read-only state before handling an error.
Error events carry the calling function and unexpanded format string
and are emitted before printk rate limiting.

Co-developed-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Dandan Wu <wudandan@kylinos.cn>
---
 fs/ntfs/debug.c      |   2 +
 fs/ntfs/ntfs_trace.h | 107 +++++++++++++++++++++++++++++++++++++++++++
 fs/ntfs/super.c      |  45 ++++++++++++------
 3 files changed, 141 insertions(+), 13 deletions(-)

diff --git a/fs/ntfs/debug.c b/fs/ntfs/debug.c
index f241ebc97d37..4ff781b0fd10 100644
--- a/fs/ntfs/debug.c
+++ b/fs/ntfs/debug.c
@@ -3,12 +3,13 @@
  * NTFS kernel debug support.
  *
  * Copyright (c) 2001-2004 Anton Altaparmakov
  */
 #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
 #include "debug.h"
+#include "ntfs_trace.h"
 
 /*
  * __ntfs_warning - output a warning to the syslog
  * @function:	name of function outputting the warning
  * @sb:		super block of mounted ntfs filesystem
  * @fmt:	warning string containing format specifications
@@ -77,12 +78,13 @@ void __ntfs_error(const char *function, struct super_block *sb,
 		const char *fmt, ...)
 {
 	struct va_format vaf;
 	va_list args;
 	int flen = 0;
 
+	trace_ntfs_error(sb, function, fmt);
 	if (function)
 		flen = strlen(function);
 	va_start(args, fmt);
 	vaf.fmt = fmt;
 	vaf.va = &args;
 #ifdef DEBUG
diff --git a/fs/ntfs/ntfs_trace.h b/fs/ntfs/ntfs_trace.h
index 79fb552886ca..fbe973e41980 100644
--- a/fs/ntfs/ntfs_trace.h
+++ b/fs/ntfs/ntfs_trace.h
@@ -1249,12 +1249,119 @@ TRACE_EVENT(ntfs_compress_write_block,
 		  __print_hex_str(__get_dynamic_array(name),
 				  __get_dynamic_array_len(name)),
 		  __entry->pos, __entry->uncompressed_size, __entry->stored_size,
 		 __entry->error)
 );
 
+TRACE_EVENT(ntfs_sync_fs_enter,
+	TP_PROTO(struct ntfs_volume *vol, int wait),
+	TP_ARGS(vol, wait),
+	TP_STRUCT__entry(
+		__field(dev_t, dev)
+		__field(int, wait)
+	),
+	TP_fast_assign(
+		__entry->dev = vol->sb->s_dev;
+		__entry->wait = wait;
+	),
+	TP_printk("dev %d:%d wait %d",
+		  MAJOR(__entry->dev), MINOR(__entry->dev),
+		  __entry->wait)
+);
+
+TRACE_EVENT(ntfs_shutdown_enter,
+	TP_PROTO(struct ntfs_volume *vol, u32 flags),
+	TP_ARGS(vol, flags),
+	TP_STRUCT__entry(
+		__field(dev_t, dev)
+		__field(u32, flags)
+	),
+	TP_fast_assign(
+		__entry->dev = vol->sb->s_dev;
+		__entry->flags = flags;
+	),
+	TP_printk("dev %d:%d flags 0x%x",
+		  MAJOR(__entry->dev), MINOR(__entry->dev),
+		  __entry->flags)
+);
+
+DECLARE_EVENT_CLASS(ntfs_volume_error_class,
+	TP_PROTO(struct ntfs_volume *vol, int error),
+	TP_ARGS(vol, error),
+	TP_STRUCT__entry(
+		__field(dev_t, dev)
+		__field(int, error)
+	),
+	TP_fast_assign(
+		__entry->dev = vol->sb->s_dev;
+		__entry->error = error;
+	),
+	TP_printk("dev %d:%d error %d",
+		  MAJOR(__entry->dev), MINOR(__entry->dev), __entry->error)
+);
+
+DEFINE_EVENT(ntfs_volume_error_class, ntfs_sync_fs_exit,
+	TP_PROTO(struct ntfs_volume *vol, int error),
+	TP_ARGS(vol, error)
+);
+
+DEFINE_EVENT(ntfs_volume_error_class, ntfs_shutdown_exit,
+	TP_PROTO(struct ntfs_volume *vol, int error),
+	TP_ARGS(vol, error)
+);
+
+TRACE_EVENT(ntfs_volume_flags,
+	TP_PROTO(struct ntfs_volume *vol, __le16 set_bits, __le16 clear_bits,
+		 bool dirty_if_errors, int error),
+	TP_ARGS(vol, set_bits, clear_bits, dirty_if_errors, error),
+	TP_STRUCT__entry(
+		__field(dev_t, dev)
+		__field(int, error)
+		__field(u16, set_bits)
+		__field(u16, clear_bits)
+		__field(bool, dirty_if_errors)
+	),
+	TP_fast_assign(
+		__entry->dev = vol->sb->s_dev;
+		__entry->set_bits = le16_to_cpu(set_bits);
+		__entry->clear_bits = le16_to_cpu(clear_bits);
+		__entry->dirty_if_errors = dirty_if_errors;
+		__entry->error = error;
+	),
+	TP_printk("dev %d:%d set_bits 0x%x clear_bits 0x%x dirty_if_errors %d error %d",
+		  MAJOR(__entry->dev), MINOR(__entry->dev),
+		  __entry->set_bits, __entry->clear_bits, __entry->dirty_if_errors,
+		 __entry->error)
+);
+
+TRACE_EVENT(ntfs_error,
+	TP_PROTO(const struct super_block *sb, const char *function,
+		 const char *fmt),
+	TP_ARGS(sb, function, fmt),
+	TP_STRUCT__entry(
+		__field(dev_t, dev)
+		__field(unsigned int, on_errors)
+		__string(function, function)
+		__string(format, fmt)
+		__field(bool, readonly)
+	),
+	TP_fast_assign(
+		const struct ntfs_volume *vol = sb ? sb->s_fs_info : NULL;
+
+		__entry->dev = sb ? sb->s_dev : 0;
+		__entry->on_errors = vol ? vol->on_errors : 0;
+		__entry->readonly = sb ? sb_rdonly(sb) : false;
+		__assign_str(function);
+		__assign_str(format);
+	),
+	TP_printk("dev %d:%d on_errors 0x%x readonly %d function %s format %s",
+		  MAJOR(__entry->dev), MINOR(__entry->dev),
+		  __entry->on_errors, __entry->readonly,
+		  __get_str(function), __get_str(format))
+);
+
 #endif /* _NTFS_TRACE_H */
 
 #undef TRACE_INCLUDE_PATH
 #define TRACE_INCLUDE_PATH .
 #undef TRACE_INCLUDE_FILE
 #define TRACE_INCLUDE_FILE ntfs_trace
diff --git a/fs/ntfs/super.c b/fs/ntfs/super.c
index c091825e2c70..0ad0edeb2235 100644
--- a/fs/ntfs/super.c
+++ b/fs/ntfs/super.c
@@ -21,12 +21,13 @@
 #include "mft.h"
 #include "ntfs.h"
 #include "ea.h"
 #include "bitmap.h"
 #include "volume.h"
 #include "stream.h"
+#include "ntfs_trace.h"
 
 /* A global default upcase table and a corresponding reference count. */
 static __le16 *default_upcase;
 static unsigned long ntfs_nr_upcase_users;
 
 static struct workqueue_struct *ntfs_wq;
@@ -491,14 +492,16 @@ static int ntfs_write_volume_flags(struct ntfs_volume *vol,
 	flags &= ~(le16_to_cpu(clear_bits) & le16_to_cpu(VOLUME_FLAGS_MASK));
 	if (dirty_if_errors && NVolErrors(vol))
 		flags |= le16_to_cpu(VOLUME_IS_DIRTY);
 	ntfs_debug("Entering, old flags = 0x%x, new flags = 0x%x.",
 			le16_to_cpu(vol->vol_flags), flags);
 
-	if (le16_to_cpu(vol->vol_flags) == flags)
-		goto done;
+	if (le16_to_cpu(vol->vol_flags) == flags) {
+		mutex_unlock(&ni->mrec_lock);
+		return 0;
+	}
 
 	ctx = ntfs_attr_get_search_ctx(ni, NULL);
 	if (IS_ERR(ctx)) {
 		err = PTR_ERR(ctx);
 		ctx = NULL;
 		goto put_unm_err_out;
@@ -511,21 +514,23 @@ static int ntfs_write_volume_flags(struct ntfs_volume *vol,
 
 	vi = (struct volume_information *)((u8 *)ctx->attr +
 			le16_to_cpu(ctx->attr->data.resident.value_offset));
 	vol->vol_flags = vi->flags = cpu_to_le16(flags);
 	mark_mft_record_dirty(ctx->ntfs_ino);
 	ntfs_attr_put_search_ctx(ctx);
-done:
 	mutex_unlock(&ni->mrec_lock);
 	ntfs_debug("Done.");
-	return 0;
+	err = 0;
+	goto trace_out;
 put_unm_err_out:
 	if (ctx)
 		ntfs_attr_put_search_ctx(ctx);
 	mutex_unlock(&ni->mrec_lock);
 	ntfs_error(vol->sb, "Failed with error code %i.", -err);
+trace_out:
+	trace_ntfs_volume_flags(vol, set_bits, clear_bits, dirty_if_errors, err);
 	return err;
 }
 
 /*
  * ntfs_set_volume_flags - set bits in the volume information flags
  * @vol:	ntfs volume on which to modify the flags
@@ -2240,32 +2245,39 @@ static void ntfs_put_super(struct super_block *sb)
 
 int ntfs_force_shutdown(struct super_block *sb, u32 flags)
 {
 	struct ntfs_volume *vol = NTFS_SB(sb);
 	int ret;
 
-	if (NVolShutdown(vol))
-		return 0;
+	trace_ntfs_shutdown_enter(vol, flags);
+	if (NVolShutdown(vol)) {
+		ret = 0;
+		goto trace_out;
+	}
 
 	switch (flags) {
 	case FS_SHUTDOWN_FLAGS_DEFAULT:
 	case FS_SHUTDOWN_FLAGS_LOGFLUSH:
 		ret = bdev_freeze(sb->s_bdev);
 		if (ret)
-			return ret;
+			goto trace_out;
 		bdev_thaw(sb->s_bdev);
 		NVolSetShutdown(vol);
 		break;
 	case FS_SHUTDOWN_FLAGS_NOLOGFLUSH:
 		NVolSetShutdown(vol);
 		break;
 	default:
-		return -EINVAL;
+		ret = -EINVAL;
+		goto trace_out;
 	}
 
-	return 0;
+	ret = 0;
+trace_out:
+	trace_ntfs_shutdown_exit(vol, ret);
+	return ret;
 }
 
 static void ntfs_shutdown(struct super_block *sb)
 {
 	ntfs_force_shutdown(sb, FS_SHUTDOWN_FLAGS_NOLOGFLUSH);
 
@@ -2273,17 +2285,22 @@ static void ntfs_shutdown(struct super_block *sb)
 
 static int ntfs_sync_fs(struct super_block *sb, int wait)
 {
 	struct ntfs_volume *vol = NTFS_SB(sb);
 	int ret, err = 0;
 
-	if (NVolShutdown(vol))
-		return -EIO;
+	trace_ntfs_sync_fs_enter(vol, wait);
+	if (NVolShutdown(vol)) {
+		err = -EIO;
+		goto trace_out;
+	}
 
-	if (!wait)
-		return 0;
+	if (!wait) {
+		err = 0;
+		goto trace_out;
+	}
 
 	/*
 	 * The volume dirty bit is deliberately not cleared here: a sync
 	 * running concurrently with an in-flight modification could clear
 	 * and persist a bit that was just set, leaving the modification
 	 * on a volume that is clean on disk.  The bit is only cleared at
@@ -2303,12 +2320,14 @@ static int ntfs_sync_fs(struct super_block *sb, int wait)
 	if (ret && !err)
 		err = ret;
 
 	ret = blkdev_issue_flush(sb->s_bdev);
 	if (ret && !err)
 		err = ret;
+trace_out:
+	trace_ntfs_sync_fs_exit(vol, err);
 	return err;
 }
 
 /*
  * get_nr_free_clusters - return the number of free clusters on a volume
  * @vol:	ntfs volume for which to obtain free cluster count

