Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797226681;
	b=VXuCmSQoiXb72Yjj3RTNRhj1n8Chr2cWA/l5GMsxK+ZCxnyBaSsMKXm8DozXpe8BJ0th
	 NEHVFRKu4UCtwwkzdY1fxslwk1PO89WgO31fhlzr4vSY3m7Zi2Sva7ELRcxPYZ+2A4OLi
	 zgNdlE9MDVC6sHy5J0Wyi4fdqpVtd+JXlZjDbW6g+KLfLXd0oWXVr2FRk1EINPZIG1/Yv
	 +cJDhaVUbfH76grb/m/LfRFqu/aPnExQp3qX7lloZYRkwbSnE+yAAr3yMg1UxY8+ildUE
	 XD0WPZmK85YVzn/63TttAcOBbxdfQvZN+pOQFFsNZhh9noGjIy/ud6dF8SdMOI3RQZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797226681;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=0zwxT5wXPxJKl/OWxe0ugQjAG0MR2jgjrhePWmaaReo=;
	b=h2GosgpW1/Ea8R0KdEty5+O0FjWBEgq4ZeVmpziFC6ES1JFcKaVCYPkYMIxsjFxOU+XD
	 VA0H81g1o+zALesqhSGwspZzI86I0GZDWvB8ZHpgCHuutWHODBGmHPnlLKNT/J+hlNGCT
	 SZAph/aazbcUoi2b7FR1TK7Rzimmhhh58CpJZDDY9jQLJ3rsj1elnI4sM0sDmsuIhJSnT
	 QJuXZ1Ap1jsx1pOT793kKS6WYd2RNV3EqscCDtkBYJ3r6L86H5PJXS8L0q0piVeNGx3/p
	 kY+UhViP/9mBO9JBFR/WO+aMZygHmWRm4faEEk0/p+iR3RR5iwanejcgytKsdLZkxFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Gy8iHjdP;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 474E4606A31D
	for <ntfs@lists.linux.dev>; Mon, 14 Dec 2026 05:38:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 474E4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Gy8iHjdP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=0z
	wxT5wXPxJKl/OWxe0ugQjAG0MR2jgjrhePWmaaReo=; b=Gy8iHjdP6RLGYrVUNX
	K/Ijo3r2WHSOZ6KvyumUcNTDhhjHLkQS/qDP2iUh6ppglSNbKVqZUJy+BrfKkaal
	eShq21kw+r33nJElIsKdc5eydhUyKTr28of9aqQjPOIO2hiD3FSn8bK/KtWe/y2u
	cJrdQt+F1PJ2xMLPSq/D4VsKo=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wD3v9iNgB9ro2RNOQ--.64028S6;
	Mon, 14 Dec 2026 13:37:29 +0800 (CST)
From: Dandan Wu <dand_wu@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin12138@163.com
Cc: ntfs@lists.linux.dev,
	dand_wu@163.com,
	Dandan Wu <wudandan@kylinos.cn>,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v3 04/16] ntfs: trace inode lookup, eviction and metadata writeback
Date: Mon, 14 Dec 2026 13:37:03 +0800
Message-Id: <20261214053715.1367049-5-dand_wu@163.com>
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
X-CM-TRANSID:_____wD3v9iNgB9ro2RNOQ--.64028S6
X-Coremail-Antispam: 1Uf129KBjvJXoWfJFyxGF13Zw4kWr48Aw1xAFb_yoWkCFWUpF
	nrCas3GwsxJr9F9wn2qr4UZ34S93WxCrWUJry7W34fA3W0qr1xKFyxtr1YyF1SkrWkK34S
	qF4jk34Dua1UX3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zNeHgnUUUUU=
X-CM-SenderInfo: xgdqvslzx6il2tof0z/xtbC6RnogGsfgJkpAQAA3d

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
index 9ce6d028ebe0..b575041d97bc 100644
--- a/fs/ntfs/inode.c
+++ b/fs/ntfs/inode.c
@@ -18,12 +18,13 @@
 #include "reparse.h"
 #include "ea.h"
 #include "attrib.h"
 #include "iomap.h"
 #include "object_id.h"
 #include "stream.h"
+#include "ntfs_trace.h"
 
 /*
  * ntfs_test_inode - compare two (possibly fake) inodes for equality
  * @vi:		vfs inode which to test
  * @data:	data which is being tested with
  *
@@ -189,27 +190,31 @@ static int ntfs_read_locked_index_inode(struct inode *base_vi,
  */
 struct inode *ntfs_iget(struct super_block *sb, u64 mft_no)
 {
 	struct inode *vi;
 	int err;
 	struct ntfs_attr na;
+	bool new_inode;
 
 	na.mft_no = mft_no;
 	na.type = AT_UNUSED;
 	na.name = NULL;
 	na.name_len = 0;
 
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
 			discard_new_inode(vi);
 		} else
 			unlock_new_inode(vi);
@@ -218,12 +223,13 @@ struct inode *ntfs_iget(struct super_block *sb, u64 mft_no)
 	 * There is no point in keeping bad inodes around. This also
 	 * simplifies things in that we never need to check for bad inodes
 	 * elsewhere.
 	 */
 	if (unlikely(err))
 		vi = ERR_PTR(err);
+	trace_ntfs_iget(sb, &na, new_inode, err);
 	return vi;
 }
 
 /*
  * ntfs_attr_iget - obtain a struct inode corresponding to an attribute
  * @base_vi:	vfs base inode containing the attribute
@@ -250,29 +256,33 @@ struct inode *ntfs_iget(struct super_block *sb, u64 mft_no)
 struct inode *ntfs_attr_iget(struct inode *base_vi, __le32 type,
 		__le16 *name, u32 name_len)
 {
 	struct inode *vi;
 	int err;
 	struct ntfs_attr na;
+	bool new_inode;
 
 	/* Make sure no one calls ntfs_attr_iget() for indices. */
 	WARN_ON(type == AT_INDEX_ALLOCATION);
 
 	na.mft_no = base_vi->i_ino;
 	na.type = type;
 	na.name = name;
 	na.name_len = name_len;
 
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
 			discard_new_inode(vi);
 		} else
 			unlock_new_inode(vi);
@@ -281,12 +291,13 @@ struct inode *ntfs_attr_iget(struct inode *base_vi, __le32 type,
 	 * There is no point in keeping bad attribute inodes around. This also
 	 * simplifies things in that we never need to check for bad attribute
 	 * inodes elsewhere.
 	 */
 	if (unlikely(err))
 		vi = ERR_PTR(err);
+	trace_ntfs_attr_iget(base_vi->i_sb, &na, new_inode, err);
 	return vi;
 }
 
 /*
  * ntfs_attr_ilookup - find an attribute inode that is already in the cache
  *
@@ -328,27 +339,31 @@ struct inode *ntfs_attr_ilookup(struct inode *base_vi, __le32 type,
 struct inode *ntfs_index_iget(struct inode *base_vi, __le16 *name,
 		u32 name_len)
 {
 	struct inode *vi;
 	int err;
 	struct ntfs_attr na;
+	bool new_inode;
 
 	na.mft_no = base_vi->i_ino;
 	na.type = AT_INDEX_ALLOCATION;
 	na.name = name;
 	na.name_len = name_len;
 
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
 			discard_new_inode(vi);
 		} else
 			unlock_new_inode(vi);
@@ -357,12 +372,13 @@ struct inode *ntfs_index_iget(struct inode *base_vi, __le16 *name,
 	 * There is no point in keeping bad index inodes around.  This also
 	 * simplifies things in that we never need to check for bad index
 	 * inodes elsewhere.
 	 */
 	if (unlikely(err))
 		vi = ERR_PTR(err);
+	trace_ntfs_index_iget(base_vi->i_sb, &na, new_inode, err);
 	return vi;
 }
 
 struct inode *ntfs_alloc_big_inode(struct super_block *sb)
 {
 	struct ntfs_inode *ni;
@@ -2479,12 +2495,13 @@ static int ntfs_delete_base_inode(struct ntfs_inode *ni)
  * If the MFT record is dirty, we commit it before doing anything else.
  */
 void ntfs_evict_big_inode(struct inode *vi)
 {
 	struct ntfs_inode *ni = NTFS_I(vi);
 
+	trace_ntfs_evict_inode(ni);
 	truncate_inode_pages_final(&vi->i_data);
 
 	if (!vi->i_nlink) {
 		if (!NInoAttr(ni)) {
 			/* Never called with extent inodes */
 			WARN_ON(ni->nr_extents == -1);
@@ -2963,32 +2980,38 @@ int __ntfs_write_inode(struct inode *vi, int sync)
 	struct ntfs_inode *ni = NTFS_I(vi);
 	struct ntfs_inode *mft_ni = NTFS_I(ni->vol->mft_ino);
 	struct mft_record *m;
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
 	 * clean them here.  Access time updates are taken care off when the
 	 * real inode is written.
 	 */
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
 		need_iput = true;
 
 	mutex_lock_nested(&ni->mrec_lock, NTFS_INODE_MUTEX_NORMAL);
@@ -3095,12 +3118,13 @@ int __ntfs_write_inode(struct inode *vi, int sync)
 	}
 	mutex_unlock(&ni->extent_lock);
 	mutex_unlock(&ni->mrec_lock);
 
 	if (unlikely(err))
 		goto err_out;
+	trace_ntfs_write_inode_exit(ni, 0);
 	if (need_iput)
 		iput(vi);
 	ntfs_debug("Done.");
 	return 0;
 unm_err_out:
 	unmap_mft_record(ni);
@@ -3109,12 +3133,13 @@ int __ntfs_write_inode(struct inode *vi, int sync)
 	if (err == -ENOMEM)
 		mark_inode_dirty(vi);
 	else {
 		ntfs_error(vi->i_sb, "Failed (error %i):  Run chkdsk.", -err);
 		NVolSetErrors(ni->vol);
 	}
+	trace_ntfs_write_inode_exit(ni, err);
 	if (need_iput)
 		iput(vi);
 	return err;
 }
 
 /*
diff --git a/fs/ntfs/ntfs_trace.h b/fs/ntfs/ntfs_trace.h
index c299f13a5643..35ba1df9cb32 100644
--- a/fs/ntfs/ntfs_trace.h
+++ b/fs/ntfs/ntfs_trace.h
@@ -312,12 +312,121 @@ DEFINE_EVENT(ntfs_inode_error_class, ntfs_fallocate_exit,
 
 DEFINE_EVENT(ntfs_inode_error_class, ntfs_setattr_size_exit,
 	TP_PROTO(struct ntfs_inode *ni, int error),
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
 #define TRACE_INCLUDE_PATH .
 #undef TRACE_INCLUDE_FILE
 #define TRACE_INCLUDE_FILE ntfs_trace

