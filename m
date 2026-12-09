Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796783871;
	b=KZJqdPbH90YxnBgy6qBlhrIUC/PoQ686kvLisvf42E5jhZkM71ZKnmaZZTxNyhxDMXGR
	 D2me8jbJp0s+ndpI3fUccCvaYR9rUkWVH6SRADHlZf1evkZNSA+qCzr5LVSpPadujOwiz
	 sjELlzhoxq0Np1GUSiquOK9/RzyMmBBNXauoqQQQuTQZfpvwTTRIMhr/92NuOWM1RUTgy
	 raNfxjcFK26UVUaKwcm/a+B2PkcVXDwoumbA/joFvqV+uX1FrBFVfw+lSM9wIKzhpve0P
	 f6BiUZ7T2Z3nDTah4IwIIaf1kJLX9ego0lyJU24q0o2WfTYzwL3C9358PdhIBKG4lvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796783871;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=0JPsOPDCq7XgxOLHyU5tE72juJbw0hhJmJ9E9jWGoeI=;
	b=t6JBNtSvPX8nn2wX17euON/de2VtSzdT1qkJbyoVM76KAwC96kRxi6FJHFRuBw1+T84r
	 ZdVln3fHP8hefSa+Tkvmxq+QYY5b4uQjuxUOaSqSYIZjc/FVScozrga8PUXAweP7mWYXU
	 Ey++vULwsA9lqeIxFHzW4ox1a3ShacqEAY/WQw/JzBopW6Ws3cRvUio3Bx2fHhpqR4CcX
	 Bp7/Ex1Rzw3yVqMPt4rjmYt5zrYmKpne3DXeixLIhUoCwckAOsdwyB2+zcjrh+ubqC0iR
	 NwyOGSSjsy2qGX+Ks3mIF9GThZtPka3NPHt5QQcuUEmu+zKUBqi4BqF1X4r9yPStY6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=a7jZMmCj;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60CE9606A333
	for <ntfs@lists.linux.dev>; Wed,  9 Dec 2026 02:37:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60CE9606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=a7jZMmCj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=0J
	PsOPDCq7XgxOLHyU5tE72juJbw0hhJmJ9E9jWGoeI=; b=a7jZMmCj0rlqaM9JDN
	LFUthk/dcU/+ir5dr3H5YoUKmFOZ8i7HpuId/vjzsSzUMoB4xjMyrx/Mws+7UYcG
	oMv2HHVzFOuDZEo7AYF6DhvJ6DetCJt8k9+UjchMnZigMKTo4irNSRepmsWSKxs8
	MNzkc6rdmlmc+jqe2HmjBRAkc=
Received: from localhost.localdomain (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgDHAXXwvhhrf2h+Jg--.9652S6;
	Wed, 09 Dec 2026 10:37:40 +0800 (CST)
From: Dandan Wu <dand_wu@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin12138@163.com
Cc: ntfs@lists.linux.dev,
	Dandan Wu <wudandan@kylinos.cn>,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v2 12/16] ntfs: trace volume synchronization, shutdown and errors
Date: Wed,  9 Dec 2026 10:36:06 +0800
Message-Id: <20261209023610.1469006-13-dand_wu@163.com>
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
X-CM-TRANSID:PCgvCgDHAXXwvhhrf2h+Jg--.9652S6
X-Coremail-Antispam: 1Uf129KBjvJXoW3Xw1xWFWxAry5Aw48Jw17trb_yoWxKw48p3
	ZrAas3Gr48Jr42v39aq3yFgF4fZa4fCF4UKryUW347Zw4xtr1DGr4UtFy09asYkryqk34f
	XF4j93909ay7Zr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jUXocUUUUU=
X-CM-SenderInfo: xgdqvslzx6il2tof0z/xtbC6RXNZWsYvvWVqAAA3R

From: Dandan Wu <wudandan@kylinos.cn>

Trace sync_fs, shutdown and volume flag changes with their results.
Record the error policy and read-only state before handling an error.
Error events carry the calling function and unexpanded format string
and are emitted before printk rate limiting.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Dandan Wu <wudandan@kylinos.cn>
---
 fs/ntfs/debug.c      |   2 +
 fs/ntfs/ntfs_trace.h | 118 +++++++++++++++++++++++++++++++++++++++++++
 fs/ntfs/super.c      |  39 ++++++++++----
 3 files changed, 149 insertions(+), 10 deletions(-)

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
index 27aafc193a17..a9e7e466e650 100644
--- a/fs/ntfs/ntfs_trace.h
+++ b/fs/ntfs/ntfs_trace.h
@@ -1284,6 +1284,124 @@ TRACE_EVENT(ntfs_compress_write_block,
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
+TRACE_EVENT(ntfs_error_action,
+	TP_PROTO(struct ntfs_volume *vol),
+	TP_ARGS(vol),
+	TP_STRUCT__entry(
+		__field(dev_t, dev)
+		__field(unsigned int, on_errors)
+		__field(bool, readonly)
+	),
+	TP_fast_assign(
+		__entry->dev = vol->sb->s_dev;
+		__entry->on_errors = vol->on_errors;
+		__entry->readonly = sb_rdonly(vol->sb);
+	),
+	TP_printk("dev %d:%d on_errors 0x%x readonly %d",
+		  MAJOR(__entry->dev), MINOR(__entry->dev),
+		  __entry->on_errors, __entry->readonly)
+);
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
index 39ff56cecf62..8fa2f6e1e4e1 100644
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
 
+	trace_ntfs_error_action(vol);
 	if (sb_rdonly(sb))
 		return;
 
@@ -517,12 +519,15 @@ static int ntfs_write_volume_flags(struct ntfs_volume *vol,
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
+	trace_ntfs_volume_flags(vol, set_bits, clear_bits, dirty_if_errors, err);
 	return err;
 }
 
@@ -2243,15 +2248,18 @@ int ntfs_force_shutdown(struct super_block *sb, u32 flags)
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
@@ -2259,10 +2267,14 @@ int ntfs_force_shutdown(struct super_block *sb, u32 flags)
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
@@ -2276,11 +2288,16 @@ static int ntfs_sync_fs(struct super_block *sb, int wait)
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
@@ -2306,6 +2323,8 @@ static int ntfs_sync_fs(struct super_block *sb, int wait)
 	ret = blkdev_issue_flush(sb->s_bdev);
 	if (ret && !err)
 		err = ret;
+trace_out:
+	trace_ntfs_sync_fs_exit(vol, err);
 	return err;
 }
 

