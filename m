Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797226731;
	b=vnWF1RmwsR/xt9RPp+dAgD8hIXfsy+KK6B0ELSmD7adEfpNTwIx1tCbSTfEOno4RBbAw
	 sCU9o9JIe1IcBgQVCOm7oHN6RJ51I79oyxOUwHBCZOFVci2MzvRdkAnKkml0fxAf6Aifm
	 bGeej+L+UA0Mto07vnasZgwzBe8GHvdQ0qbZnboUfuqWhgI+gnkr+jscUbGpDd25hDoT6
	 FjSmGV3ds4YJ0MQwf1Jbs/oQr8NCqoACIQ9+hCdEAHQD3FcKNsjQyYkfdPSCEmR/hGlsV
	 Eq5LBg+rz2xrl0/8U5Fh4DOBxLuBqkwNZkG8qbfwAj78KhgR9OhLKQ70fPLohklddIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797226731;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=NYXOaZ1lenhDKmHiciFbNr0cifT4hrvEEoctzu2bnD0=;
	b=jLFuNZz+XhCKuffm1/ZlmC6RC35mtryR89VWdWPI5ME5nSQbjye+Gh5n6I+y/GDaWdy9
	 JtkC1D9DRzLhx+hT9pFDkibSeI3CiaGxSxKPVJDS9IiqGCp5SSp81p/qaDPod1N+D2b7T
	 FNOd0oNpO6Nh068Phh8d10mu0yKy5YDxbd3xKbVE7MJHrhXnceKT4ISYPqvfZ6wnLgcqI
	 7RbuUMSkWsSU97vN9PM50wdFtYAKFGM6GDQghC4Z8gDIDzRTPX0vqt+vVBsZLjX4PRwAo
	 akn5BnetKQOHL4PNKZ2q8texgUqptGLcbNGgTXLZBN4EoR8ob2gdh5LlXd53FEkfMpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=FqiaHSoR;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0971606A32C
	for <ntfs@lists.linux.dev>; Mon, 14 Dec 2026 05:38:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0971606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=FqiaHSoR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=NY
	XOaZ1lenhDKmHiciFbNr0cifT4hrvEEoctzu2bnD0=; b=FqiaHSoR+V2xa7YA6B
	WRz07cCUEBop20i/rN52l0OzAVuHX3WcMPx57Ncy9lyoNWOv4PCcCchpRbxbQq7O
	sTFvNUzLrWqQ4WPqOwFkgXKZqhSqD2KcjH8RMQAmJ6f8V40tiEGLGKq3B/POM8bj
	RDtvaHJ2HrRfuwLG/dPYtKsiU=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wDnf8fbgB9rYP9BOw--.59679S4;
	Mon, 14 Dec 2026 13:38:38 +0800 (CST)
From: Dandan Wu <dand_wu@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin12138@163.com
Cc: ntfs@lists.linux.dev,
	dand_wu@163.com,
	Dandan Wu <wudandan@kylinos.cn>,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v3 10/16] ntfs: trace index lookup, updates and block splits
Date: Mon, 14 Dec 2026 13:37:09 +0800
Message-Id: <20261214053715.1367049-11-dand_wu@163.com>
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
X-CM-TRANSID:_____wDnf8fbgB9rYP9BOw--.59679S4
X-Coremail-Antispam: 1Uf129KBjvJXoW3uw4DXF1rGFyUZw13JryDtrb_yoWkXFyDpF
	nrAr9akay8Jr1a9wn3tF40yF1a9ayFkr1DKryUWayxC3s2qr1xKF1ktr1Ygr93trZ2y343
	XF4jg3yruF1UXr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zReHq7UUUUU=
X-CM-SenderInfo: xgdqvslzx6il2tof0z/xtbC6h75kWsfgN46WQAA3V

From: Dandan Wu <wudandan@kylinos.cn>

Trace index lookup, insertion, removal and block I/O results. Also record
split and root-reparent requests to help follow index growth. Identify
the index by MFT number and UTF-16LE name.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Dandan Wu <wudandan@kylinos.cn>
---
 fs/ntfs/index.c      |  53 +++++++++++-----
 fs/ntfs/ntfs_trace.h | 141 +++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 178 insertions(+), 16 deletions(-)

diff --git a/fs/ntfs/index.c b/fs/ntfs/index.c
index f80cd42ed0d1..e8d9f4144667 100644
--- a/fs/ntfs/index.c
+++ b/fs/ntfs/index.c
@@ -17,12 +17,13 @@
 #include <linux/overflow.h>
 
 #include "collate.h"
 #include "index.h"
 #include "ntfs.h"
 #include "attrlist.h"
+#include "ntfs_trace.h"
 
 /*
  * ntfs_index_entry_inconsistent - Check the consistency of an index entry
  *
  * Make sure data and key do not overflow from entry.
  * As a side effect, an entry with zero length is rejected.
@@ -120,32 +121,37 @@ static int ntfs_ib_write(struct ntfs_index_context *icx, struct index_block *ib)
 	s64 ret, vcn = le64_to_cpu(ib->index_block_vcn);
 
 	ntfs_debug("vcn: %lld\n", vcn);
 
 	ret = ntfs_icx_ia_ensure(icx);
 	if (ret)
-		return ret;
+		goto trace_out;
 
 	ret = pre_write_mst_fixup((struct ntfs_record *)ib, icx->block_size);
-	if (ret)
-		return -EIO;
+	if (ret) {
+		ret = -EIO;
+		goto trace_out;
+	}
 
 	ret = ntfs_inode_attr_pwrite(VFS_I(icx->ia_ni),
 			ntfs_ib_vcn_to_pos(icx, vcn), icx->block_size,
 			(u8 *)ib, icx->sync_write);
 
 	/* Perform data restoration before returning */
 	post_write_mst_fixup((struct ntfs_record *)ib);
 
 	if (ret != icx->block_size) {
 		ntfs_debug("Failed to write index block %lld, inode %llu",
 				vcn, (unsigned long long)icx->idx_ni->mft_no);
-		return ret;
+		goto trace_out;
 	}
 
-	return 0;
+	ret = 0;
+trace_out:
+	trace_ntfs_index_write_block(icx, vcn, ret);
+	return ret;
 }
 
 static int ntfs_icx_ib_write(struct ntfs_index_context *icx)
 {
 	int err;
 
@@ -825,32 +831,38 @@ static int ntfs_ib_read(struct ntfs_index_context *icx, s64 vcn, struct index_bl
 	s64 pos, ret;
 
 	ntfs_debug("vcn: %lld\n", vcn);
 
 	ret = ntfs_icx_ia_ensure(icx);
 	if (ret)
-		return ret;
+		goto trace_out;
 
 	pos = ntfs_ib_vcn_to_pos(icx, vcn);
 
 	ret = ntfs_inode_attr_pread(VFS_I(icx->ia_ni), pos, icx->block_size, (u8 *)dst);
 	if (ret != icx->block_size) {
 		if (ret == -1)
 			ntfs_error(icx->idx_ni->vol->sb, "Failed to read index block");
 		else
 			ntfs_error(icx->idx_ni->vol->sb,
 				"Failed to read full index block at %lld\n", pos);
-		return -EIO;
+		ret = -EIO;
+		goto trace_out;
 	}
 
 	post_read_mst_fixup((struct ntfs_record *)((u8 *)dst), icx->block_size);
 	if (ntfs_index_block_inconsistent(icx->idx_ni->vol, dst,
 					  icx->block_size, vcn, icx->cr,
-					  icx->idx_ni->mft_no))
-		return -EIO;
-	return 0;
+					  icx->idx_ni->mft_no)) {
+		ret = -EIO;
+		goto trace_out;
+	}
+	ret = 0;
+trace_out:
+	trace_ntfs_index_read_block(icx, vcn, ret);
+	return ret;
 }
 
 static int ntfs_icx_parent_inc(struct ntfs_index_context *icx)
 {
 	if (icx->pindex >= MAX_PARENT_VCN - 1) {
 		ntfs_error(icx->idx_ni->vol->sb, "Index is over %d level deep", MAX_PARENT_VCN);
@@ -913,18 +925,21 @@ int ntfs_index_lookup(const void *key, const u32 key_len, struct ntfs_index_cont
 	int err = 0;
 
 	ntfs_debug("Entering\n");
 
 	if (!key) {
 		ntfs_error(sb, "key: %p  key_len: %d", key, key_len);
-		return -EINVAL;
+		err = -EINVAL;
+		goto trace_out;
 	}
 
 	ir = ntfs_ir_lookup(ni, icx->name, icx->name_len, &icx->actx);
-	if (!ir)
-		return -EIO;
+	if (!ir) {
+		err = -EIO;
+		goto trace_out;
+	}
 
 	icx->block_size = le32_to_cpu(ir->index_block_size);
 	if (icx->block_size < NTFS_BLOCK_SIZE) {
 		err = -EINVAL;
 		ntfs_error(sb,
 			"Index block size (%d) is smaller than the sector size (%d)",
@@ -1008,20 +1023,21 @@ int ntfs_index_lookup(const void *key, const u32 key_len, struct ntfs_index_cont
 		ntfs_attr_put_search_ctx(icx->actx);
 		icx->actx = NULL;
 	}
 	kvfree(ib);
 	if (!err)
 		err = -EIO;
-	return err;
+	goto trace_out;
 done:
 	icx->entry = ie;
 	icx->data = (u8 *)ie + offsetof(struct index_entry, key);
 	icx->data_len = le16_to_cpu(ie->key_length);
 	ntfs_debug("Done.\n");
+trace_out:
+	trace_ntfs_index_lookup(icx, key_len, err);
 	return err;
-
 }
 
 static struct index_block *ntfs_ib_alloc(s64 ib_vcn, u32 ib_size,
 		u8 node_type)
 {
 	struct index_block *ib;
@@ -1374,12 +1390,13 @@ static int ntfs_ir_reparent(struct ntfs_index_context *icx)
 	s64 new_ib_vcn;
 	u32 index_length;
 	u32 old_value_length;
 	int ix_root_size;
 	int ret = 0;
 
+	trace_ntfs_index_reparent(icx);
 	ntfs_debug("Entering\n");
 
 	ir = ntfs_ir_lookup2(icx->idx_ni, icx->name, icx->name_len);
 	if (!ir) {
 		ret = -ENOENT;
 		goto out;
@@ -1723,12 +1740,13 @@ static int ntfs_ib_split(struct ntfs_index_context *icx, struct index_block *ib)
 	struct split_info *si;
 	LIST_HEAD(ntfs_cut_tail_list);
 
 	ntfs_debug("Entering\n");
 
 resplit:
+	trace_ntfs_index_split(icx, ib);
 	ret = ntfs_icx_parent_dec(icx);
 	if (ret)
 		goto out;
 
 	median  = ntfs_ie_get_median(&ib->index);
 	new_vcn = ntfs_ibm_get_free(icx);
@@ -1833,12 +1851,13 @@ int ntfs_ie_add(struct ntfs_index_context *icx, struct index_entry *ie)
 
 	ntfs_ie_insert(ih, ie, icx->entry);
 	ntfs_index_entry_mark_dirty(icx);
 
 err_out:
 	ntfs_debug("%s\n", ret ? "Failed" : "Done");
+	trace_ntfs_index_add(icx, ret);
 	return ret;
 }
 
 /*
  * ntfs_index_add_filename - add filename to directory index
  * @ni:		ntfs inode describing directory to which index add filename
@@ -2173,14 +2192,16 @@ int ntfs_index_rm(struct ntfs_index_context *icx)
 	} else {
 		ret = ntfs_index_rm_leaf(icx);
 		if (ret)
 			goto err_out;
 	}
 
-	return 0;
+	ret = 0;
 err_out:
+	if (icx)
+		trace_ntfs_index_remove(icx, ret);
 	return ret;
 }
 
 int ntfs_index_remove(struct ntfs_inode *dir_ni, const void *key, const u32 keylen)
 {
 	int ret = 0;
diff --git a/fs/ntfs/ntfs_trace.h b/fs/ntfs/ntfs_trace.h
index aa0132764b1c..5a259923bde0 100644
--- a/fs/ntfs/ntfs_trace.h
+++ b/fs/ntfs/ntfs_trace.h
@@ -1008,12 +1008,153 @@ DEFINE_EVENT(ntfs_reserve_clusters_class, ntfs_reserve_clusters,
 DEFINE_EVENT(ntfs_reserve_clusters_class, ntfs_release_reserved_clusters,
 	TP_PROTO(struct ntfs_volume *vol, const struct ntfs_inode *ni,
 		 s64 clusters),
 	TP_ARGS(vol, ni, clusters)
 );
 
+TRACE_EVENT(ntfs_index_lookup,
+	TP_PROTO(struct ntfs_index_context *icx, u32 key_len, int error),
+	TP_ARGS(icx, key_len, error),
+	TP_STRUCT__entry(
+		__field(u64, ino)
+		__field(dev_t, dev)
+		__dynamic_array(u8, name, icx->name_len * sizeof(__le16))
+		__field(u32, key_len)
+		__field(int, error)
+	),
+	TP_fast_assign(
+		__entry->dev = icx->idx_ni->vol->sb->s_dev;
+		__entry->ino = icx->idx_ni->mft_no;
+		if (icx->name_len)
+			memcpy(__get_dynamic_array(name), icx->name,
+			       icx->name_len * sizeof(__le16));
+		__entry->key_len = key_len;
+		__entry->error = error;
+	),
+	TP_printk("dev %d:%d ino 0x%llx name %s key_len %u error %d",
+		  MAJOR(__entry->dev), MINOR(__entry->dev), __entry->ino,
+		  __print_hex_str(__get_dynamic_array(name),
+				  __get_dynamic_array_len(name)),
+		  __entry->key_len, __entry->error)
+);
+
+DECLARE_EVENT_CLASS(ntfs_index_read_block_class,
+	TP_PROTO(struct ntfs_index_context *icx, s64 vcn, s64 ret),
+	TP_ARGS(icx, vcn, ret),
+	TP_STRUCT__entry(
+		__field(u64, ino)
+		__field(s64, vcn)
+		__field(dev_t, dev)
+		__dynamic_array(u8, name, icx->name_len * sizeof(__le16))
+		__field(int, error)
+	),
+	TP_fast_assign(
+		__entry->dev = icx->idx_ni->vol->sb->s_dev;
+		__entry->ino = icx->idx_ni->mft_no;
+		if (icx->name_len)
+			memcpy(__get_dynamic_array(name), icx->name,
+			       icx->name_len * sizeof(__le16));
+		__entry->vcn = vcn;
+		__entry->error = ret > 0 ? -EIO : ret;
+	),
+	TP_printk("dev %d:%d ino 0x%llx name %s vcn %lld error %d",
+		  MAJOR(__entry->dev), MINOR(__entry->dev), __entry->ino,
+		  __print_hex_str(__get_dynamic_array(name),
+				  __get_dynamic_array_len(name)),
+		  __entry->vcn, __entry->error)
+);
+
+DEFINE_EVENT(ntfs_index_read_block_class, ntfs_index_read_block,
+	TP_PROTO(struct ntfs_index_context *icx, s64 vcn, s64 ret),
+	TP_ARGS(icx, vcn, ret)
+);
+
+DEFINE_EVENT(ntfs_index_read_block_class, ntfs_index_write_block,
+	TP_PROTO(struct ntfs_index_context *icx, s64 vcn, s64 ret),
+	TP_ARGS(icx, vcn, ret)
+);
+
+DECLARE_EVENT_CLASS(ntfs_index_add_class,
+	TP_PROTO(struct ntfs_index_context *icx, int error),
+	TP_ARGS(icx, error),
+	TP_STRUCT__entry(
+		__field(u64, ino)
+		__field(dev_t, dev)
+		__dynamic_array(u8, name, icx->name_len * sizeof(__le16))
+		__field(int, error)
+	),
+	TP_fast_assign(
+		__entry->dev = icx->idx_ni->vol->sb->s_dev;
+		__entry->ino = icx->idx_ni->mft_no;
+		if (icx->name_len)
+			memcpy(__get_dynamic_array(name), icx->name,
+			       icx->name_len * sizeof(__le16));
+		__entry->error = error;
+	),
+	TP_printk("dev %d:%d ino 0x%llx name %s error %d",
+		  MAJOR(__entry->dev), MINOR(__entry->dev), __entry->ino,
+		  __print_hex_str(__get_dynamic_array(name),
+				  __get_dynamic_array_len(name)),
+		  __entry->error)
+);
+
+DEFINE_EVENT(ntfs_index_add_class, ntfs_index_add,
+	TP_PROTO(struct ntfs_index_context *icx, int error),
+	TP_ARGS(icx, error)
+);
+
+DEFINE_EVENT(ntfs_index_add_class, ntfs_index_remove,
+	TP_PROTO(struct ntfs_index_context *icx, int error),
+	TP_ARGS(icx, error)
+);
+
+TRACE_EVENT(ntfs_index_split,
+	TP_PROTO(struct ntfs_index_context *icx, const struct index_block *ib),
+	TP_ARGS(icx, ib),
+	TP_STRUCT__entry(
+		__field(u64, ino)
+		__field(s64, vcn)
+		__field(dev_t, dev)
+		__dynamic_array(u8, name, icx->name_len * sizeof(__le16))
+	),
+	TP_fast_assign(
+		__entry->dev = icx->idx_ni->vol->sb->s_dev;
+		__entry->ino = icx->idx_ni->mft_no;
+		if (icx->name_len)
+			memcpy(__get_dynamic_array(name), icx->name,
+			       icx->name_len * sizeof(__le16));
+		__entry->vcn = le64_to_cpu(ib->index_block_vcn);
+	),
+	TP_printk("dev %d:%d ino 0x%llx name %s vcn %lld",
+		  MAJOR(__entry->dev), MINOR(__entry->dev), __entry->ino,
+		  __print_hex_str(__get_dynamic_array(name),
+				  __get_dynamic_array_len(name)),
+		  __entry->vcn)
+);
+
+TRACE_EVENT(ntfs_index_reparent,
+	TP_PROTO(struct ntfs_index_context *icx),
+	TP_ARGS(icx),
+	TP_STRUCT__entry(
+		__field(u64, ino)
+		__field(dev_t, dev)
+		__dynamic_array(u8, name, icx->name_len * sizeof(__le16))
+	),
+	TP_fast_assign(
+		__entry->dev = icx->idx_ni->vol->sb->s_dev;
+		__entry->ino = icx->idx_ni->mft_no;
+		if (icx->name_len)
+			memcpy(__get_dynamic_array(name), icx->name,
+			       icx->name_len * sizeof(__le16));
+	),
+	TP_printk("dev %d:%d ino 0x%llx name %s",
+		  MAJOR(__entry->dev), MINOR(__entry->dev), __entry->ino,
+		  __print_hex_str(__get_dynamic_array(name),
+				  __get_dynamic_array_len(name)))
+);
+
 #endif /* _NTFS_TRACE_H */
 
 #undef TRACE_INCLUDE_PATH
 #define TRACE_INCLUDE_PATH .
 #undef TRACE_INCLUDE_FILE
 #define TRACE_INCLUDE_FILE ntfs_trace

