Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797226734;
	b=MuIp9vOwmeEf9pRZmNoAgxXcDYqtERLszEGVJmEWoe7twwv3GpiJ+WMx52gV4ASy6l/S
	 FUriJBLEEw9pEe1X265813dhqOsPBIKBtjikwE1BJzXxCqIR2jbS1IoJ9+ofBwCGHib5n
	 BetAvTdVehAXhT0u11C8yqtNC0TleEno+qA2JyHzIGyE6rAGk2sMPzEbDxv6PpUWBXRoQ
	 lt3bHb49J1NihG5Nk1FjXDgGvOx94agoTjpDMyoln5qxZaWs+w2fcQieoYev7Bl2hkXlt
	 Qyj534ZDD+Cj7edAXY53Ej9DlwH5i2QgiH29D5EjfMg94FXy/ysvEJ44/Qfem5q7Btg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797226734;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=ZV35+UTinaUQvN531CxGhUFBT/zy3FQ4CW23OrXJ8uI=;
	b=cjHXrX0sN9/Q0JW4VnUdVLCDqL98+dhVEaCH3mHTj+SwkP1yIx7Vn5HbvOiBzC4jdMfu
	 sptwZVMy3fuZQycz4bcjHRKeOLvkjW6ZcJFLPjyP3PFW3u6Mfb8b3wELWFBPgb7t3L8j0
	 vDwWi8IKoMhCumeK1Gi+GLDLRWW8yUCsOoJ9nv0EJQhwfrIZQK9BWWhu/bZjDATBBypA8
	 /4k29OHZHZuabYvPANVIHhj3NQnrhdVrs6kKHYqNtavUR4bBsne68Dua782hOGZqMJI1y
	 9G+TqxcLdwGkN8+DQdUvgLmkZ3vRFRpSEu3FV+zGo660T7ebFF3yJJviGzE9ThFhWoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=R8PcXsT1;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF88E606A32C
	for <ntfs@lists.linux.dev>; Mon, 14 Dec 2026 05:38:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF88E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=R8PcXsT1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=ZV
	35+UTinaUQvN531CxGhUFBT/zy3FQ4CW23OrXJ8uI=; b=R8PcXsT19ThqTp9WAH
	BTqJpeUSwnkGpVtwzVjgmnxRZO7FnfslUwx8BYx2PiZMwLbseAdmY0s20FGRucpD
	pV92SArL0liwzM0pCZPcpTEZ0uk3XoD4Pv9lEJXk0htPL+Bo9uT687oBOPVuN9uw
	PA+tv6NzHbxvyUMnYPPzRU6g8=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wDnf8fbgB9rYP9BOw--.59679S8;
	Mon, 14 Dec 2026 13:38:41 +0800 (CST)
From: Dandan Wu <dand_wu@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin12138@163.com
Cc: ntfs@lists.linux.dev,
	dand_wu@163.com,
	Dandan Wu <wudandan@kylinos.cn>,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v3 14/16] ntfs: trace named stream operations and validation
Date: Mon, 14 Dec 2026 13:37:13 +0800
Message-Id: <20261214053715.1367049-15-dand_wu@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261214053715.1367049-1-dand_wu@163.com>
References: <20261214053715.1367049-1-dand_wu@163.com>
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
X-CM-TRANSID:_____wDnf8fbgB9rYP9BOw--.59679S8
X-Coremail-Antispam: 1Uf129KBjvJXoWxKrWDCFW5tr15tw18AF1rtFb_yoWxJFy7pF
	97Aas3KwsrJFy7tws3tw4jqryF9wn7Cw4UKry7XwnrAws2qr15KF17Kr109F1ftrW0q34r
	XF4jkw43uryUX3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zMg4fAUUUUU=
X-CM-SenderInfo: xgdqvslzx6il2tof0z/xtbC6QH6kmsfgOE2xgAA3l

From: Dandan Wu <wudandan@kylinos.cn>

Trace stream creation and removal requests and inode validation failures.
Record creation through both pathname and stream-write ioctl interfaces;
writes to existing streams do not emit a creation event. UTF-16LE names
distinguish streams sharing an MFT record.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Dandan Wu <wudandan@kylinos.cn>
---
 fs/ntfs/named_stream.c | 36 ++++++++++++++++++++++++++----------
 fs/ntfs/ntfs_trace.h   | 36 ++++++++++++++++++++++++++++++++++++
 2 files changed, 62 insertions(+), 10 deletions(-)

diff --git a/fs/ntfs/named_stream.c b/fs/ntfs/named_stream.c
index b866f8c54702..ba6ddb117fb4 100644
--- a/fs/ntfs/named_stream.c
+++ b/fs/ntfs/named_stream.c
@@ -15,12 +15,13 @@
 #include "dir.h"
 #include "iomap.h"
 #include "mft.h"
 #include "ntfs.h"
 #include "stream.h"
 #include "time.h"
+#include "ntfs_trace.h"
 
 #define NTFS_STREAM_MAX_IO	(16 * 1024 * 1024)
 
 /*
  * ntfs_check_stream_name() - Validate a named-stream name
  * @name: UTF-16LE stream name
@@ -141,35 +142,47 @@ int ntfs_stream_inode_validate(struct inode *vi)
 {
 	struct ntfs_inode *ni = NTFS_I(vi);
 	struct ntfs_inode *base_ni;
 	struct ntfs_attr_search_ctx *ctx;
 	int err;
 
-	if (!ntfs_inode_is_named_stream(ni) || ni->nr_extents != -1)
-		return -EINVAL;
+	if (!ntfs_inode_is_named_stream(ni) || ni->nr_extents != -1) {
+		err = -EINVAL;
+		goto trace_out;
+	}
 
 	base_ni = ni->ext.base_ntfs_ino;
 	lockdep_assert_held(&base_ni->mrec_lock);
-	if (NVolShutdown(base_ni->vol))
-		return -EIO;
+	if (NVolShutdown(base_ni->vol)) {
+		err = -EIO;
+		goto trace_out;
+	}
 	if (!NInoStreamUnlinked(ni) &&
 	    (!vi->i_nlink || !VFS_I(base_ni)->i_nlink ||
-	     NInoBeingDeleted(base_ni)))
-		return -ESTALE;
+	     NInoBeingDeleted(base_ni))) {
+		err = -ESTALE;
+		goto trace_out;
+	}
 
 	ctx = ntfs_attr_get_search_ctx(base_ni, NULL);
-	if (IS_ERR(ctx))
-		return PTR_ERR(ctx);
+	if (IS_ERR(ctx)) {
+		err = PTR_ERR(ctx);
+		goto trace_out;
+	}
 	err = ntfs_attr_lookup(AT_DATA, ni->name, ni->name_len,
 			CASE_SENSITIVE, 0, NULL, 0, ctx);
 	ntfs_attr_put_search_ctx(ctx);
 	if (err)
-		return err;
+		goto trace_out;
 
 	ntfs_stream_inode_refresh(vi);
-	return 0;
+	err = 0;
+trace_out:
+	if (err)
+		trace_ntfs_stream_validate(ni, err);
+	return err;
 }
 
 /*
  * ntfs_stream_unlinked() - Check a cached stream's deferred-unlink state
  * @base_ni: base inode containing the stream
  * @name: UTF-16LE stream name
@@ -649,12 +662,13 @@ struct inode *ntfs_create_named_stream(const struct mnt_idmap *idmap,
 			err = -EEXIST;
 	} else if (err == -ENOENT) {
 		if (NVolShutdown(base_ni->vol)) {
 			err = -EIO;
 			goto out_put_ctx;
 		}
+		trace_ntfs_stream_create(base_ni, stream_name, stream_len);
 		err = ntfs_attr_add(base_ni, AT_DATA, stream_name, stream_len,
 				NULL, 0);
 		if (!err) {
 			stream_created = true;
 			mark_mft_record_dirty(base_ni);
 		}
@@ -1126,12 +1140,13 @@ int ntfs_remove_named_stream(struct ntfs_inode *ni, __le16 *uname,
 	struct inode *attr_vi;
 	struct ntfs_inode *attr_ni;
 	int err;
 
 	if (!ni || !uname || uname_len == 0)
 		return -EINVAL;
+	trace_ntfs_stream_remove(ni, uname, uname_len);
 	if (NVolShutdown(ni->vol))
 		return -EIO;
 	if ((ni->flags & FILE_ATTR_READONLY) ||
 	    IS_APPEND(VFS_I(ni)) || IS_IMMUTABLE(VFS_I(ni)))
 		return -EPERM;
 	if (!(ni->vol->vol_flags & VOLUME_IS_DIRTY)) {
@@ -1298,12 +1313,13 @@ static int ntfs_stream_ioctl_get_inode(struct inode *base_vi, __le16 *sname,
 		goto out_unlock;
 	}
 
 	err = ntfs_attr_lookup(AT_DATA, sname, sname_len, IGNORE_CASE,
 			0, NULL, 0, ctx);
 	if (err == -ENOENT && create) {
+		trace_ntfs_stream_create(base_ni, sname, sname_len);
 		err = ntfs_attr_add(base_ni, AT_DATA, sname, sname_len,
 				NULL, 0);
 		if (!err) {
 			created = true;
 			mark_mft_record_dirty(base_ni);
 		}
diff --git a/fs/ntfs/ntfs_trace.h b/fs/ntfs/ntfs_trace.h
index f2b43ef01171..c787d9e2bb3d 100644
--- a/fs/ntfs/ntfs_trace.h
+++ b/fs/ntfs/ntfs_trace.h
@@ -332,12 +332,17 @@ DEFINE_EVENT(ntfs_inode_error_class, ntfs_attr_truncate_exit,
 
 DEFINE_EVENT(ntfs_inode_error_class, ntfs_update_mapping_pairs_exit,
 	TP_PROTO(struct ntfs_inode *ni, int error),
 	TP_ARGS(ni, error)
 );
 
+DEFINE_EVENT(ntfs_inode_error_class, ntfs_stream_validate,
+	TP_PROTO(struct ntfs_inode *ni, int error),
+	TP_ARGS(ni, error)
+);
+
 DECLARE_EVENT_CLASS(ntfs_iget_class,
 	TP_PROTO(struct super_block *sb, const struct ntfs_attr *attr,
 		 bool new_inode, int error),
 	TP_ARGS(sb, attr, new_inode, error),
 	TP_STRUCT__entry(
 		__field(u64, ino)
@@ -1409,12 +1414,43 @@ TRACE_EVENT(ntfs_error,
 	TP_printk("dev %d:%d on_errors 0x%x readonly %d function %s format %s",
 		  MAJOR(__entry->dev), MINOR(__entry->dev),
 		  __entry->on_errors, __entry->readonly,
 		  __get_str(function), __get_str(format))
 );
 
+DECLARE_EVENT_CLASS(ntfs_stream_create_class,
+	TP_PROTO(struct ntfs_inode *ni, const __le16 *name, u32 name_len),
+	TP_ARGS(ni, name, name_len),
+	TP_STRUCT__entry(
+		__field(u64, ino)
+		__field(dev_t, dev)
+		__dynamic_array(u8, name, name_len * sizeof(__le16))
+	),
+	TP_fast_assign(
+		__entry->dev = ni->vol->sb->s_dev;
+		__entry->ino = ni->mft_no;
+		if (name_len)
+			memcpy(__get_dynamic_array(name), name,
+			       name_len * sizeof(__le16));
+	),
+	TP_printk("dev %d:%d ino 0x%llx name %s",
+		  MAJOR(__entry->dev), MINOR(__entry->dev), __entry->ino,
+		  __print_hex_str(__get_dynamic_array(name),
+				  __get_dynamic_array_len(name)))
+);
+
+DEFINE_EVENT(ntfs_stream_create_class, ntfs_stream_create,
+	TP_PROTO(struct ntfs_inode *ni, const __le16 *name, u32 name_len),
+	TP_ARGS(ni, name, name_len)
+);
+
+DEFINE_EVENT(ntfs_stream_create_class, ntfs_stream_remove,
+	TP_PROTO(struct ntfs_inode *ni, const __le16 *name, u32 name_len),
+	TP_ARGS(ni, name, name_len)
+);
+
 #endif /* _NTFS_TRACE_H */
 
 #undef TRACE_INCLUDE_PATH
 #define TRACE_INCLUDE_PATH .
 #undef TRACE_INCLUDE_FILE
 #define TRACE_INCLUDE_FILE ntfs_trace

