Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797846816;
	b=AWqe9FFBd7R3xS2CL52+ZvOEPLHV27JX06NKdXAvXkNQ67fkri1vAZ5bA71lm5dbiBn3
	 Ohx0aTngrgBqAhkQpiX+XOfxOrs2ZVwGjaw+xygBz7wxwZutXNl57DUj+Y2VabHwSMpn6
	 LiaqrOAR3gVTXpv3VD4yXmksWkw/Re9U2Tt/s+PDfrTSU8WYUW4rEwVsUDY+e+/bH0M8v
	 QeNCVXu5azYl4et4iA2Ykp0DWpQgNwYuSR6ebUIkqVMpCZH4r/QPCb7F/c/q7ARl0L34h
	 oStTZ17hHhBBEnMiG3PbYBIaOwuKXODHNOqaOveHQKDwzHKsjyRh4tAnVXf3HRsKkNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797846816;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=EW2NCtACVE9FDuWd7fll9aObv/PGFIQS908r7gbogMo=;
	b=c4IWTm3u9Tuo995YgmZrhEmYXRlYPEoXFTlK9yC/Tl59PZcEzMAlNQcBdNdhPybCSrjp
	 2jEMoQpkBQEebgMGR5J5GZhW5kw3ndI80AmoSHdjY4RVhzh/iK0kIY3zDLv7z2TrOn34q
	 evQ9R5OjnI54GzoN0Zot/3p8etNNq4I7H7aIsTFeUsq4LH8fY4lPKfrrfeu4sO5k39tuC
	 VUHd1GAID5nCIFZjwprXBP8FaXlWBNdjBa41k1rhpfwUBSX6rKZevzvC/SJO3pkEje6NU
	 X6xFnLYs7yjUtl9P0c321/zRvtc3qqEsXOX/U/l2JFzcTa37Abb0TZSqQGTeAplx+Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=VH3qCcQf;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F34B2606A332
	for <ntfs@lists.linux.dev>; Mon, 21 Dec 2026 09:53:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F34B2606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=VH3qCcQf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=EW
	2NCtACVE9FDuWd7fll9aObv/PGFIQS908r7gbogMo=; b=VH3qCcQft5cgrKIPtJ
	aLrS52bwmKOKgDekT8M59JMxFXMUDqrsYHyFbcHO5Gnx3a9v2FktQFutu/Lr/TD9
	NNVXP4wd0RfvGGcRgFJ82MTO3AS9GjTZ+a4bWh0uWry5UQf8KflvEQlr8VFGDdAK
	JPUjLcPJxngjBbt9NyrpFhWBs=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wAnBRER9yhrHMUHQQ--.38103S2;
	Mon, 21 Dec 2026 17:53:22 +0800 (CST)
From: Dandan Wu <dand_wu@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin12138@163.com
Cc: ntfs@lists.linux.dev,
	dand_wu@163.com,
	Dandan Wu <wudandan@kylinos.cn>,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v4 08/16] ntfs: trace cluster mapping and mapping-pair updates
Date: Mon, 21 Dec 2026 17:51:59 +0800
Message-Id: <20261221095207.2997647-9-dand_wu@163.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261221095207.2997647-1-dand_wu@163.com>
References: <20261221095207.2997647-1-dand_wu@163.com>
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
X-CM-TRANSID:_____wAnBRER9yhrHMUHQQ--.38103S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3Ary8Jw1DuryktryxtFyDtrb_yoW3Xry8pF
	y7J39xKws7Jrnrtws7tw4jqw1a93yfCrWUKry7WasrAa1vqrn7Kr47tryFvr9ayryrJ34S
	qF4jk3y7CayUXrDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pE6wZ5UUUUU=
X-CM-SenderInfo: xgdqvslzx6il2tof0z/xtbC6RPmfmso9xPYYgAA3-

From: Dandan Wu <wudandan@kylinos.cn>

Trace cluster mapping results and mapping-pair update requests and
results. Read mapping outputs inside the event only on success.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Dandan Wu <wudandan@kylinos.cn>
---
 fs/ntfs/attrib.c     | 33 ++++++++++++++------
 fs/ntfs/ntfs_trace.h | 73 ++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 96 insertions(+), 10 deletions(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index f45170cd53c9..ef85f7bf0e6f 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -3964,34 +3964,39 @@ static int __ntfs_attr_update_mapping_pairs(struct ntfs_inode *ni,
 	bool finished_build;
 	bool first_updated = false;
 	struct super_block *sb;
 	struct runlist_element *start_rl;
 	unsigned int de_cluster_count = 0;
 
+	trace_ntfs_update_mapping_pairs_enter(ni, from_vcn);
 retry:
-	if (!ni || !ni->runlist.rl)
-		return -EINVAL;
+	if (!ni || !ni->runlist.rl) {
+		err = -EINVAL;
+		goto trace_out;
+	}
 
 	ntfs_debug("Entering for inode %llu, attr 0x%x\n",
 			(unsigned long long)ni->mft_no, ni->type);
 
 	sb = ni->vol->sb;
 	if (!NInoNonResident(ni)) {
 		ntfs_error(sb, "%s: resident attribute", __func__);
-		return -EINVAL;
+		err = -EINVAL;
+		goto trace_out;
 	}
 
 	if (ni->nr_extents == -1)
 		base_ni = ni->ext.base_ntfs_ino;
 	else
 		base_ni = ni;
 
 	ctx = ntfs_attr_get_search_ctx(base_ni, NULL);
 	if (IS_ERR(ctx)) {
 		ntfs_error(sb, "%s: Failed to get search context", __func__);
-		return PTR_ERR(ctx);
+		err = PTR_ERR(ctx);
+		goto trace_out;
 	}
 
 	/* Fill attribute records with new mapping pairs. */
 	stop_vcn = 0;
 	finished_build = false;
 	start_rl = ni->runlist.rl;
@@ -4092,30 +4097,31 @@ static int __ntfs_attr_update_mapping_pairs(struct ntfs_inode *ni,
 					err = -ENOSPC;
 					goto put_err_out;
 				}
 				err = ntfs_inode_free_space(base_ni, mp_size -
 							cur_max_mp_size);
 				if (err)
-					return err;
+					goto trace_out;
 				err = ntfs_attrlist_update_locked(
 					base_ni, locked_ni);
 				if (err)
-					return err;
+					goto trace_out;
 				goto retry;
 			}
 
 			/* Add attribute list if it isn't present, and retry. */
 			if (!NInoAttrList(base_ni)) {
 				if (defer_attrlist) {
 					err = -ENOSPC;
 					goto put_err_out;
 				}
 				ntfs_attr_put_search_ctx(ctx);
 				if (ntfs_inode_add_attrlist(base_ni)) {
 					ntfs_error(sb, "Can not add attrlist");
-					return -EIO;
+					err = -EIO;
+					goto trace_out;
 				}
 				goto retry;
 			}
 
 			/*
 			 * Set mapping pairs size to maximum possible for this
@@ -4316,17 +4322,20 @@ static int __ntfs_attr_update_mapping_pairs(struct ntfs_inode *ni,
 		if (!err)
 			break;
 	}
 out:
 	if (from_vcn == 0)
 		ni->i_dealloc_clusters = de_cluster_count;
-	return 0;
+	err = 0;
+	goto trace_out;
 
 put_err_out:
 	if (ctx)
 		ntfs_attr_put_search_ctx(ctx);
+trace_out:
+	trace_ntfs_update_mapping_pairs_exit(ni, err);
 	return err;
 }
 
 int ntfs_attr_update_mapping_pairs_locked(struct ntfs_inode *ni,
 					  s64 from_vcn,
 					 struct ntfs_inode *locked_ni)
@@ -5535,18 +5544,19 @@ int ntfs_attr_map_cluster(struct ntfs_inode *ni, s64 vcn_start, s64 *lcn_start,
 	s64 lcn_seek_from = -1;
 	int err = 0;
 	size_t new_rl_count, old_rl_count;
 
 	err = ntfs_attr_map_whole_runlist(ni);
 	if (err)
-		return err;
+		goto trace_out;
 
 	ctx = ntfs_attr_get_search_ctx(base_ni, NULL);
 	if (IS_ERR(ctx)) {
 		ntfs_error(vol->sb, "%s: Failed to get search context", __func__);
-		return PTR_ERR(ctx);
+		err = PTR_ERR(ctx);
+		goto trace_out;
 	}
 
 	err = ntfs_attr_lookup(ni->type, ni->name, ni->name_len,
 			CASE_SENSITIVE, vcn, NULL, 0, ctx);
 	if (err) {
 		ntfs_error(vol->sb,
@@ -5696,12 +5706,15 @@ int ntfs_attr_map_cluster(struct ntfs_inode *ni, s64 vcn_start, s64 *lcn_start,
 	*lcn_start = lcn;
 	*lcn_count = clu_count;
 	*balloc = true;
 out:
 	kvfree(old_rl);
 	ntfs_attr_put_search_ctx(ctx);
+trace_out:
+	trace_ntfs_attr_map_cluster(ni, vcn_start, max_clu_count,
+				    lcn_start, lcn_count, balloc, err);
 	return err;
 }
 
 /*
  * ntfs_attr_rm - remove attribute from ntfs inode
  * @ni:		opened ntfs attribute to delete
diff --git a/fs/ntfs/ntfs_trace.h b/fs/ntfs/ntfs_trace.h
index 30f33256f72b..c44428132eaa 100644
--- a/fs/ntfs/ntfs_trace.h
+++ b/fs/ntfs/ntfs_trace.h
@@ -304,12 +304,18 @@ DEFINE_EVENT(ntfs_inode_error_class, ntfs_attr_expand_exit,
 
 DEFINE_EVENT(ntfs_inode_error_class, ntfs_attr_truncate_exit,
 	TP_PROTO(struct ntfs_inode *ni, int error),
 	TP_ARGS(ni, error)
 );
 
+DEFINE_EVENT_CONDITION(ntfs_inode_error_class, ntfs_update_mapping_pairs_exit,
+	TP_PROTO(struct ntfs_inode *ni, int error),
+	TP_ARGS(ni, error),
+	TP_CONDITION(ni)
+);
+
 DECLARE_EVENT_CLASS(ntfs_iget_class,
 	TP_PROTO(struct super_block *sb, const struct ntfs_attr *attr,
 		 bool new_inode, int error),
 	TP_ARGS(sb, attr, new_inode, error),
 	TP_STRUCT__entry(
 		__field(u64, ino)
@@ -864,12 +870,79 @@ TRACE_EVENT_CONDITION(ntfs_attr_lookup,
 		  __entry->attr_type,
 		  __print_hex_str(__get_dynamic_array(name),
 				  __get_dynamic_array_len(name)),
 		  __entry->vcn, __entry->error)
 );
 
+TRACE_EVENT_CONDITION(ntfs_update_mapping_pairs_enter,
+	TP_PROTO(struct ntfs_inode *ni, s64 vcn),
+	TP_ARGS(ni, vcn),
+	TP_CONDITION(ni),
+	TP_STRUCT__entry(
+		__field(u64, ino)
+		__field(s64, vcn)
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
+		__entry->vcn = vcn;
+	),
+	TP_printk("dev %d:%d ino 0x%llx attr_type 0x%x name %s vcn %lld",
+		  MAJOR(__entry->dev), MINOR(__entry->dev), __entry->ino,
+		  __entry->attr_type,
+		  __print_hex_str(__get_dynamic_array(name),
+				  __get_dynamic_array_len(name)),
+		  __entry->vcn)
+);
+
+TRACE_EVENT(ntfs_attr_map_cluster,
+	TP_PROTO(struct ntfs_inode *ni, s64 vcn, s64 requested, const s64 *lcn,
+		 const s64 *count, const bool *allocated, int error),
+	TP_ARGS(ni, vcn, requested, lcn, count, allocated, error),
+	TP_STRUCT__entry(
+		__field(u64, ino)
+		__field(s64, vcn)
+		__field(s64, requested)
+		__field(s64, lcn)
+		__field(s64, count)
+		__field(dev_t, dev)
+		__field(u32, attr_type)
+		__dynamic_array(u8, name, ni->name_len * sizeof(__le16))
+		__field(int, error)
+		__field(bool, allocated)
+	),
+	TP_fast_assign(
+		__entry->dev = ni->vol->sb->s_dev;
+		__entry->ino = ni->mft_no;
+		__entry->attr_type = le32_to_cpu(ni->type);
+		if (ni->name_len)
+			memcpy(__get_dynamic_array(name), ni->name,
+			       ni->name_len * sizeof(__le16));
+		__entry->vcn = vcn;
+		__entry->requested = requested;
+		__entry->lcn = error ? LCN_ENOENT : *lcn;
+		__entry->count = error ? 0 : *count;
+		__entry->allocated = !error && *allocated;
+		__entry->error = error;
+	),
+	TP_printk("dev %d:%d ino 0x%llx attr_type 0x%x name %s vcn %lld requested %lld lcn %lld count %lld allocated %d error %d",
+		  MAJOR(__entry->dev), MINOR(__entry->dev), __entry->ino,
+		  __entry->attr_type,
+		  __print_hex_str(__get_dynamic_array(name),
+				  __get_dynamic_array_len(name)),
+		  __entry->vcn, __entry->requested, __entry->lcn, __entry->count,
+		 __entry->allocated, __entry->error)
+);
+
 #endif /* _NTFS_TRACE_H */
 
 #undef TRACE_INCLUDE_PATH
 #define TRACE_INCLUDE_PATH .
 #undef TRACE_INCLUDE_FILE
 #define TRACE_INCLUDE_FILE ntfs_trace

