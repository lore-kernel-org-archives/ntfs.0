Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796783799;
	b=wAde90hQ90VUqqTQ8JLQu0dfXxmJZziCgnDI48I/45zzhZTiQR7ubIbWvUGbbsN43eDp
	 Ot1iDdXPShmpB3wlb4mDbZocPR3TyKA1rYMF4TfQH7Wpf2696uDZDZGqeJVtOPfL1CpCC
	 eOUvyE9qUnb83yQfOpqdKflWGz6GHUlQm12WIQfAHPVWlM7W4Az76i425fnBq1xHmOMiQ
	 XQpm20B7H5WUZyPa17z3bEUYvo0vzvTY+ozzBUjPwCw6MqpqpIikN69EduXNFEcFsdLHw
	 Yosn0i2w2x+NFpqGCbORYybl4qGNbsWY0xUsmCigh4T/7ucxjjZ+npk6OzsUDVprqsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796783799;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=0mbH5v+Ekd2IvMbDvst1nqaLBVBkH3BQPqikjuk0fgM=;
	b=YfCS4PW6efm6cpMrm5nuoDZldm1oXvdCVz5OaGlKTa4xS3vbDNhB9sWbwBfrFNLfdvOw
	 C8HVbup7iRQ9jq4kZiTPndJ82oMl+ww+iYF/G7h4Rhwkqp+1sJrlJs+ZYaNw4IysTyx+W
	 PvA2LZM684Wh1OkJiQbRZBRNKlU1QFEM5qfBK40aRHlVKg8dAZPL+BgauoaWkA7ovBeg+
	 A9Z5YZVuS89sbPrFcGnu71Bt1PSqivZysyCajDCu+o3tIzJPv7+0CktP9KqoCnQLUjvhL
	 mewUH3g/v3xxJnXMSaK0j7LWQQJGl148rZCrSHgTml/RM5/4P2MJR0Gzr4xvMh7rNXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=DncQZhGM;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EC18606A31D
	for <ntfs@lists.linux.dev>; Wed,  9 Dec 2026 02:36:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EC18606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=DncQZhGM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=0m
	bH5v+Ekd2IvMbDvst1nqaLBVBkH3BQPqikjuk0fgM=; b=DncQZhGMTNFgP5Xy8N
	9ccG4DAqPoTRmZ84mz+rJS8VLAPMJXgCnUuzUAwlWWFqHedhtaJ18HmncMlmoEs/
	6t3gxs5o7ty9tG8niuCE/1A9t9xnZCZBr1Y0HgXrd9LKKvjsdfj4zQfVwOlE7t15
	cbwBzui9BSQH/gsAlAECNaK50=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wAnn6KdvhhrmRl8NA--.65484S6;
	Wed, 09 Dec 2026 10:36:27 +0800 (CST)
From: Dandan Wu <dand_wu@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin12138@163.com
Cc: ntfs@lists.linux.dev,
	Dandan Wu <wudandan@kylinos.cn>,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v2 04/16] ntfs: trace inode lookup, eviction and metadata writeback
Date: Wed,  9 Dec 2026 10:35:58 +0800
Message-Id: <20261209023610.1469006-5-dand_wu@163.com>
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
X-CM-TRANSID:_____wAnn6KdvhhrmRl8NA--.65484S6
X-Coremail-Antispam: 1Uf129KBjvJXoWxuw1xuFy8JFykWFW5AFW7twb_yoWftFyfpF
	nrZa4fGwsxJr9F9rn7tr4UZw1S9FyxCrWUGry7W34fA3W0qr18KFyxtr1YyF9akrZYy34S
	qF4jk34Dua1UZw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j2SoXUUUUU=
X-CM-SenderInfo: xgdqvslzx6il2tof0z/xtbC6Qy7U2sYvqyBSgAA3n

From: Dandan Wu <wudandan@kylinos.cn>

Trace base, attribute and index inode lookups, distinguishing cached
inodes from those that need to be read. Record the lookup identity even
on failure. Add eviction and writeback events to follow inode lifetime
and metadata updates.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Dandan Wu <wudandan@kylinos.cn>
---
 fs/ntfs/inode.c      |  41 ++++++++++++----
 fs/ntfs/ntfs_trace.h | 109 +++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 142 insertions(+), 8 deletions(-)

diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
index 3aac1d7d310f..0655f94e5f62 100644
--- a/fs/ntfs/inode.c
+++ b/fs/ntfs/inode.c
@@ -21,6 +21,7 @@
 #include "iomap.h"
 #include "object_id.h"
 #include "stream.h"
+#include "ntfs_trace.h"
 
 /*
  * ntfs_test_inode - compare two (possibly fake) inodes for equality
@@ -192,6 +193,7 @@ struct inode *ntfs_iget(struct super_block *sb, u64 mft_no)
 	struct inode *vi;
 	int err;
 	struct ntfs_attr na;
+	bool new_inode;
 
 	na.mft_no = mft_no;
 	na.type = AT_UNUSED;
@@ -200,13 +202,16 @@ struct inode *ntfs_iget(struct super_block *sb, u64 mft_no)
 
 	vi = iget5_locked(sb, mft_no, ntfs_test_inode,
 			ntfs_init_locked_inode, &na);
-	if (unlikely(!vi))
+	if (unlikely(!vi)) {
+		trace_ntfs_iget(sb, &na, false, -ENOMEM);
 		return ERR_PTR(-ENOMEM);
+	}
 
 	err = 0;
 
 	/* If this is a freshly allocated inode, need to read it now. */
-	if (inode_state_read_once(vi) & I_NEW) {
+	new_inode = inode_state_read_once(vi) & I_NEW;
+	if (new_inode) {
 		err = ntfs_read_locked_inode(vi);
 		if (err) {
 			remove_inode_hash(vi);
@@ -221,6 +226,7 @@ struct inode *ntfs_iget(struct super_block *sb, u64 mft_no)
 	 */
 	if (unlikely(err))
 		vi = ERR_PTR(err);
+	trace_ntfs_iget(sb, &na, new_inode, err);
 	return vi;
 }
 
@@ -253,6 +259,7 @@ struct inode *ntfs_attr_iget(struct inode *base_vi, __le32 type,
 	struct inode *vi;
 	int err;
 	struct ntfs_attr na;
+	bool new_inode;
 
 	/* Make sure no one calls ntfs_attr_iget() for indices. */
 	WARN_ON(type == AT_INDEX_ALLOCATION);
@@ -264,12 +271,15 @@ struct inode *ntfs_attr_iget(struct inode *base_vi, __le32 type,
 
 	vi = iget5_locked(base_vi->i_sb, na.mft_no, ntfs_test_inode,
 			ntfs_init_locked_inode, &na);
-	if (unlikely(!vi))
+	if (unlikely(!vi)) {
+		trace_ntfs_attr_iget(base_vi->i_sb, &na, false, -ENOMEM);
 		return ERR_PTR(-ENOMEM);
+	}
 	err = 0;
 
 	/* If this is a freshly allocated inode, need to read it now. */
-	if (inode_state_read_once(vi) & I_NEW) {
+	new_inode = inode_state_read_once(vi) & I_NEW;
+	if (new_inode) {
 		err = ntfs_read_locked_attr_inode(base_vi, vi);
 		if (err) {
 			remove_inode_hash(vi);
@@ -284,6 +294,7 @@ struct inode *ntfs_attr_iget(struct inode *base_vi, __le32 type,
 	 */
 	if (unlikely(err))
 		vi = ERR_PTR(err);
+	trace_ntfs_attr_iget(base_vi->i_sb, &na, new_inode, err);
 	return vi;
 }
 
@@ -331,6 +342,7 @@ struct inode *ntfs_index_iget(struct inode *base_vi, __le16 *name,
 	struct inode *vi;
 	int err;
 	struct ntfs_attr na;
+	bool new_inode;
 
 	na.mft_no = base_vi->i_ino;
 	na.type = AT_INDEX_ALLOCATION;
@@ -339,13 +351,16 @@ struct inode *ntfs_index_iget(struct inode *base_vi, __le16 *name,
 
 	vi = iget5_locked(base_vi->i_sb, na.mft_no, ntfs_test_inode,
 			ntfs_init_locked_inode, &na);
-	if (unlikely(!vi))
+	if (unlikely(!vi)) {
+		trace_ntfs_index_iget(base_vi->i_sb, &na, false, -ENOMEM);
 		return ERR_PTR(-ENOMEM);
+	}
 
 	err = 0;
 
 	/* If this is a freshly allocated inode, need to read it now. */
-	if (inode_state_read_once(vi) & I_NEW) {
+	new_inode = inode_state_read_once(vi) & I_NEW;
+	if (new_inode) {
 		err = ntfs_read_locked_index_inode(base_vi, vi);
 		if (err) {
 			remove_inode_hash(vi);
@@ -360,6 +375,7 @@ struct inode *ntfs_index_iget(struct inode *base_vi, __le16 *name,
 	 */
 	if (unlikely(err))
 		vi = ERR_PTR(err);
+	trace_ntfs_index_iget(base_vi->i_sb, &na, new_inode, err);
 	return vi;
 }
 
@@ -2468,6 +2484,7 @@ void ntfs_evict_big_inode(struct inode *vi)
 {
 	struct ntfs_inode *ni = NTFS_I(vi);
 
+	trace_ntfs_evict_inode(ni);
 	truncate_inode_pages_final(&vi->i_data);
 
 	if (!vi->i_nlink) {
@@ -2953,11 +2970,14 @@ int __ntfs_write_inode(struct inode *vi, int sync)
 	int err = 0;
 	bool need_iput = false;
 
+	trace_ntfs_write_inode_enter(ni, sync);
 	ntfs_debug("Entering for %sinode 0x%llx.", NInoAttr(ni) ? "attr " : "",
 			ni->mft_no);
 
-	if (NVolShutdown(ni->vol))
+	if (NVolShutdown(ni->vol)) {
+		trace_ntfs_write_inode_exit(ni, -EIO);
 		return -EIO;
+	}
 
 	/*
 	 * Dirty attribute inodes are written via their real inodes so just
@@ -2967,12 +2987,15 @@ int __ntfs_write_inode(struct inode *vi, int sync)
 	if (NInoAttr(ni) || ni->nr_extents == -1) {
 		NInoClearDirty(ni);
 		ntfs_debug("Done.");
+		trace_ntfs_write_inode_exit(ni, 0);
 		return 0;
 	}
 
 	/* Failed creations retain I_CREATING after discard_new_inode(). */
-	if (inode_state_read_once(vi) & I_CREATING)
+	if (inode_state_read_once(vi) & I_CREATING) {
+		trace_ntfs_write_inode_exit(ni, 0);
 		return 0;
+	}
 
 	/* igrab prevents vi from being evicted while mrec_lock is hold. */
 	if (igrab(vi) != NULL)
@@ -3085,6 +3108,7 @@ int __ntfs_write_inode(struct inode *vi, int sync)
 
 	if (unlikely(err))
 		goto err_out;
+	trace_ntfs_write_inode_exit(ni, 0);
 	if (need_iput)
 		iput(vi);
 	ntfs_debug("Done.");
@@ -3099,6 +3123,7 @@ int __ntfs_write_inode(struct inode *vi, int sync)
 		ntfs_error(vi->i_sb, "Failed (error %i):  Run chkdsk.", -err);
 		NVolSetErrors(ni->vol);
 	}
+	trace_ntfs_write_inode_exit(ni, err);
 	if (need_iput)
 		iput(vi);
 	return err;
diff --git a/fs/ntfs/ntfs_trace.h b/fs/ntfs/ntfs_trace.h
index 1d1a299936d3..a6470aa53d10 100644
--- a/fs/ntfs/ntfs_trace.h
+++ b/fs/ntfs/ntfs_trace.h
@@ -319,6 +319,115 @@ DEFINE_EVENT(ntfs_inode_error_class, ntfs_setattr_size_exit,
 	TP_ARGS(ni, error)
 );
 
+DEFINE_EVENT(ntfs_inode_error_class, ntfs_write_inode_exit,
+	TP_PROTO(struct ntfs_inode *ni, int error),
+	TP_ARGS(ni, error)
+);
+
+DECLARE_EVENT_CLASS(ntfs_iget_class,
+	TP_PROTO(struct super_block *sb, const struct ntfs_attr *attr,
+		 bool new_inode, int error),
+	TP_ARGS(sb, attr, new_inode, error),
+	TP_STRUCT__entry(
+		__field(u64, ino)
+		__field(dev_t, dev)
+		__field(u32, attr_type)
+		__dynamic_array(u8, name, attr->name_len * sizeof(__le16))
+		__field(int, error)
+		__field(bool, new_inode)
+	),
+	TP_fast_assign(
+		__entry->dev = sb->s_dev;
+		__entry->ino = attr->mft_no;
+		__entry->attr_type = le32_to_cpu(attr->type);
+		if (attr->name_len)
+			memcpy(__get_dynamic_array(name), attr->name,
+			       attr->name_len * sizeof(__le16));
+		__entry->new_inode = new_inode;
+		__entry->error = error;
+	),
+	TP_printk("dev %d:%d ino 0x%llx attr_type 0x%x name %s new_inode %d error %d",
+		  MAJOR(__entry->dev), MINOR(__entry->dev), __entry->ino,
+		  __entry->attr_type,
+		  __print_hex_str(__get_dynamic_array(name),
+				  __get_dynamic_array_len(name)),
+		  __entry->new_inode, __entry->error)
+);
+
+DEFINE_EVENT(ntfs_iget_class, ntfs_iget,
+	TP_PROTO(struct super_block *sb, const struct ntfs_attr *attr,
+		 bool new_inode, int error),
+	TP_ARGS(sb, attr, new_inode, error)
+);
+
+DEFINE_EVENT(ntfs_iget_class, ntfs_attr_iget,
+	TP_PROTO(struct super_block *sb, const struct ntfs_attr *attr,
+		 bool new_inode, int error),
+	TP_ARGS(sb, attr, new_inode, error)
+);
+
+DEFINE_EVENT(ntfs_iget_class, ntfs_index_iget,
+	TP_PROTO(struct super_block *sb, const struct ntfs_attr *attr,
+		 bool new_inode, int error),
+	TP_ARGS(sb, attr, new_inode, error)
+);
+
+TRACE_EVENT(ntfs_evict_inode,
+	TP_PROTO(struct ntfs_inode *ni),
+	TP_ARGS(ni),
+	TP_STRUCT__entry(
+		__field(u64, ino)
+		__field(unsigned long, state)
+		__field(dev_t, dev)
+		__field(u32, attr_type)
+		__dynamic_array(u8, name, ni->name_len * sizeof(__le16))
+		__field(unsigned int, nlink)
+	),
+	TP_fast_assign(
+		__entry->dev = ni->vol->sb->s_dev;
+		__entry->ino = ni->mft_no;
+		__entry->attr_type = le32_to_cpu(ni->type);
+		if (ni->name_len)
+			memcpy(__get_dynamic_array(name), ni->name,
+			       ni->name_len * sizeof(__le16));
+		__entry->state = READ_ONCE(ni->state);
+		__entry->nlink = VFS_I(ni)->i_nlink;
+	),
+	TP_printk("dev %d:%d ino 0x%llx attr_type 0x%x name %s state 0x%lx nlink %u",
+		  MAJOR(__entry->dev), MINOR(__entry->dev), __entry->ino,
+		  __entry->attr_type,
+		  __print_hex_str(__get_dynamic_array(name),
+				  __get_dynamic_array_len(name)),
+		  __entry->state, __entry->nlink)
+);
+
+TRACE_EVENT(ntfs_write_inode_enter,
+	TP_PROTO(struct ntfs_inode *ni, int sync),
+	TP_ARGS(ni, sync),
+	TP_STRUCT__entry(
+		__field(u64, ino)
+		__field(dev_t, dev)
+		__field(u32, attr_type)
+		__dynamic_array(u8, name, ni->name_len * sizeof(__le16))
+		__field(int, sync)
+	),
+	TP_fast_assign(
+		__entry->dev = ni->vol->sb->s_dev;
+		__entry->ino = ni->mft_no;
+		__entry->attr_type = le32_to_cpu(ni->type);
+		if (ni->name_len)
+			memcpy(__get_dynamic_array(name), ni->name,
+			       ni->name_len * sizeof(__le16));
+		__entry->sync = sync;
+	),
+	TP_printk("dev %d:%d ino 0x%llx attr_type 0x%x name %s sync %d",
+		  MAJOR(__entry->dev), MINOR(__entry->dev), __entry->ino,
+		  __entry->attr_type,
+		  __print_hex_str(__get_dynamic_array(name),
+				  __get_dynamic_array_len(name)),
+		  __entry->sync)
+);
+
 #endif /* _NTFS_TRACE_H */
 
 #undef TRACE_INCLUDE_PATH

