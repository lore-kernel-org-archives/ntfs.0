Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796783870;
	b=FG6hdZ3+ZAQBup8vH6s1IOpe9abnf+xwo/cJM8u7xJatc4qLfW0nHnMjf/DHNAFwJydb
	 IXnDiHmTlUUPZL1faIuy3fQe3BooW2jQ8DXSClx1EczS+XQP4ma9E5C30u4obSq/k7RxI
	 48raEVwY7RHaIitPm6w/6ZCU3gCC6vKE+c3WF4wOQcxL+HA++M4jGHeinFUTLPesaYcK6
	 nSapR/yyXXY0AqtoQQBUvlH725N6OtZ+DqcsjUGq4EB52A7zEVivbB4pmeo/S6yGLYUnA
	 CAyl/rj2HF6pMO7FP4KG/e234JWGV1s7OTwyXhQFVpy3rTuv4ihOb25AY57bNVZtm5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796783870;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=eAkqTCzIs+dJougldGfl2VQEwFSfvhZYzKpOemS7JLc=;
	b=5sDvpIZdptMJEHta0HKjeuf6mltZ5mWXuTp81HquoHd1JQ8cf4zMsKqIsogplW/6K0Bp
	 P/zrC9I2rEXVBS/0a0FgjjUGDp9rwQNlCiJxlQIcYZgdYJMD9gQ7o2uD9/ujRJvXOJt9X
	 DSi7bdvWbw4Z39h28+hURlp9ed8Ib+ZyoHge+FYcaIKd8daU2pIkcxcyCZve5koCQXCZm
	 Ss1Tn9qWhcTWceEAKM1Ufmngf7qOMvLcw1nAngRRzcEzY2lx0D5i+pJfWOwQOQUc8MTKI
	 vaC4YPU8JYHsb/T8llPPWOucZ+T8tPA0mlAAS5afiLI7PBOGkF3HGT8VbX8EQBKWoSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=LP7aO26J;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE43B606A320
	for <ntfs@lists.linux.dev>; Wed,  9 Dec 2026 02:37:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE43B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=LP7aO26J
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=eA
	kqTCzIs+dJougldGfl2VQEwFSfvhZYzKpOemS7JLc=; b=LP7aO26J7zorPM8UN6
	ARI1H+z3ki8n87fJ6zxxT4bK0W3VFSmjI9DDYJ5nRsxXWxnaghDxg6PQ0h+Pmo7O
	RBHAPCON5H6jenG5nNSLXyFyCh8/GlzXdwkpXceUKR4beeK77HPOVLMKw96ThH+a
	W23vabrKVUwlcPz9HybKiiqEE=
Received: from localhost.localdomain (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgDHAXXwvhhrf2h+Jg--.9652S4;
	Wed, 09 Dec 2026 10:37:39 +0800 (CST)
From: Dandan Wu <dand_wu@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin12138@163.com
Cc: ntfs@lists.linux.dev,
	Dandan Wu <wudandan@kylinos.cn>,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v2 10/16] ntfs: trace index lookup, updates and block splits
Date: Wed,  9 Dec 2026 10:36:04 +0800
Message-Id: <20261209023610.1469006-11-dand_wu@163.com>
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
X-CM-TRANSID:PCgvCgDHAXXwvhhrf2h+Jg--.9652S4
X-Coremail-Antispam: 1Uf129KBjvJXoW3Ww4UAFWUWr4DuF15Aw47urg_yoWftFyxpF
	17Ar9akay8Xr1avws3tF4FyF1a9ayrCF1DKryUWay7C34Iqr1xKF18tr1Ygr93trZay343
	XFs0g3yruF1UXr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jqNtcUUUUU=
X-CM-SenderInfo: xgdqvslzx6il2tof0z/xtbC6hPMZGsYvvONPQAA3f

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
 
+	trace_ntfs_index_reparent(icx);
 	ntfs_debug("Entering\n");
 
 	ir = ntfs_ir_lookup2(icx->idx_ni, icx->name, icx->name_len);
@@ -1726,6 +1743,7 @@ static int ntfs_ib_split(struct ntfs_index_context *icx, struct index_block *ib)
 	ntfs_debug("Entering\n");
 
 resplit:
+	trace_ntfs_index_split(icx, ib);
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
index b75974802609..7efba9b4c8c6 100644
--- a/fs/ntfs/ntfs_trace.h
+++ b/fs/ntfs/ntfs_trace.h
@@ -1040,6 +1040,147 @@ DEFINE_EVENT(ntfs_reserve_clusters_class, ntfs_release_reserved_clusters,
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
+		__field(s64, ret)
+		__field(dev_t, dev)
+		__dynamic_array(u8, name, icx->name_len * sizeof(__le16))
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

