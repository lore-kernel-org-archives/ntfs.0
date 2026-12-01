Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796113737;
	b=JaX2LnV+LGM3CRbHSCuuoRNlHRpkYwEkS6TtjCnJHzMa1ej7SS2nLY+j21od/XxQ4php
	 hYbT54JeeJZKlanEUPTmhYZBPpSZogIP3ndOTnEKvyIxRJv7+K6kou6vlkJou6rlpuyph
	 hE+Ct6qsl4hTFNsICJtXZ+UlQ6UipqVFe7lotchyGw5WbcnVo4/MxkKHMJNDsjYoXqz4x
	 j9aFZVQNLOrhdiUHSEw+9xW3UxNTqbDBQnxMG7VkealCPt4o+oZNNA4WahdgJvtEJiFIq
	 wffYfwtJ+SmVyEuHKPPpKE8wO915LjCE+aeV7OQ2DXM5YKdueBXrMO1inuK5Wrm4+mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113737;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=eTprDeyza6RddsKzTw2L8cv10WBUI51/8g3K4L2EH40=;
	b=qcwM78KIprZyqZHCiz1sp8c9tdvPkn43MS7rUmocBu7lpvbiB7xQSFX2Pr4denz7iuga
	 6+ALhv7+0MnTwIFL37Zg4fXT6XfukCJGSl7xCCzXAG6uBTMR9e8GQ94u0YGAFvb5Zj8TF
	 LvWo9xxoPUm1ziRU5WzTUM+QLOOBMmnjB0HxiFFp74nk+CEgNO7nqAhrHOjxtFJvCaHF3
	 jQNEZAxTXY7aOo45IM6rWXcBj6ITx1Pn40lm1tqsj1nqyMJ0245p6lBjTomScmBqFtO/a
	 NqM5hrtE7QfpuVXmx6EanH+6rmZ/D35TE71PG3ZDiysrV3kjChb3a/UpYsa1QV3eIYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=aHW8bBen;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23920606A32A
	for <ntfs@lists.linux.dev>; Tue,  1 Dec 2026 08:28:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23920606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=aHW8bBen
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=eT
	prDeyza6RddsKzTw2L8cv10WBUI51/8g3K4L2EH40=; b=aHW8bBenhM91/DZA8B
	OusrZo2l/5y8s8TbDScqLt0PZyXRZMF1MehrxyXR9nJo4YM94zekbFI/ffym8GdN
	krV3TFg8V1nPRg7XhiFddths0mPoXya4/0wMV/6ALRmT2LUALh6jyF2LvLcBOG+l
	Kq3QeUJB8kvlI/lacZUH8NSGs=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD336owhQ5rlKDwLg--.51742S3;
	Tue, 01 Dec 2026 16:28:34 +0800 (CST)
From: Dandan Wu <dand_wu@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin12138@163.com
Cc: ntfs@lists.linux.dev,
	Dandan Wu <wudandan@kylinos.cn>,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v1 09/18] ntfs: trace attribute lookup, resizing and residency changes
Date: Tue,  1 Dec 2026 16:27:15 +0800
Message-Id: <20261201082724.1167008-10-dand_wu@163.com>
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
X-CM-TRANSID:_____wD336owhQ5rlKDwLg--.51742S3
X-Coremail-Antispam: 1Uf129KBjvAXoW3ur17Cry3Jr48Cr48ur4xtFb_yoW8JFy7Ko
	ZxAFZ09w4v9r1jvw4vk3WkG3s5XasxKr4fJw45XrWYkan7Ka4UAw1rAw45GayY93Z5Kws8
	u34xtan5uFn7Jrykn29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
	AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjTEtku5UUUUU
X-CM-SenderInfo: xgdqvslzx6il2tof0z/xtbC6hLLY2sOhTJqoAAA3I

From: Dandan Wu <wudandan@kylinos.cn>

Trace attribute lookup, resize and initialized-size update results to
locate failures between file operations and allocation. Add resize
entry/exit pairs and requests for residency conversion and removal.
Identify attributes by type and UTF-16LE name without copying values.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Dandan Wu <wudandan@kylinos.cn>
---
 fs/ntfs/attrib.c     |  59 ++++++++++----
 fs/ntfs/ntfs_trace.h | 179 +++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 223 insertions(+), 15 deletions(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index 6ee6b6bcac1d..c2b47cdda092 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -28,6 +28,7 @@
 #include "mft.h"
 #include "ntfs.h"
 #include "iomap.h"
+#include "ntfs_trace.h"
 
 __le16 AT_UNNAMED[] = { cpu_to_le16('\0') };
 
@@ -1637,6 +1638,7 @@ int ntfs_attr_lookup(const __le32 type, const __le16 *name,
 		struct ntfs_attr_search_ctx *ctx)
 {
 	struct ntfs_inode *base_ni;
+	int err;
 
 	ntfs_debug("Entering.");
 	if (ctx->base_ntfs_ino)
@@ -1645,10 +1647,15 @@ int ntfs_attr_lookup(const __le32 type, const __le16 *name,
 		base_ni = ctx->ntfs_ino;
 	/* Sanity check, just for debugging really. */
 	if (!base_ni || !NInoAttrList(base_ni) || type == AT_ATTRIBUTE_LIST)
-		return ntfs_attr_find(type, name, name_len, ic, val, val_len,
-				ctx);
-	return ntfs_external_attr_find(type, name, name_len, ic, lowest_vcn,
-			val, val_len, ctx);
+		err = ntfs_attr_find(type, name, name_len, ic, val, val_len,
+				     ctx);
+	else
+		err = ntfs_external_attr_find(type, name, name_len, ic, lowest_vcn,
+					      val, val_len, ctx);
+	if (base_ni)
+		trace_ntfs_attr_lookup(base_ni, type, name, name_len,
+				       lowest_vcn, err);
+	return err;
 }
 
 /**
@@ -2041,6 +2048,7 @@ static int __ntfs_attr_make_non_resident(struct ntfs_inode *ni, const u32 data_s
 	u8 old_res_attr_flags;
 	bool sync;
 
+	trace_ntfs_attr_make_non_resident(ni, data_size, nowait);
 	if (NInoNonResident(ni)) {
 		ntfs_warning(vol->sb,
 			"Trying to make non-resident attribute non-resident.  Aborting...\n");
@@ -2437,12 +2445,16 @@ int ntfs_attr_set_initialized_size(struct ntfs_inode *ni, loff_t new_size)
 	struct ntfs_inode *base_ni = ntfs_base_inode(ni);
 	int err = 0;
 
-	if (!NInoNonResident(ni))
-		return -EINVAL;
+	if (!NInoNonResident(ni)) {
+		err = -EINVAL;
+		goto trace_out;
+	}
 
 	ctx = ntfs_attr_get_search_ctx(base_ni, NULL);
-	if (IS_ERR(ctx))
-		return PTR_ERR(ctx);
+	if (IS_ERR(ctx)) {
+		err = PTR_ERR(ctx);
+		goto trace_out;
+	}
 
 	err = ntfs_attr_lookup(ni->type, ni->name, ni->name_len,
 			       CASE_SENSITIVE, 0, NULL, 0, ctx);
@@ -2454,6 +2466,8 @@ int ntfs_attr_set_initialized_size(struct ntfs_inode *ni, loff_t new_size)
 	mark_mft_record_dirty(ctx->ntfs_ino);
 out_ctx:
 	ntfs_attr_put_search_ctx(ctx);
+trace_out:
+	trace_ntfs_attr_set_initialized_size(ni, new_size, err);
 	return err;
 }
 
@@ -4272,6 +4286,7 @@ static int ntfs_attr_make_resident(struct ntfs_inode *ni, struct ntfs_attr_searc
 	int name_ofs, val_ofs, err;
 	s64 arec_size, freed;
 
+	trace_ntfs_attr_make_resident(ni, ni->data_size, false);
 	ntfs_debug("Entering for inode 0x%llx, attr 0x%x.\n",
 			(unsigned long long)ni->mft_no, ni->type);
 
@@ -5272,10 +5287,12 @@ int ntfs_attr_expand_locked(struct ntfs_inode *ni, const s64 newsize,
 {
 	int err = 0;
 
+	trace_ntfs_attr_expand_enter(ni, newsize, prealloc_size, 0, 0);
 	if (newsize < 0 ||
 	    (ni->mft_no == FILE_MFT && ni->type == AT_DATA)) {
 		ntfs_debug("Invalid arguments passed.\n");
-		return -EINVAL;
+		err = -EINVAL;
+		goto trace_out;
 	}
 
 	ntfs_debug("Entering for inode 0x%llx, attr 0x%x, size %lld\n",
@@ -5284,7 +5301,8 @@ int ntfs_attr_expand_locked(struct ntfs_inode *ni, const s64 newsize,
 	if (ni->data_size == newsize &&
 		(!prealloc_size || prealloc_size <= ni->allocated_size)) {
 		ntfs_debug("Size is already ok\n");
-		return 0;
+		err = 0;
+		goto trace_out;
 	}
 
 	/*
@@ -5293,7 +5311,8 @@ int ntfs_attr_expand_locked(struct ntfs_inode *ni, const s64 newsize,
 	 */
 	if (NInoEncrypted(ni)) {
 		pr_err("Failed to truncate encrypted attribute\n");
-		return -EACCES;
+		err = -EACCES;
+		goto trace_out;
 	}
 
 	if (NInoNonResident(ni)) {
@@ -5309,6 +5328,8 @@ int ntfs_attr_expand_locked(struct ntfs_inode *ni, const s64 newsize,
 	if (!err)
 		i_size_write(VFS_I(ni), newsize);
 	ntfs_debug("Return status %d\n", err);
+trace_out:
+	trace_ntfs_attr_expand_exit(ni, newsize, prealloc_size, 0, err);
 	return err;
 }
 
@@ -5336,10 +5357,12 @@ int ntfs_attr_truncate_i_locked(struct ntfs_inode *ni, const s64 newsize,
 {
 	int err;
 
+	trace_ntfs_attr_truncate_enter(ni, newsize, 0, holes, 0);
 	if (newsize < 0 ||
 	    (ni->mft_no == FILE_MFT && ni->type == AT_DATA)) {
 		ntfs_debug("Invalid arguments passed.\n");
-		return -EINVAL;
+		err = -EINVAL;
+		goto trace_out;
 	}
 
 	ntfs_debug("Entering for inode 0x%llx, attr 0x%x, size %lld\n",
@@ -5347,7 +5370,8 @@ int ntfs_attr_truncate_i_locked(struct ntfs_inode *ni, const s64 newsize,
 
 	if (ni->data_size == newsize) {
 		ntfs_debug("Size is already ok\n");
-		return 0;
+		err = 0;
+		goto trace_out;
 	}
 
 	/*
@@ -5356,12 +5380,14 @@ int ntfs_attr_truncate_i_locked(struct ntfs_inode *ni, const s64 newsize,
 	 */
 	if (NInoEncrypted(ni)) {
 		pr_err("Failed to truncate encrypted attribute\n");
-		return -EACCES;
+		err = -EACCES;
+		goto trace_out;
 	}
 
 	if (NInoCompressed(ni)) {
 		pr_err("Failed to truncate compressed attribute\n");
-		return -EOPNOTSUPP;
+		err = -EOPNOTSUPP;
+		goto trace_out;
 	}
 
 	if (NInoNonResident(ni)) {
@@ -5376,6 +5402,8 @@ int ntfs_attr_truncate_i_locked(struct ntfs_inode *ni, const s64 newsize,
 	if (!err && NInoAttr(ni))
 		i_size_write(VFS_I(ni), newsize);
 	ntfs_debug("Return status %d\n", err);
+trace_out:
+	trace_ntfs_attr_truncate_exit(ni, newsize, 0, holes, err);
 	return err;
 }
 
@@ -5589,6 +5617,7 @@ int ntfs_attr_rm(struct ntfs_inode *ni)
 	struct ntfs_inode *base_ni;
 	struct super_block *sb = ni->vol->sb;
 
+	trace_ntfs_attr_remove(ni);
 	base_ni = ntfs_base_inode(ni);
 
 	ntfs_debug("Entering for inode 0x%llx, attr 0x%x.\n",
diff --git a/fs/ntfs/ntfs_trace.h b/fs/ntfs/ntfs_trace.h
index 50d9e33bf9b5..60285ba02b6d 100644
--- a/fs/ntfs/ntfs_trace.h
+++ b/fs/ntfs/ntfs_trace.h
@@ -864,6 +864,185 @@ DEFINE_EVENT(ntfs_tmpfile_class, name, \
 
 DEFINE_NTFS_TMPFILE_EVENT(ntfs_tmpfile);
 
+DECLARE_EVENT_CLASS(ntfs_attr_resize_class,
+	TP_PROTO(struct ntfs_inode *ni, s64 new_size, s64 prealloc_size,
+		 unsigned int holes, int error),
+	TP_ARGS(ni, new_size, prealloc_size, holes, error),
+	TP_STRUCT__entry(
+		__field(dev_t, dev)
+		__field(u64, ino)
+		__field(u32, attr_type)
+		__dynamic_array(u8, name, ni->name_len * sizeof(__le16))
+		__field(s64, new_size)
+		__field(s64, prealloc_size)
+		__field(unsigned int, holes)
+		__field(int, error)
+	),
+	TP_fast_assign(
+		__entry->dev = ni->vol->sb->s_dev;
+		__entry->ino = ni->mft_no;
+		__entry->attr_type = le32_to_cpu(ni->type);
+		if (ni->name_len)
+			memcpy(__get_dynamic_array(name), ni->name,
+			       ni->name_len * sizeof(__le16));
+		__entry->new_size = new_size;
+		__entry->prealloc_size = prealloc_size;
+		__entry->holes = holes;
+		__entry->error = error;
+	),
+	TP_printk("dev %d:%d ino 0x%llx attr_type 0x%x name %s new_size %lld prealloc_size %lld holes %u error %d",
+		  MAJOR(__entry->dev), MINOR(__entry->dev), __entry->ino,
+		  __entry->attr_type,
+		  __print_hex_str(__get_dynamic_array(name),
+				  __get_dynamic_array_len(name)),
+		  __entry->new_size, __entry->prealloc_size, __entry->holes, __entry->error)
+);
+
+#define DEFINE_NTFS_ATTR_RESIZE_EVENT(name) \
+DEFINE_EVENT(ntfs_attr_resize_class, name, \
+	TP_PROTO(struct ntfs_inode *ni, s64 new_size, s64 prealloc_size, \
+		 unsigned int holes, int error), \
+	TP_ARGS(ni, new_size, prealloc_size, holes, error))
+
+DEFINE_NTFS_ATTR_RESIZE_EVENT(ntfs_attr_expand_enter);
+DEFINE_NTFS_ATTR_RESIZE_EVENT(ntfs_attr_expand_exit);
+DEFINE_NTFS_ATTR_RESIZE_EVENT(ntfs_attr_truncate_enter);
+DEFINE_NTFS_ATTR_RESIZE_EVENT(ntfs_attr_truncate_exit);
+
+DECLARE_EVENT_CLASS(ntfs_attr_convert_class,
+	TP_PROTO(struct ntfs_inode *ni, s64 size, bool nowait),
+	TP_ARGS(ni, size, nowait),
+	TP_STRUCT__entry(
+		__field(dev_t, dev)
+		__field(u64, ino)
+		__field(u32, attr_type)
+		__dynamic_array(u8, name, ni->name_len * sizeof(__le16))
+		__field(s64, size)
+		__field(bool, nowait)
+	),
+	TP_fast_assign(
+		__entry->dev = ni->vol->sb->s_dev;
+		__entry->ino = ni->mft_no;
+		__entry->attr_type = le32_to_cpu(ni->type);
+		if (ni->name_len)
+			memcpy(__get_dynamic_array(name), ni->name,
+			       ni->name_len * sizeof(__le16));
+		__entry->size = size;
+		__entry->nowait = nowait;
+	),
+	TP_printk("dev %d:%d ino 0x%llx attr_type 0x%x name %s size %lld nowait %d",
+		  MAJOR(__entry->dev), MINOR(__entry->dev), __entry->ino,
+		  __entry->attr_type,
+		  __print_hex_str(__get_dynamic_array(name),
+				  __get_dynamic_array_len(name)),
+		  __entry->size, __entry->nowait)
+);
+
+#define DEFINE_NTFS_ATTR_CONVERT_EVENT(name) \
+DEFINE_EVENT(ntfs_attr_convert_class, name, \
+	TP_PROTO(struct ntfs_inode *ni, s64 size, bool nowait), \
+	TP_ARGS(ni, size, nowait))
+
+DEFINE_NTFS_ATTR_CONVERT_EVENT(ntfs_attr_make_non_resident);
+DEFINE_NTFS_ATTR_CONVERT_EVENT(ntfs_attr_make_resident);
+
+DECLARE_EVENT_CLASS(ntfs_attr_init_class,
+	TP_PROTO(struct ntfs_inode *ni, loff_t new_size, int error),
+	TP_ARGS(ni, new_size, error),
+	TP_STRUCT__entry(
+		__field(dev_t, dev)
+		__field(u64, ino)
+		__field(u32, attr_type)
+		__dynamic_array(u8, name, ni->name_len * sizeof(__le16))
+		__field(loff_t, new_size)
+		__field(int, error)
+	),
+	TP_fast_assign(
+		__entry->dev = ni->vol->sb->s_dev;
+		__entry->ino = ni->mft_no;
+		__entry->attr_type = le32_to_cpu(ni->type);
+		if (ni->name_len)
+			memcpy(__get_dynamic_array(name), ni->name,
+			       ni->name_len * sizeof(__le16));
+		__entry->new_size = new_size;
+		__entry->error = error;
+	),
+	TP_printk("dev %d:%d ino 0x%llx attr_type 0x%x name %s new_size %lld error %d",
+		  MAJOR(__entry->dev), MINOR(__entry->dev), __entry->ino,
+		  __entry->attr_type,
+		  __print_hex_str(__get_dynamic_array(name),
+				  __get_dynamic_array_len(name)),
+		  __entry->new_size, __entry->error)
+);
+
+#define DEFINE_NTFS_ATTR_INIT_EVENT(name) \
+DEFINE_EVENT(ntfs_attr_init_class, name, \
+	TP_PROTO(struct ntfs_inode *ni, loff_t new_size, int error), \
+	TP_ARGS(ni, new_size, error))
+
+DEFINE_NTFS_ATTR_INIT_EVENT(ntfs_attr_set_initialized_size);
+
+DECLARE_EVENT_CLASS(ntfs_attr_rm_class,
+	TP_PROTO(struct ntfs_inode *ni),
+	TP_ARGS(ni),
+	TP_STRUCT__entry(
+		__field(dev_t, dev)
+		__field(u64, ino)
+		__field(u32, attr_type)
+		__dynamic_array(u8, name, ni->name_len * sizeof(__le16))
+	),
+	TP_fast_assign(
+		__entry->dev = ni->vol->sb->s_dev;
+		__entry->ino = ni->mft_no;
+		__entry->attr_type = le32_to_cpu(ni->type);
+		if (ni->name_len)
+			memcpy(__get_dynamic_array(name), ni->name,
+			       ni->name_len * sizeof(__le16));
+	),
+	TP_printk("dev %d:%d ino 0x%llx attr_type 0x%x name %s",
+		  MAJOR(__entry->dev), MINOR(__entry->dev), __entry->ino,
+		  __entry->attr_type,
+		  __print_hex_str(__get_dynamic_array(name),
+				  __get_dynamic_array_len(name)))
+);
+
+#define DEFINE_NTFS_ATTR_RM_EVENT(name) \
+DEFINE_EVENT(ntfs_attr_rm_class, name, \
+	TP_PROTO(struct ntfs_inode *ni), \
+	TP_ARGS(ni))
+
+DEFINE_NTFS_ATTR_RM_EVENT(ntfs_attr_remove);
+
+TRACE_EVENT(ntfs_attr_lookup,
+	TP_PROTO(struct ntfs_inode *ni, __le32 type, const __le16 *name,
+		 u32 name_len, s64 vcn, int error),
+	TP_ARGS(ni, type, name, name_len, vcn, error),
+	TP_STRUCT__entry(
+		__field(dev_t, dev)
+		__field(u64, ino)
+		__field(u32, attr_type)
+		__dynamic_array(u8, name, name_len * sizeof(__le16))
+		__field(s64, vcn)
+		__field(int, error)
+	),
+	TP_fast_assign(
+		__entry->dev = ni->vol->sb->s_dev;
+		__entry->ino = ni->mft_no;
+		__entry->attr_type = le32_to_cpu(type);
+		if (name_len)
+			memcpy(__get_dynamic_array(name), name,
+			       name_len * sizeof(__le16));
+		__entry->vcn = vcn;
+		__entry->error = error;
+	),
+	TP_printk("dev %d:%d ino 0x%llx attr_type 0x%x name %s vcn %lld error %d",
+		  MAJOR(__entry->dev), MINOR(__entry->dev), __entry->ino,
+		  __entry->attr_type,
+		  __print_hex_str(__get_dynamic_array(name),
+				  __get_dynamic_array_len(name)),
+		  __entry->vcn, __entry->error)
+);
+
 #endif /* _NTFS_TRACE_H */
 
 #undef TRACE_INCLUDE_PATH

