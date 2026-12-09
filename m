Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796783806;
	b=Fo2i1ZHAwS7+9R+BIgr4ObghkY0hZg1TLrZAQhbbepaXpOirqj6IP5a9f9IIyODmfdq/
	 Uj5nn2xP1QiX70LvMYpi0s8JoAK/MwlLl8fEmOiaJAWZSExMlB01DLeqiorFxve9YiS3G
	 F/B7zAZp58bpI2XzXWkajuIIqFlJCFnz6lJOHtSchW4vfXrmkohlvZqqtETJ37yz87JFF
	 wE/qU7pOzVUQNq4kAdA13CHylWhxxw33ioFIDWUn5LYUJuc24i5FmenR/HwpHYTmLfqt6
	 Wq5ingFWUjVfqo/5rE7BUvX6ePiKZl3DM6yOPbsJgIQMwpHxB1jEUqIlK/GRlOlLZtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796783806;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=eRHpqZ5fc9cTv+snExRrkolqkKVEH3OQf5Z7i6lTgCE=;
	b=VmIwW0HeYkbvbwWSEt8Dh2r+ub3Oq1FiAJRarNV4C69pwpyVnM3BJqafgAWtdPeemGA9
	 hPz0wY6BiteWY/6Rn6HvpYT2RUwxKPI5Uy0hu9lfemxDO7uL3bdbEpyT/4hW+jt0ThMFz
	 fsf9Hsq7RQcfKzYvj/LJh8g7GHHwUyabmEvhVWvpF4aoM0fk/fbmEdZUehYsxQaovfECS
	 8xRc+DhI7z0EEKpuAEoKEJd02DuFQYr8b67kt8LSBnpzn1Ibw4W2nk585Q1320OD3OIXJ
	 Nvj7g58GVCsXRV7rGzCyNMIlJzq1Kdhy6RwHCnUYUBHiJlAznI3CzYJzFH96N/4lZpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=UDbqE5Qm;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52CED606A31D
	for <ntfs@lists.linux.dev>; Wed,  9 Dec 2026 02:36:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52CED606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=UDbqE5Qm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=eR
	HpqZ5fc9cTv+snExRrkolqkKVEH3OQf5Z7i6lTgCE=; b=UDbqE5Qmi7+OFkxf80
	XW8ERs5kReiLG7EPtH6jZp3NxJzy/IazSd7FKUoyX9Cny33uxtIZm1dyiUh+GHOF
	0H4jUCFioF8gOGAzBD1zFTsZAAzO+0E77tHjB/i8sozrAvu4clG9KpN6M/GdXDSM
	KBiWy9RdQGRISiN2K/mKDvSX8=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wAnn6KdvhhrmRl8NA--.65484S9;
	Wed, 09 Dec 2026 10:36:35 +0800 (CST)
From: Dandan Wu <dand_wu@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin12138@163.com
Cc: ntfs@lists.linux.dev,
	Dandan Wu <wudandan@kylinos.cn>,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v2 07/16] ntfs: trace attribute lookup, resizing and residency changes
Date: Wed,  9 Dec 2026 10:36:01 +0800
Message-Id: <20261209023610.1469006-8-dand_wu@163.com>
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
X-CM-TRANSID:_____wAnn6KdvhhrmRl8NA--.65484S9
X-Coremail-Antispam: 1Uf129KBjvAXoW3CF1fKw1UAF4DKFWfJFWfuFg_yoW8Gr47to
	ZxAF98Cw4v9r1jvw4vk3WkGa4kZasxGF4fJw45ZrWYy3Z7Ka4UAw48Aw1rGa4Ygwn8Kan8
	u34xtanY9Fn7Jrykn29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
	AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUxs2-UUUUU
X-CM-SenderInfo: xgdqvslzx6il2tof0z/xtbC6RO8VGsYvrODwQAA3u

From: Dandan Wu <wudandan@kylinos.cn>

Add events for attribute lookup and size changes, with return values,
and for residency conversion and removal requests. Record the attribute
type and UTF-16LE name to distinguish attributes sharing an MFT record.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Dandan Wu <wudandan@kylinos.cn>
---
 fs/ntfs/attrib.c     |  59 ++++++++----
 fs/ntfs/ntfs_trace.h | 207 +++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 251 insertions(+), 15 deletions(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index 6ee6b6bcac1d..62f9766d7afb 100644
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
 
+	trace_ntfs_attr_make_resident(ni);
 	ntfs_debug("Entering for inode 0x%llx, attr 0x%x.\n",
 			(unsigned long long)ni->mft_no, ni->type);
 
@@ -5272,10 +5287,12 @@ int ntfs_attr_expand_locked(struct ntfs_inode *ni, const s64 newsize,
 {
 	int err = 0;
 
+	trace_ntfs_attr_expand_enter(ni, newsize, prealloc_size);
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
+	trace_ntfs_attr_expand_exit(ni, err);
 	return err;
 }
 
@@ -5336,10 +5357,12 @@ int ntfs_attr_truncate_i_locked(struct ntfs_inode *ni, const s64 newsize,
 {
 	int err;
 
+	trace_ntfs_attr_truncate_enter(ni, newsize, holes);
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
+	trace_ntfs_attr_truncate_exit(ni, err);
 	return err;
 }
 
@@ -5589,6 +5617,7 @@ int ntfs_attr_rm(struct ntfs_inode *ni)
 	struct ntfs_inode *base_ni;
 	struct super_block *sb = ni->vol->sb;
 
+	trace_ntfs_attr_remove(ni);
 	base_ni = ntfs_base_inode(ni);
 
 	ntfs_debug("Entering for inode 0x%llx, attr 0x%x.\n",
diff --git a/fs/ntfs/ntfs_trace.h b/fs/ntfs/ntfs_trace.h
index 24a190ad5500..daa7bc0238aa 100644
--- a/fs/ntfs/ntfs_trace.h
+++ b/fs/ntfs/ntfs_trace.h
@@ -324,6 +324,16 @@ DEFINE_EVENT(ntfs_inode_error_class, ntfs_write_inode_exit,
 	TP_ARGS(ni, error)
 );
 
+DEFINE_EVENT(ntfs_inode_error_class, ntfs_attr_expand_exit,
+	TP_PROTO(struct ntfs_inode *ni, int error),
+	TP_ARGS(ni, error)
+);
+
+DEFINE_EVENT(ntfs_inode_error_class, ntfs_attr_truncate_exit,
+	TP_PROTO(struct ntfs_inode *ni, int error),
+	TP_ARGS(ni, error)
+);
+
 DECLARE_EVENT_CLASS(ntfs_iget_class,
 	TP_PROTO(struct super_block *sb, const struct ntfs_attr *attr,
 		 bool new_inode, int error),
@@ -720,6 +730,203 @@ TRACE_EVENT(ntfs_tmpfile,
 		  __entry->parent, __entry->mode)
 );
 
+TRACE_EVENT(ntfs_attr_expand_enter,
+	TP_PROTO(struct ntfs_inode *ni, s64 new_size, s64 prealloc_size),
+	TP_ARGS(ni, new_size, prealloc_size),
+	TP_STRUCT__entry(
+		__field(u64, ino)
+		__field(s64, new_size)
+		__field(s64, prealloc_size)
+		__field(dev_t, dev)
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
+		__entry->new_size = new_size;
+		__entry->prealloc_size = prealloc_size;
+	),
+	TP_printk("dev %d:%d ino 0x%llx attr_type 0x%x name %s new_size %lld prealloc_size %lld",
+		  MAJOR(__entry->dev), MINOR(__entry->dev), __entry->ino,
+		  __entry->attr_type,
+		  __print_hex_str(__get_dynamic_array(name),
+				  __get_dynamic_array_len(name)),
+		  __entry->new_size, __entry->prealloc_size)
+);
+
+TRACE_EVENT(ntfs_attr_truncate_enter,
+	TP_PROTO(struct ntfs_inode *ni, s64 new_size, unsigned int holes),
+	TP_ARGS(ni, new_size, holes),
+	TP_STRUCT__entry(
+		__field(u64, ino)
+		__field(s64, new_size)
+		__field(dev_t, dev)
+		__field(u32, attr_type)
+		__dynamic_array(u8, name, ni->name_len * sizeof(__le16))
+		__field(unsigned int, holes)
+	),
+	TP_fast_assign(
+		__entry->dev = ni->vol->sb->s_dev;
+		__entry->ino = ni->mft_no;
+		__entry->attr_type = le32_to_cpu(ni->type);
+		if (ni->name_len)
+			memcpy(__get_dynamic_array(name), ni->name,
+			       ni->name_len * sizeof(__le16));
+		__entry->new_size = new_size;
+		__entry->holes = holes;
+	),
+	TP_printk("dev %d:%d ino 0x%llx attr_type 0x%x name %s new_size %lld holes %u",
+		  MAJOR(__entry->dev), MINOR(__entry->dev), __entry->ino,
+		  __entry->attr_type,
+		  __print_hex_str(__get_dynamic_array(name),
+				  __get_dynamic_array_len(name)),
+		  __entry->new_size, __entry->holes)
+);
+
+TRACE_EVENT(ntfs_attr_make_non_resident,
+	TP_PROTO(struct ntfs_inode *ni, s64 size, bool nowait),
+	TP_ARGS(ni, size, nowait),
+	TP_STRUCT__entry(
+		__field(u64, ino)
+		__field(s64, size)
+		__field(dev_t, dev)
+		__field(u32, attr_type)
+		__dynamic_array(u8, name, ni->name_len * sizeof(__le16))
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
+TRACE_EVENT(ntfs_attr_make_resident,
+	TP_PROTO(struct ntfs_inode *ni),
+	TP_ARGS(ni),
+	TP_STRUCT__entry(
+		__field(u64, ino)
+		__field(s64, size)
+		__field(dev_t, dev)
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
+		__entry->size = ni->data_size;
+	),
+	TP_printk("dev %d:%d ino 0x%llx attr_type 0x%x name %s size %lld",
+		  MAJOR(__entry->dev), MINOR(__entry->dev), __entry->ino,
+		  __entry->attr_type,
+		  __print_hex_str(__get_dynamic_array(name),
+				  __get_dynamic_array_len(name)),
+		  __entry->size)
+);
+
+TRACE_EVENT(ntfs_attr_set_initialized_size,
+	TP_PROTO(struct ntfs_inode *ni, loff_t new_size, int error),
+	TP_ARGS(ni, new_size, error),
+	TP_STRUCT__entry(
+		__field(u64, ino)
+		__field(loff_t, new_size)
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
+TRACE_EVENT(ntfs_attr_remove,
+	TP_PROTO(struct ntfs_inode *ni),
+	TP_ARGS(ni),
+	TP_STRUCT__entry(
+		__field(u64, ino)
+		__field(dev_t, dev)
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
+TRACE_EVENT(ntfs_attr_lookup,
+	TP_PROTO(struct ntfs_inode *ni, __le32 type, const __le16 *name,
+		 u32 name_len, s64 vcn, int error),
+	TP_ARGS(ni, type, name, name_len, vcn, error),
+	TP_STRUCT__entry(
+		__field(u64, ino)
+		__field(s64, vcn)
+		__field(dev_t, dev)
+		__field(u32, attr_type)
+		__dynamic_array(u8, name, name_len * sizeof(__le16))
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

