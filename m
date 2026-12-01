Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796113803;
	b=O3Em+3U4w6/EdJ3+4FE8imDZKzUCLkFvfEZFxr2FhoexUSytM8f6uPjlhDl+KpIhy6R/
	 u9N1J5Uyk8ZnHxZo7RP8K4X0AKpTaGiEgR/pGEyU0RMEnAnOQuekwAE5ws6xhUi3cH34Q
	 FU6V8YFmYfwqlaHTu9ieAW3mbZ0KjU+9S/Zh6wicALUobv2ol0ntDhT1HLRGAQ5XP4+zo
	 96kXkmRealH7rw3cAqntBB5QqJ92mGz0U4XQrCGSngDmFJJQ0bhr9GeJCuC9zyz91yYlK
	 xPElHVXn65TjXSoJAnK3gPfW04ccjRSQXdCQH2PpSHk6NPC8nELOnZS0bcLTCkOY1kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113803;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=TZMjijpFvcGMWxXNO4p6Nl/2UuVur2oj3Ip8TQrPwj8=;
	b=D4EJjTbC1/fkKdF5JxMlDsnxD6DbFP+ym3FByac9iQqR2eYZnSd4GNE2AbTqK91o2VUM
	 8udFkk3XP6G21LrGhRNR5vITNGV+ehHQKMAIDK5T6EgyMmnI1NH6xZ1mcv+OM1lm8EL2f
	 PlIUguHSMKHtH33GLNP4iA81RG+Ed/Td4RNx2LHuG4Be12mdBFKflzWcjH18t/N2d1j91
	 6E2kyKlnVt9rx/VxQV9yeRKjwlpzEJ04pw40XeNyLVvuPUOOsIkZwWiWnqftKRPTCrtSy
	 VAMWpzoCGLv+RCOuI+o13SlbmQm0Wba9mdrQ+wd9N9zXvT+5S9iy87bK0Kga6sHw8cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=TG2xqOhJ;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A87C606A320
	for <ntfs@lists.linux.dev>; Tue,  1 Dec 2026 08:30:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A87C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=TG2xqOhJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=TZ
	MjijpFvcGMWxXNO4p6Nl/2UuVur2oj3Ip8TQrPwj8=; b=TG2xqOhJS8B/mfBNBk
	6l9lrGc9zyya3u2AEm/RwsEbm7bAf3pFh28JjUizbOtebbdVcfxrn/YHQ56wBNsM
	Sn9bX2vnWiYcvDQXCaFa05RxPSxiTfBYr8DE5X/Upb5/+2+z6daDUl8ACTNNUduP
	qVGlkSVAKcdKK33bZPbDFzJig=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wD3j4ZyhQ5ryIYoLQ--.27921S2;
	Tue, 01 Dec 2026 16:29:39 +0800 (CST)
From: Dandan Wu <dand_wu@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin12138@163.com
Cc: ntfs@lists.linux.dev,
	Dandan Wu <wudandan@kylinos.cn>,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v1 16/18] ntfs: trace named stream operations and validation
Date: Tue,  1 Dec 2026 16:27:22 +0800
Message-Id: <20261201082724.1167008-17-dand_wu@163.com>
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
X-CM-TRANSID:_____wD3j4ZyhQ5ryIYoLQ--.27921S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3Xw43WF4kAF1xZw18KFyUKFg_yoW7Wr43pF
	97Z3WfKw4xJrnrtws3tw4YvryY93ykCw4UKrnxW3srAws2qr15KF47Kr10gryft39Yq34r
	XF45C39xuF15X3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0piknYOUUUUU=
X-CM-SenderInfo: xgdqvslzx6il2tof0z/xtbC6hPbc2sOhXN4twAA3N

From: Dandan Wu <wudandan@kylinos.cn>

Trace named-stream operations with UTF-16LE names to distinguish streams
sharing an MFT record. Record path-based creation requests after base
lookup and permission checks, removal requests from path and ioctl
operations, and inode validation results. Creation via ioctl does not
emit the creation event.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Dandan Wu <wudandan@kylinos.cn>
---
 fs/ntfs/named_stream.c | 34 ++++++++++++++++-------
 fs/ntfs/ntfs_trace.h   | 63 ++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 87 insertions(+), 10 deletions(-)

diff --git a/fs/ntfs/named_stream.c b/fs/ntfs/named_stream.c
index 8d5c8a32741d..f5065db25126 100644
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
@@ -620,6 +632,7 @@ struct inode *ntfs_create_named_stream(const struct mnt_idmap *idmap,
 	}
 
 	base_ni = NTFS_I(base_vi);
+	trace_ntfs_stream_create(base_ni, stream_name, stream_len);
 	mutex_lock(&base_ni->mrec_lock);
 	if (NVolShutdown(base_ni->vol)) {
 		err = -EIO;
@@ -1129,6 +1142,7 @@ int ntfs_remove_named_stream(struct ntfs_inode *ni, __le16 *uname,
 
 	if (!ni || !uname || uname_len == 0)
 		return -EINVAL;
+	trace_ntfs_stream_remove(ni, uname, uname_len);
 	if (NVolShutdown(ni->vol))
 		return -EIO;
 	if ((ni->flags & FILE_ATTR_READONLY) ||
diff --git a/fs/ntfs/ntfs_trace.h b/fs/ntfs/ntfs_trace.h
index 1cf3169e7c8d..ccc150c6b512 100644
--- a/fs/ntfs/ntfs_trace.h
+++ b/fs/ntfs/ntfs_trace.h
@@ -1535,6 +1535,69 @@ TRACE_EVENT(ntfs_error,
 		  __get_str(function), __get_str(format))
 );
 
+DECLARE_EVENT_CLASS(ntfs_stream_name_class,
+	TP_PROTO(struct ntfs_inode *ni, const __le16 *name, u32 name_len),
+	TP_ARGS(ni, name, name_len),
+	TP_STRUCT__entry(
+		__field(dev_t, dev)
+		__field(u64, ino)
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
+#define DEFINE_NTFS_STREAM_NAME_EVENT(event) \
+DEFINE_EVENT(ntfs_stream_name_class, event, \
+	TP_PROTO(struct ntfs_inode *ni, const __le16 *name, u32 name_len), \
+	TP_ARGS(ni, name, name_len))
+
+DEFINE_NTFS_STREAM_NAME_EVENT(ntfs_stream_create);
+DEFINE_NTFS_STREAM_NAME_EVENT(ntfs_stream_remove);
+
+DECLARE_EVENT_CLASS(ntfs_stream_validate_class,
+	TP_PROTO(struct ntfs_inode *ni, int error),
+	TP_ARGS(ni, error),
+	TP_STRUCT__entry(
+		__field(dev_t, dev)
+		__field(u64, ino)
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
+#define DEFINE_NTFS_STREAM_VALIDATE_EVENT(name) \
+DEFINE_EVENT(ntfs_stream_validate_class, name, \
+	TP_PROTO(struct ntfs_inode *ni, int error), \
+	TP_ARGS(ni, error))
+
+DEFINE_NTFS_STREAM_VALIDATE_EVENT(ntfs_stream_validate);
+
 #endif /* _NTFS_TRACE_H */
 
 #undef TRACE_INCLUDE_PATH

