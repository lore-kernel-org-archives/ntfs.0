Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796783871;
	b=rMrwa4mjZqqJwGwKPXQshw51boJLwaGkDbLcaSEMC37lj2K3myCIIoCyZMpvHO8NJQlk
	 CpVJOaIHVQPNFM05wtCHeAawCZ+2BmBL2kCFfkDzqMyJs439kGaYf7SzsSWr6bfEKr4cP
	 Ki1MvyqJ8JkxrNXsdmp5L2SeYadKkCO4N91/qyfXt9TwYXnzA7LaAY5tH++N+/scUDRay
	 gXLRjz8iAq+x0W4Iz7BZAI9C1DCvhHP1XTuRxsUzGL2Uas5LZGHZHghe9tbmWJ8qxuFOs
	 7G2WWBCAGi6M49cDQcmmyDzWPwbjNX61sycuPFgyKLgps0bXdwvrzEC0slf59Rkw/UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796783871;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=cke3XfkhgjEzM1EChnfIKm0GCSs9xlS46GTRKyZR1UA=;
	b=Kl7ZXzAMZydWjapSYYnBnYE31QCGchXWGQYcrrSGJit7vy+j597wTrPkIw2txIwRKs/i
	 gm9lTM0XfhqmLcHpwoS99rNCt0nQ4xVNWh/iAbrCv6qU16Vg+CwcoqFNFVqy/8Y5vtJxf
	 GEXOMAj9M3gdUq4XtLal4KPxvj+UZyq5RNA1hmzWIjWI5wpVDiCb1RkTlZICQmQPpm+eW
	 NoGJi5Jd4icaq3JdG7Ur14MYtzuI2dHWD/78ZM7OJxMZ+1Ue4HHpDhgJEpFGbARQSMmX8
	 P7xiAEsbNjD+gGqXf1oJJwvzFzmXWF6AfNVMdDd6xgqW+j09+h/7+opNtSxfsGUWGew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=oX95pBSg;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44307606A32F
	for <ntfs@lists.linux.dev>; Wed,  9 Dec 2026 02:37:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44307606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=oX95pBSg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=ck
	e3XfkhgjEzM1EChnfIKm0GCSs9xlS46GTRKyZR1UA=; b=oX95pBSgzxuVbCr9Dc
	l45cqegsoB/AVZfF/K5+gm82TTQnx9CIJxDSwm2/pN4J3Q0uSJ+ujf0Wy6B857OZ
	2dWFU4XSHdKAT03HeDIAAkra6TWWCiMFZs7mLvjfoAVLfyVQCzYNFIkAeUnKg1qh
	uoj8y2w936ZGm9YOaq/jDAUp8=
Received: from localhost.localdomain (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgDHAXXwvhhrf2h+Jg--.9652S8;
	Wed, 09 Dec 2026 10:37:42 +0800 (CST)
From: Dandan Wu <dand_wu@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin12138@163.com
Cc: ntfs@lists.linux.dev,
	Dandan Wu <wudandan@kylinos.cn>,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v2 14/16] ntfs: trace named stream operations and validation
Date: Wed,  9 Dec 2026 10:36:08 +0800
Message-Id: <20261209023610.1469006-15-dand_wu@163.com>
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
X-CM-TRANSID:PCgvCgDHAXXwvhhrf2h+Jg--.9652S8
X-Coremail-Antispam: 1Uf129KBjvJXoWxZFyDGr1DZF4rZry5GryDZFb_yoW7Jr4xpF
	yxA34fKw43JF17tws3tw4YqryF9w1xCw4UKry7J3srAws2qr15KF17KF1v9F1ft3y8X34r
	XF4UCw43uryUX37anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j2BT5UUUUU=
X-CM-SenderInfo: xgdqvslzx6il2tof0z/xtbC6hbNZWsYvvaOHgAA3-

From: Dandan Wu <wudandan@kylinos.cn>

Trace stream creation and removal requests and inode validation results.
Record creation through both pathname and stream-write ioctl interfaces;
writes to existing streams do not emit a creation event. UTF-16LE names
distinguish streams sharing an MFT record.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Dandan Wu <wudandan@kylinos.cn>
---
 fs/ntfs/named_stream.c | 35 +++++++++++++++++++++++++----------
 fs/ntfs/ntfs_trace.h   | 36 ++++++++++++++++++++++++++++++++++++
 2 files changed, 61 insertions(+), 10 deletions(-)

diff --git a/fs/ntfs/named_stream.c b/fs/ntfs/named_stream.c
index 8d5c8a32741d..0ed0ffbd7ad5 100644
--- a/fs/ntfs/named_stream.c
+++ b/fs/ntfs/named_stream.c
@@ -18,6 +18,7 @@
 #include "ntfs.h"
 #include "stream.h"
 #include "time.h"
+#include "ntfs_trace.h"
 
 #define NTFS_STREAM_MAX_IO	(16 * 1024 * 1024)
 
@@ -144,29 +145,40 @@ int ntfs_stream_inode_validate(struct inode *vi)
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
+	trace_ntfs_stream_validate(ni, err);
+	return err;
 }
 
 /*
@@ -652,6 +664,7 @@ struct inode *ntfs_create_named_stream(const struct mnt_idmap *idmap,
 			err = -EIO;
 			goto out_put_ctx;
 		}
+		trace_ntfs_stream_create(base_ni, stream_name, stream_len);
 		err = ntfs_attr_add(base_ni, AT_DATA, stream_name, stream_len,
 				NULL, 0);
 		if (!err) {
@@ -1129,6 +1142,7 @@ int ntfs_remove_named_stream(struct ntfs_inode *ni, __le16 *uname,
 
 	if (!ni || !uname || uname_len == 0)
 		return -EINVAL;
+	trace_ntfs_stream_remove(ni, uname, uname_len);
 	if (NVolShutdown(ni->vol))
 		return -EIO;
 	if ((ni->flags & FILE_ATTR_READONLY) ||
@@ -1301,6 +1315,7 @@ static int ntfs_stream_ioctl_get_inode(struct inode *base_vi, __le16 *sname,
 	err = ntfs_attr_lookup(AT_DATA, sname, sname_len, IGNORE_CASE,
 			0, NULL, 0, ctx);
 	if (err == -ENOENT && create) {
+		trace_ntfs_stream_create(base_ni, sname, sname_len);
 		err = ntfs_attr_add(base_ni, AT_DATA, sname, sname_len,
 				NULL, 0);
 		if (!err) {
diff --git a/fs/ntfs/ntfs_trace.h b/fs/ntfs/ntfs_trace.h
index 7e44596eaa13..912b15022ce2 100644
--- a/fs/ntfs/ntfs_trace.h
+++ b/fs/ntfs/ntfs_trace.h
@@ -349,6 +349,11 @@ DEFINE_EVENT(ntfs_inode_error_class, ntfs_update_mapping_pairs_exit,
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
@@ -1428,6 +1433,37 @@ TRACE_EVENT(ntfs_error,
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

