Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796113738;
	b=pZHFS4RVaJcxSSIkbqsbsDPAhXMqmdwh7WmT8Gjc9I9wFFfseMwETpk5XIEJs7kALJ8o
	 nqyWUCi6Q4RwdHZozYdF3I9JpAuGDH4CHrd9Fj6fmt+XPHTwq1xqAI0SfPdTIzTOHniKZ
	 eRj9M2AbsK20qcWFyYJAN7ZUIAV67Q7xEGZmQHhiIKqi19DuFXfW0Rl8JE8F2r2Jnq9kP
	 W0OhubF1M6IqtEmczo/P8GZPYbGpWZq+tVAGghkJwwYvcGmJjiNEkGe7vMzPfvfoCZezm
	 tC//qKwNrmFcoE/0H28u5N2CsJijYuaak3BTs6KQY01skgf0WVIRAX2XHqyOLBBhk6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113738;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=PnYXbio4KqhPyZeBkwmt5fxRPlA8D8nXlSuk8Xmgg+o=;
	b=JqS8eT27vv2CExSmVBpYtqMVCjlYdUZC3/IoGhLCZFFGQxmuQi87rmZXRovrEprBW//a
	 Y9E3VsLIyyQIP39BLCmWQXdXgts8DGbVJNpDJl40oe9d6Quzfh7zMXUO1Os2UF84UZtxA
	 D99Iao0tVvQl2N5GwpVJLJd6uWsWa1uxr6BzG8HxzaNsy9bwspDX9PRaLBJ/bXeYvZUn2
	 kPQi9k3xwmbsYg19wt1+UYmmjqMbdsgQb26OHSX+SPU4k1tjGBTTSCzFDHbjUgbyGTMwr
	 a0PlM1PacNAvV16zJDuqRmwqY4sb5N/nTYHuF3nxtxbGkovQXszf3sFdFYzfu6Jbftw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=R8MNQeXV;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E63F0606A331
	for <ntfs@lists.linux.dev>; Tue,  1 Dec 2026 08:28:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E63F0606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=R8MNQeXV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Pn
	YXbio4KqhPyZeBkwmt5fxRPlA8D8nXlSuk8Xmgg+o=; b=R8MNQeXVrHu0lRocTD
	KCBPQUOQyWSUf/4GsoE+tY5+mA6FznRfIdnJqE8rEsSDiyMnDcn+fMv0NEoViq+d
	0DBRlmkVldd0SsqSvsLd/iBr2QrdZ/yrKlMBnBXr/hLSlsORLuCpKUT65dWF0eam
	Yb+bZTx04C62oJASyeYSSFKlk=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD336owhQ5rlKDwLg--.51742S6;
	Tue, 01 Dec 2026 16:28:36 +0800 (CST)
From: Dandan Wu <dand_wu@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin12138@163.com
Cc: ntfs@lists.linux.dev,
	Dandan Wu <wudandan@kylinos.cn>,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v1 12/18] ntfs: trace index lookup, updates and block splits
Date: Tue,  1 Dec 2026 16:27:18 +0800
Message-Id: <20261201082724.1167008-13-dand_wu@163.com>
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
X-CM-TRANSID:_____wD336owhQ5rlKDwLg--.51742S6
X-Coremail-Antispam: 1Uf129KBjvJXoW3KFWrtFy5Wr1xtF13Gr4xtFb_yoWDCF1fpF
	nrA3s2kay8Xr129wn3ta1Yyw15uaySkryDKry5WayxC3s7tr1xtF10gr1YgryftrZay343
	XFs8W3y8uF15Xw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0z_Ozs_UUUUU=
X-CM-SenderInfo: xgdqvslzx6il2tof0z/xtbC6RTMZGsOhTSBywAA3L

From: Dandan Wu <wudandan@kylinos.cn>

Trace index lookup, add/remove and block I/O results to locate failures
in NTFS index operations. Add split and root-reparent requests to expose
tree growth. Identify the index by inode and UTF-16LE name; block VCNs
use the index VCN unit, and root reparenting uses -1. Omit key contents.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Dandan Wu <wudandan@kylinos.cn>
---
 fs/ntfs/index.c      |  53 ++++++++++++-----
 fs/ntfs/ntfs_trace.h | 137 ++++++++++++++++++++++++++++++++++++++++++-
 2 files changed, 172 insertions(+), 18 deletions(-)

diff --git a/fs/ntfs/index.c b/fs/ntfs/index.c
index f80cd42ed0d1..ff39349c5dba 100644
--- a/fs/ntfs/index.c
+++ b/fs/ntfs/index.c
@@ -20,6 +20,7 @@
 #include "index.h"
 #include "ntfs.h"
 #include "attrlist.h"
+#include "ntfs_trace.h"
 
 /*
  * ntfs_index_entry_inconsistent - Check the consistency of an index entry
@@ -123,11 +124,13 @@ static int ntfs_ib_write(struct ntfs_index_context *icx, struct index_block *ib)
 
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
@@ -139,10 +142,13 @@ static int ntfs_ib_write(struct ntfs_index_context *icx, struct index_block *ib)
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
@@ -828,7 +834,7 @@ static int ntfs_ib_read(struct ntfs_index_context *icx, s64 vcn, struct index_bl
 
 	ret = ntfs_icx_ia_ensure(icx);
 	if (ret)
-		return ret;
+		goto trace_out;
 
 	pos = ntfs_ib_vcn_to_pos(icx, vcn);
 
@@ -839,15 +845,21 @@ static int ntfs_ib_read(struct ntfs_index_context *icx, s64 vcn, struct index_bl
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
@@ -916,12 +928,15 @@ int ntfs_index_lookup(const void *key, const u32 key_len, struct ntfs_index_cont
 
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
@@ -1011,14 +1026,15 @@ int ntfs_index_lookup(const void *key, const u32 key_len, struct ntfs_index_cont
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
@@ -1377,6 +1393,7 @@ static int ntfs_ir_reparent(struct ntfs_index_context *icx)
 	int ix_root_size;
 	int ret = 0;
 
+	trace_ntfs_index_reparent(icx, -1);
 	ntfs_debug("Entering\n");
 
 	ir = ntfs_ir_lookup2(icx->idx_ni, icx->name, icx->name_len);
@@ -1726,6 +1743,7 @@ static int ntfs_ib_split(struct ntfs_index_context *icx, struct index_block *ib)
 	ntfs_debug("Entering\n");
 
 resplit:
+	trace_ntfs_index_split(icx, le64_to_cpu(ib->index_block_vcn));
 	ret = ntfs_icx_parent_dec(icx);
 	if (ret)
 		goto out;
@@ -1836,6 +1854,7 @@ int ntfs_ie_add(struct ntfs_index_context *icx, struct index_entry *ie)
 
 err_out:
 	ntfs_debug("%s\n", ret ? "Failed" : "Done");
+	trace_ntfs_index_add(icx, ret);
 	return ret;
 }
 
@@ -2176,8 +2195,10 @@ int ntfs_index_rm(struct ntfs_index_context *icx)
 			goto err_out;
 	}
 
-	return 0;
+	ret = 0;
 err_out:
+	if (icx)
+		trace_ntfs_index_remove(icx, ret);
 	return ret;
 }
 
diff --git a/fs/ntfs/ntfs_trace.h b/fs/ntfs/ntfs_trace.h
index 7858010f17d3..f60617c5f0b4 100644
--- a/fs/ntfs/ntfs_trace.h
+++ b/fs/ntfs/ntfs_trace.h
@@ -3,8 +3,9 @@
  * NTFS trace events are not a stable ABI.
  *
  * File offsets and lengths are in bytes; VCNs, LCNs and cluster counts are
- * in volume clusters.  Attribute names are recorded as raw UTF-16LE bytes
- * to distinguish streams sharing an MFT record and attribute type.
+ * in volume clusters, except index block VCNs, which use the index VCN unit.
+ * Attribute names are recorded as raw UTF-16LE bytes to distinguish streams
+ * sharing an MFT record and attribute type.
  */
 #undef TRACE_SYSTEM
 #define TRACE_SYSTEM ntfs
@@ -17,6 +18,7 @@
 #include <linux/writeback.h>
 
 #include "ntfs.h"
+#include "index.h"
 
 DECLARE_EVENT_CLASS(ntfs_io_class,
 	TP_PROTO(struct ntfs_inode *ni, loff_t pos, size_t count,
@@ -1166,6 +1168,137 @@ DEFINE_EVENT(ntfs_reservation_class, name, \
 DEFINE_NTFS_RESERVATION_EVENT(ntfs_reserve_clusters);
 DEFINE_NTFS_RESERVATION_EVENT(ntfs_release_reserved_clusters);
 
+DECLARE_EVENT_CLASS(ntfs_index_lookup_class,
+	TP_PROTO(struct ntfs_index_context *icx, u32 key_len, int error),
+	TP_ARGS(icx, key_len, error),
+	TP_STRUCT__entry(
+		__field(dev_t, dev)
+		__field(u64, ino)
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
+#define DEFINE_NTFS_INDEX_LOOKUP_EVENT(name) \
+DEFINE_EVENT(ntfs_index_lookup_class, name, \
+	TP_PROTO(struct ntfs_index_context *icx, u32 key_len, int error), \
+	TP_ARGS(icx, key_len, error))
+
+DEFINE_NTFS_INDEX_LOOKUP_EVENT(ntfs_index_lookup);
+
+DECLARE_EVENT_CLASS(ntfs_index_block_class,
+	TP_PROTO(struct ntfs_index_context *icx, s64 vcn, s64 ret),
+	TP_ARGS(icx, vcn, ret),
+	TP_STRUCT__entry(
+		__field(dev_t, dev)
+		__field(u64, ino)
+		__dynamic_array(u8, name, icx->name_len * sizeof(__le16))
+		__field(s64, vcn)
+		__field(s64, ret)
+	),
+	TP_fast_assign(
+		__entry->dev = icx->idx_ni->vol->sb->s_dev;
+		__entry->ino = icx->idx_ni->mft_no;
+		if (icx->name_len)
+			memcpy(__get_dynamic_array(name), icx->name,
+			       icx->name_len * sizeof(__le16));
+		__entry->vcn = vcn;
+		__entry->ret = ret;
+	),
+	TP_printk("dev %d:%d ino 0x%llx name %s vcn %lld ret %lld",
+		  MAJOR(__entry->dev), MINOR(__entry->dev), __entry->ino,
+		  __print_hex_str(__get_dynamic_array(name),
+				  __get_dynamic_array_len(name)),
+		  __entry->vcn, __entry->ret)
+);
+
+#define DEFINE_NTFS_INDEX_BLOCK_EVENT(name) \
+DEFINE_EVENT(ntfs_index_block_class, name, \
+	TP_PROTO(struct ntfs_index_context *icx, s64 vcn, s64 ret), \
+	TP_ARGS(icx, vcn, ret))
+
+DEFINE_NTFS_INDEX_BLOCK_EVENT(ntfs_index_read_block);
+DEFINE_NTFS_INDEX_BLOCK_EVENT(ntfs_index_write_block);
+
+DECLARE_EVENT_CLASS(ntfs_index_update_class,
+	TP_PROTO(struct ntfs_index_context *icx, int error),
+	TP_ARGS(icx, error),
+	TP_STRUCT__entry(
+		__field(dev_t, dev)
+		__field(u64, ino)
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
+#define DEFINE_NTFS_INDEX_UPDATE_EVENT(name) \
+DEFINE_EVENT(ntfs_index_update_class, name, \
+	TP_PROTO(struct ntfs_index_context *icx, int error), \
+	TP_ARGS(icx, error))
+
+DEFINE_NTFS_INDEX_UPDATE_EVENT(ntfs_index_add);
+DEFINE_NTFS_INDEX_UPDATE_EVENT(ntfs_index_remove);
+
+DECLARE_EVENT_CLASS(ntfs_index_split_class,
+	TP_PROTO(struct ntfs_index_context *icx, s64 vcn),
+	TP_ARGS(icx, vcn),
+	TP_STRUCT__entry(
+		__field(dev_t, dev)
+		__field(u64, ino)
+		__dynamic_array(u8, name, icx->name_len * sizeof(__le16))
+		__field(s64, vcn)
+	),
+	TP_fast_assign(
+		__entry->dev = icx->idx_ni->vol->sb->s_dev;
+		__entry->ino = icx->idx_ni->mft_no;
+		if (icx->name_len)
+			memcpy(__get_dynamic_array(name), icx->name,
+			       icx->name_len * sizeof(__le16));
+		__entry->vcn = vcn;
+	),
+	TP_printk("dev %d:%d ino 0x%llx name %s vcn %lld",
+		  MAJOR(__entry->dev), MINOR(__entry->dev), __entry->ino,
+		  __print_hex_str(__get_dynamic_array(name),
+				  __get_dynamic_array_len(name)),
+		  __entry->vcn)
+);
+
+#define DEFINE_NTFS_INDEX_SPLIT_EVENT(name) \
+DEFINE_EVENT(ntfs_index_split_class, name, \
+	TP_PROTO(struct ntfs_index_context *icx, s64 vcn), \
+	TP_ARGS(icx, vcn))
+
+DEFINE_NTFS_INDEX_SPLIT_EVENT(ntfs_index_split);
+DEFINE_NTFS_INDEX_SPLIT_EVENT(ntfs_index_reparent);
+
 #endif /* _NTFS_TRACE_H */
 
 #undef TRACE_INCLUDE_PATH

