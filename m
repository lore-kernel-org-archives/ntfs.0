Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796113677;
	b=GDaMY5IxPH46nEWynyFMdzNtybv7x991NmWyMlq7Fre/Naeoc7cotaqaIhSptc6N3GNd
	 oLkrQhix9TiqnoOrju6AHlCVJSwHJNuL7v0hGkTQM/EQO3bCefarR0ASEXBjwjMvavr66
	 zjZp0G0xyh9LWuBo+/Af0hLkc2KRz19TyIvZeJ4kxnS4YGCasRfw0517chmkMQ/seLeKV
	 opfKUJPQ3xB87NDK7A2x3XfySRKMSeEaRSDYQtWhG9ZBH9JnUGeAMglk82jkgiIr3UANI
	 zCYYM5rGVYoKtdc3UshsSINYfyJe7MaSfrCMwDdhFoz6+cnW1o7PMoWkGXCcdUuBoZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113677;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=jv6q3+CNU/kAZzeCCGc1hQVKrkLORG+cW528/cZCW/M=;
	b=Lly5VtjecBGmNZkPpaOY5UcExuaLOK8SNSWe7eWmPESbOkV7Bnqy/liC1FvtLS9ExNgV
	 bse0oeFK0c/1jBqrE3HrvNn7+rIuzf9ec+pAGclSIPkhkDva2Ntinn3ZOlpWA2yjV51V1
	 taW9HwYfjqI5XgdHfG5V+NTApj6jOE7WubVUUhLsnzDEQZwfcSOAKKa4ZsNrx1CCvBfNV
	 SgWsi8sbwmVlvIkQ9jdltPa+w1PdC+nfDPrh9i5bngFEmpDk31/g7GDpsTo/pvV48t31D
	 PqBvxrO4u7fnl6VicqZwtGdvKyC2QPUlz0dkmJRn7TXcjyQXNuTW7d/SjmWVGgrhkNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=oTsDHzby;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D579A606A320
	for <ntfs@lists.linux.dev>; Tue,  1 Dec 2026 08:27:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D579A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=oTsDHzby
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=jv
	6q3+CNU/kAZzeCCGc1hQVKrkLORG+cW528/cZCW/M=; b=oTsDHzbyAdC70xiv5b
	H3zgGt1aTfaoXbW3YzF0KX7V5IHOVF5FRoCthROc6i3m+OA1nY1B/Z9VOXv0ylvm
	BlaSY5qQ1I4vayW2sDKPViseL1LYx8kG4R2to0QQ8UeCvl1F5ACZXyze/h0/LJSx
	D/o8tbAdQ0PZQ8uwNW3K64ujQ=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wCnljjuhA5rNgf+Lg--.40832S8;
	Tue, 01 Dec 2026 16:27:31 +0800 (CST)
From: Dandan Wu <dand_wu@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin12138@163.com
Cc: ntfs@lists.linux.dev,
	Dandan Wu <wudandan@kylinos.cn>,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v1 06/18] ntfs: trace inode lookup, eviction and metadata writeback
Date: Tue,  1 Dec 2026 16:27:12 +0800
Message-Id: <20261201082724.1167008-7-dand_wu@163.com>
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
X-CM-TRANSID:_____wCnljjuhA5rNgf+Lg--.40832S8
X-Coremail-Antispam: 1Uf129KBjvJXoW3Cr4DGFW5ZF1ktr1UAFW8JFb_yoWDWr43pF
	nrua47GwsxJr9Fgwn7tr4jv34S9Fn7GrWUGry7W3s3A3W0qr18KFW7Kr1YkFySyrWvy34S
	qF4jk34Dua1UXw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0z_fHUfUUUUU=
X-CM-SenderInfo: xgdqvslzx6il2tof0z/xtbC6RS8VGsOhPR0pAAA3Q

From: Dandan Wu <wudandan@kylinos.cn>

Trace base, attribute and index inode lookups, eviction and inode
writeback to identify the source of metadata activity. Distinguish cached
and newly read inodes, using the lookup request identity on failure.
Emit eviction and writeback events before releasing inode references.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Dandan Wu <wudandan@kylinos.cn>
---
 fs/ntfs/inode.c      |  41 +++++++++++++---
 fs/ntfs/ntfs_trace.h | 113 +++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 146 insertions(+), 8 deletions(-)

diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
index 3aac1d7d310f..524ebc607a6b 100644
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
 
+	trace_ntfs_evict_inode(ni, READ_ONCE(ni->state), vi->i_nlink);
 	truncate_inode_pages_final(&vi->i_data);
 
 	if (!vi->i_nlink) {
@@ -2953,11 +2970,14 @@ int __ntfs_write_inode(struct inode *vi, int sync)
 	int err = 0;
 	bool need_iput = false;
 
+	trace_ntfs_write_inode_enter(ni, sync, 0);
 	ntfs_debug("Entering for %sinode 0x%llx.", NInoAttr(ni) ? "attr " : "",
 			ni->mft_no);
 
-	if (NVolShutdown(ni->vol))
+	if (NVolShutdown(ni->vol)) {
+		trace_ntfs_write_inode_exit(ni, sync, -EIO);
 		return -EIO;
+	}
 
 	/*
 	 * Dirty attribute inodes are written via their real inodes so just
@@ -2967,12 +2987,15 @@ int __ntfs_write_inode(struct inode *vi, int sync)
 	if (NInoAttr(ni) || ni->nr_extents == -1) {
 		NInoClearDirty(ni);
 		ntfs_debug("Done.");
+		trace_ntfs_write_inode_exit(ni, sync, 0);
 		return 0;
 	}
 
 	/* Failed creations retain I_CREATING after discard_new_inode(). */
-	if (inode_state_read_once(vi) & I_CREATING)
+	if (inode_state_read_once(vi) & I_CREATING) {
+		trace_ntfs_write_inode_exit(ni, sync, 0);
 		return 0;
+	}
 
 	/* igrab prevents vi from being evicted while mrec_lock is hold. */
 	if (igrab(vi) != NULL)
@@ -3085,6 +3108,7 @@ int __ntfs_write_inode(struct inode *vi, int sync)
 
 	if (unlikely(err))
 		goto err_out;
+	trace_ntfs_write_inode_exit(ni, sync, 0);
 	if (need_iput)
 		iput(vi);
 	ntfs_debug("Done.");
@@ -3099,6 +3123,7 @@ int __ntfs_write_inode(struct inode *vi, int sync)
 		ntfs_error(vi->i_sb, "Failed (error %i):  Run chkdsk.", -err);
 		NVolSetErrors(ni->vol);
 	}
+	trace_ntfs_write_inode_exit(ni, sync, err);
 	if (need_iput)
 		iput(vi);
 	return err;
diff --git a/fs/ntfs/ntfs_trace.h b/fs/ntfs/ntfs_trace.h
index cb9437d2e710..ef48584b0aa2 100644
--- a/fs/ntfs/ntfs_trace.h
+++ b/fs/ntfs/ntfs_trace.h
@@ -504,6 +504,119 @@ DEFINE_EVENT(ntfs_size_class, name, \
 DEFINE_NTFS_SIZE_EVENT(ntfs_setattr_size_enter);
 DEFINE_NTFS_SIZE_EVENT(ntfs_setattr_size_exit);
 
+DECLARE_EVENT_CLASS(ntfs_iget_class,
+	TP_PROTO(struct super_block *sb, const struct ntfs_attr *attr,
+		 bool new_inode, int error),
+	TP_ARGS(sb, attr, new_inode, error),
+	TP_STRUCT__entry(
+		__field(dev_t, dev)
+		__field(u64, ino)
+		__field(u32, attr_type)
+		__dynamic_array(u8, name, attr->name_len * sizeof(__le16))
+		__field(bool, new_inode)
+		__field(int, error)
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
+#define DEFINE_NTFS_IGET_EVENT(name) \
+DEFINE_EVENT(ntfs_iget_class, name, \
+	TP_PROTO(struct super_block *sb, const struct ntfs_attr *attr, \
+		 bool new_inode, int error), \
+	TP_ARGS(sb, attr, new_inode, error))
+
+DEFINE_NTFS_IGET_EVENT(ntfs_iget);
+DEFINE_NTFS_IGET_EVENT(ntfs_attr_iget);
+DEFINE_NTFS_IGET_EVENT(ntfs_index_iget);
+
+DECLARE_EVENT_CLASS(ntfs_evict_class,
+	TP_PROTO(struct ntfs_inode *ni, unsigned long state, unsigned int nlink),
+	TP_ARGS(ni, state, nlink),
+	TP_STRUCT__entry(
+		__field(dev_t, dev)
+		__field(u64, ino)
+		__field(u32, attr_type)
+		__dynamic_array(u8, name, ni->name_len * sizeof(__le16))
+		__field(unsigned long, state)
+		__field(unsigned int, nlink)
+	),
+	TP_fast_assign(
+		__entry->dev = ni->vol->sb->s_dev;
+		__entry->ino = ni->mft_no;
+		__entry->attr_type = le32_to_cpu(ni->type);
+		if (ni->name_len)
+			memcpy(__get_dynamic_array(name), ni->name,
+			       ni->name_len * sizeof(__le16));
+		__entry->state = state;
+		__entry->nlink = nlink;
+	),
+	TP_printk("dev %d:%d ino 0x%llx attr_type 0x%x name %s state 0x%lx nlink %u",
+		  MAJOR(__entry->dev), MINOR(__entry->dev), __entry->ino,
+		  __entry->attr_type,
+		  __print_hex_str(__get_dynamic_array(name),
+				  __get_dynamic_array_len(name)),
+		  __entry->state, __entry->nlink)
+);
+
+#define DEFINE_NTFS_EVICT_EVENT(name) \
+DEFINE_EVENT(ntfs_evict_class, name, \
+	TP_PROTO(struct ntfs_inode *ni, unsigned long state, unsigned int nlink), \
+	TP_ARGS(ni, state, nlink))
+
+DEFINE_NTFS_EVICT_EVENT(ntfs_evict_inode);
+
+DECLARE_EVENT_CLASS(ntfs_write_inode_class,
+	TP_PROTO(struct ntfs_inode *ni, int sync, int error),
+	TP_ARGS(ni, sync, error),
+	TP_STRUCT__entry(
+		__field(dev_t, dev)
+		__field(u64, ino)
+		__field(u32, attr_type)
+		__dynamic_array(u8, name, ni->name_len * sizeof(__le16))
+		__field(int, sync)
+		__field(int, error)
+	),
+	TP_fast_assign(
+		__entry->dev = ni->vol->sb->s_dev;
+		__entry->ino = ni->mft_no;
+		__entry->attr_type = le32_to_cpu(ni->type);
+		if (ni->name_len)
+			memcpy(__get_dynamic_array(name), ni->name,
+			       ni->name_len * sizeof(__le16));
+		__entry->sync = sync;
+		__entry->error = error;
+	),
+	TP_printk("dev %d:%d ino 0x%llx attr_type 0x%x name %s sync %d error %d",
+		  MAJOR(__entry->dev), MINOR(__entry->dev), __entry->ino,
+		  __entry->attr_type,
+		  __print_hex_str(__get_dynamic_array(name),
+				  __get_dynamic_array_len(name)),
+		  __entry->sync, __entry->error)
+);
+
+#define DEFINE_NTFS_WRITE_INODE_EVENT(name) \
+DEFINE_EVENT(ntfs_write_inode_class, name, \
+	TP_PROTO(struct ntfs_inode *ni, int sync, int error), \
+	TP_ARGS(ni, sync, error))
+
+DEFINE_NTFS_WRITE_INODE_EVENT(ntfs_write_inode_enter);
+DEFINE_NTFS_WRITE_INODE_EVENT(ntfs_write_inode_exit);
+
 #endif /* _NTFS_TRACE_H */
 
 #undef TRACE_INCLUDE_PATH

