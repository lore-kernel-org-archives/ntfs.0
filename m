Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796113739;
	b=z4Oc/PPZJHCL9aGmh2TROy+lihDLdjJow0eCp3leIYEDBzBT+XiLVE+Qsrn/hYEzXyLX
	 9JUA+DaghN7a44UjR/fYXac2GUPI/G4I8GX+1k0c5aE21FTDXk3xoB3qQy+iSQnIN1XEl
	 fcBzTzvzbOJTySO9JN2sctztqH9mkyCOLt/otALcytsEgzC+bi47gJ/rK70NahKZgwD0C
	 OdJPFrQ/OXmgoMxpkZUKrqXJjuX1nmgC4vhMh4qp+NCagh+ynmpKjBZp42LF7uAxZEk31
	 zL3DIaK/O6V4sweUoR1A3S621Gre7vk/H0dyz3hAagbwiQC9G541gVDsU7iYJgAQyKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113739;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=sU+9Qda2l1kEJSgwzkkXVgzPb7zmN3sW1pQPptUcfmQ=;
	b=vDXiVjBAQcDoA0hbx00awsVQhODOPMgHYuBKjXvStYwrA0kExkAPjjnWy64FgWKXoGaU
	 JPCcfqXi5PqK/1DshAdfkIQIIFQ8Vt40Mr+0scnLwBXO6qOxSXW8ebUFxkvNNUEZpTsRy
	 EKgdeT1S5UZhkJqjik7UlrwdivSUqu2za/1sFTOZJiO4F33d2kBBEMcxrOE0WQXeGqS8n
	 SJsOqkmezFbQONOZZIPmr/oxoWinHt9AOAAuP7nhYCEkwV+arPGXUZNR2wdwFkdmMSfib
	 sJlL5/IY89jOjhpBLP6LsaK9GhFtukoJDK0NOdk+eD8hZXpqSqHb26JcqADgWutGXSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ZeqH5ODw;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8400606A320
	for <ntfs@lists.linux.dev>; Tue,  1 Dec 2026 08:28:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8400606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ZeqH5ODw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=sU
	+9Qda2l1kEJSgwzkkXVgzPb7zmN3sW1pQPptUcfmQ=; b=ZeqH5ODwwoprCS957A
	HjqA1ck1BHBACu0tMdWBN3nHtEGU13i2WaQOPPKDsgTV/dvdO0Qm5IR1aBt5jZec
	nuy5npqRXvJ9CZTHoKInZ0Qx3mUg/TRBGpsaGfA890mPQGX/LuvsGBr2lbZ/LH0N
	6jAaSdYTqu/wYgPjegXBkc4WA=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD336owhQ5rlKDwLg--.51742S8;
	Tue, 01 Dec 2026 16:28:37 +0800 (CST)
From: Dandan Wu <dand_wu@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin12138@163.com
Cc: ntfs@lists.linux.dev,
	Dandan Wu <wudandan@kylinos.cn>,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v1 14/18] ntfs: trace volume synchronization, shutdown and errors
Date: Tue,  1 Dec 2026 16:27:20 +0800
Message-Id: <20261201082724.1167008-15-dand_wu@163.com>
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
X-CM-TRANSID:_____wD336owhQ5rlKDwLg--.51742S8
X-Coremail-Antispam: 1Uf129KBjvJXoW3JFy5WrWrArW8uryxXr4fXwb_yoW3tr13p3
	ZrAasxCr48Jr42gwsaqrW5tF4SvFyrCF4UKryUW347Aw4xtr1UGrWUKF1F9F9YkrZYkw1f
	XF4j93909FW7Zw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0piEdgQUUUUU=
X-CM-SenderInfo: xgdqvslzx6il2tof0z/xtbC6RXMZGsOhTWCAQAA3C

From: Dandan Wu <wudandan@kylinos.cn>

Trace sync_fs, shutdown and volume flag updates to relate volume-wide
state changes to file I/O failures. Record the configured error policy
and read-only state before handling an error. Error reports capture the
function and unexpanded format string, independently of printk limiting.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Dandan Wu <wudandan@kylinos.cn>
---
 fs/ntfs/debug.c      |   2 +
 fs/ntfs/ntfs_trace.h | 128 +++++++++++++++++++++++++++++++++++++++++++
 fs/ntfs/super.c      |  40 ++++++++++----
 3 files changed, 160 insertions(+), 10 deletions(-)

diff --git a/fs/ntfs/debug.c b/fs/ntfs/debug.c
index f241ebc97d37..4ff781b0fd10 100644
--- a/fs/ntfs/debug.c
+++ b/fs/ntfs/debug.c
@@ -6,6 +6,7 @@
  */
 #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
 #include "debug.h"
+#include "ntfs_trace.h"
 
 /*
  * __ntfs_warning - output a warning to the syslog
@@ -80,6 +81,7 @@ void __ntfs_error(const char *function, struct super_block *sb,
 	va_list args;
 	int flen = 0;
 
+	trace_ntfs_error(sb, function, fmt);
 	if (function)
 		flen = strlen(function);
 	va_start(args, fmt);
diff --git a/fs/ntfs/ntfs_trace.h b/fs/ntfs/ntfs_trace.h
index 1eae51f37450..42ea545c5e45 100644
--- a/fs/ntfs/ntfs_trace.h
+++ b/fs/ntfs/ntfs_trace.h
@@ -1383,6 +1383,134 @@ DEFINE_EVENT(ntfs_compress_block_class, name, \
 
 DEFINE_NTFS_COMPRESS_BLOCK_EVENT(ntfs_compress_write_block);
 
+DECLARE_EVENT_CLASS(ntfs_sync_class,
+	TP_PROTO(struct ntfs_volume *vol, int wait, int error),
+	TP_ARGS(vol, wait, error),
+	TP_STRUCT__entry(
+		__field(dev_t, dev)
+		__field(int, wait)
+		__field(int, error)
+	),
+	TP_fast_assign(
+		__entry->dev = vol->sb->s_dev;
+		__entry->wait = wait;
+		__entry->error = error;
+	),
+	TP_printk("dev %d:%d wait %d error %d",
+		  MAJOR(__entry->dev), MINOR(__entry->dev),
+		  __entry->wait, __entry->error)
+);
+
+#define DEFINE_NTFS_SYNC_EVENT(name) \
+DEFINE_EVENT(ntfs_sync_class, name, \
+	TP_PROTO(struct ntfs_volume *vol, int wait, int error), \
+	TP_ARGS(vol, wait, error))
+
+DEFINE_NTFS_SYNC_EVENT(ntfs_sync_fs_enter);
+DEFINE_NTFS_SYNC_EVENT(ntfs_sync_fs_exit);
+
+DECLARE_EVENT_CLASS(ntfs_shutdown_class,
+	TP_PROTO(struct ntfs_volume *vol, u32 flags, int error),
+	TP_ARGS(vol, flags, error),
+	TP_STRUCT__entry(
+		__field(dev_t, dev)
+		__field(u32, flags)
+		__field(int, error)
+	),
+	TP_fast_assign(
+		__entry->dev = vol->sb->s_dev;
+		__entry->flags = flags;
+		__entry->error = error;
+	),
+	TP_printk("dev %d:%d flags 0x%x error %d",
+		  MAJOR(__entry->dev), MINOR(__entry->dev),
+		  __entry->flags, __entry->error)
+);
+
+#define DEFINE_NTFS_SHUTDOWN_EVENT(name) \
+DEFINE_EVENT(ntfs_shutdown_class, name, \
+	TP_PROTO(struct ntfs_volume *vol, u32 flags, int error), \
+	TP_ARGS(vol, flags, error))
+
+DEFINE_NTFS_SHUTDOWN_EVENT(ntfs_shutdown_enter);
+DEFINE_NTFS_SHUTDOWN_EVENT(ntfs_shutdown_exit);
+
+DECLARE_EVENT_CLASS(ntfs_volume_flags_class,
+	TP_PROTO(struct ntfs_volume *vol, u16 set_bits, u16 clear_bits,
+		 bool dirty_if_errors, int error),
+	TP_ARGS(vol, set_bits, clear_bits, dirty_if_errors, error),
+	TP_STRUCT__entry(
+		__field(dev_t, dev)
+		__field(u16, set_bits)
+		__field(u16, clear_bits)
+		__field(bool, dirty_if_errors)
+		__field(int, error)
+	),
+	TP_fast_assign(
+		__entry->dev = vol->sb->s_dev;
+		__entry->set_bits = set_bits;
+		__entry->clear_bits = clear_bits;
+		__entry->dirty_if_errors = dirty_if_errors;
+		__entry->error = error;
+	),
+	TP_printk("dev %d:%d set_bits 0x%x clear_bits 0x%x dirty_if_errors %d error %d",
+		  MAJOR(__entry->dev), MINOR(__entry->dev),
+		  __entry->set_bits, __entry->clear_bits, __entry->dirty_if_errors,
+		 __entry->error)
+);
+
+#define DEFINE_NTFS_VOLUME_FLAGS_EVENT(name) \
+DEFINE_EVENT(ntfs_volume_flags_class, name, \
+	TP_PROTO(struct ntfs_volume *vol, u16 set_bits, u16 clear_bits, \
+		 bool dirty_if_errors, int error), \
+	TP_ARGS(vol, set_bits, clear_bits, dirty_if_errors, error))
+
+DEFINE_NTFS_VOLUME_FLAGS_EVENT(ntfs_volume_flags);
+
+DECLARE_EVENT_CLASS(ntfs_error_action_class,
+	TP_PROTO(struct ntfs_volume *vol, unsigned int on_errors, bool readonly),
+	TP_ARGS(vol, on_errors, readonly),
+	TP_STRUCT__entry(
+		__field(dev_t, dev)
+		__field(unsigned int, on_errors)
+		__field(bool, readonly)
+	),
+	TP_fast_assign(
+		__entry->dev = vol->sb->s_dev;
+		__entry->on_errors = on_errors;
+		__entry->readonly = readonly;
+	),
+	TP_printk("dev %d:%d on_errors 0x%x readonly %d",
+		  MAJOR(__entry->dev), MINOR(__entry->dev),
+		  __entry->on_errors, __entry->readonly)
+);
+
+#define DEFINE_NTFS_ERROR_ACTION_EVENT(name) \
+DEFINE_EVENT(ntfs_error_action_class, name, \
+	TP_PROTO(struct ntfs_volume *vol, unsigned int on_errors, bool readonly), \
+	TP_ARGS(vol, on_errors, readonly))
+
+DEFINE_NTFS_ERROR_ACTION_EVENT(ntfs_error_action);
+
+TRACE_EVENT(ntfs_error,
+	TP_PROTO(const struct super_block *sb, const char *function,
+		 const char *fmt),
+	TP_ARGS(sb, function, fmt),
+	TP_STRUCT__entry(
+		__field(dev_t, dev)
+		__string(function, function)
+		__string(format, fmt)
+	),
+	TP_fast_assign(
+		__entry->dev = sb ? sb->s_dev : 0;
+		__assign_str(function);
+		__assign_str(format);
+	),
+	TP_printk("dev %d:%d function %s format %s",
+		  MAJOR(__entry->dev), MINOR(__entry->dev),
+		  __get_str(function), __get_str(format))
+);
+
 #endif /* _NTFS_TRACE_H */
 
 #undef TRACE_INCLUDE_PATH
diff --git a/fs/ntfs/super.c b/fs/ntfs/super.c
index 39ff56cecf62..2c4c5c883e39 100644
--- a/fs/ntfs/super.c
+++ b/fs/ntfs/super.c
@@ -24,6 +24,7 @@
 #include "bitmap.h"
 #include "volume.h"
 #include "stream.h"
+#include "ntfs_trace.h"
 
 /* A global default upcase table and a corresponding reference count. */
 static __le16 *default_upcase;
@@ -430,6 +431,7 @@ void ntfs_handle_error(struct super_block *sb)
 {
 	struct ntfs_volume *vol = NTFS_SB(sb);
 
+	trace_ntfs_error_action(vol, vol->on_errors, sb_rdonly(sb));
 	if (sb_rdonly(sb))
 		return;
 
@@ -517,12 +519,16 @@ static int ntfs_write_volume_flags(struct ntfs_volume *vol,
 done:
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
+	trace_ntfs_volume_flags(vol, le16_to_cpu(set_bits),
+				le16_to_cpu(clear_bits), dirty_if_errors, err);
 	return err;
 }
 
@@ -2243,15 +2249,18 @@ int ntfs_force_shutdown(struct super_block *sb, u32 flags)
 	struct ntfs_volume *vol = NTFS_SB(sb);
 	int ret;
 
-	if (NVolShutdown(vol))
-		return 0;
+	trace_ntfs_shutdown_enter(vol, flags, 0);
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
@@ -2259,10 +2268,14 @@ int ntfs_force_shutdown(struct super_block *sb, u32 flags)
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
+	trace_ntfs_shutdown_exit(vol, flags, ret);
+	return ret;
 }
 
 static void ntfs_shutdown(struct super_block *sb)
@@ -2276,11 +2289,16 @@ static int ntfs_sync_fs(struct super_block *sb, int wait)
 	struct ntfs_volume *vol = NTFS_SB(sb);
 	int ret, err = 0;
 
-	if (NVolShutdown(vol))
-		return -EIO;
+	trace_ntfs_sync_fs_enter(vol, wait, 0);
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
@@ -2306,6 +2324,8 @@ static int ntfs_sync_fs(struct super_block *sb, int wait)
 	ret = blkdev_issue_flush(sb->s_bdev);
 	if (ret && !err)
 		err = ret;
+trace_out:
+	trace_ntfs_sync_fs_exit(vol, wait, err);
 	return err;
 }
 

