Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797226731;
	b=gpYFrdHU1wWAnFnlVvOV/RiOYtFVh/dhvSzPZ2E6MrEBDWvlFh47jKrNEQbnOEMTpoPL
	 WpXk/76F+8EY1mh3h2sAiCbldRIngeNMS8vkXGYARkEmLY43dGGAE0Eml3sfJ7LF1fjWt
	 Avl4+Uw/vAhNgsgzIK9XOdWc484Z1Z3sp80qQ9kMQeqwfHgXv03bQ25ush5wGtw3LLbJN
	 vQ8SSCKhgVSWCEYxPZ1gdhWkmr/7EYflAQnrwtiUPbsBmWel0X/BMha9JFN6Z+Pmle2QL
	 OSAOLG4XjTFVnCwTAjz7HQ4ZIlD3SGhiUo74UiAQz7pFZfqRIRwrH3Hqv9SHe3v8BBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797226731;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=1ctWTFveGYVW80veleGZTNoFwEdHM0PLAyq8xys6XB8=;
	b=1JrTYpahTGGyFP+nIPX5m/ntUpnX25TJKP5vXyUWyyMz6t37Jo7Lcxb3YOzZG8sOhP0c
	 UQtkWfMIy9WhifIvyy8EEWn80Rn3CaYb5gxDYZTxqTybmVr4E6XXP8aZTSwZNe2wVLT8K
	 huzXKdUTy/U5bPoFNqSAuzAxa6lcwACW3cbVmK5KQ7dIJ3p8jJPBI9c9WV5807ZJwmVPt
	 WAT+DOUpJGC4MUOV0Pia8OoexkKb4V6+bfCv78227N1o3+vXtx+iXFTiEj50bGtrg84Dw
	 QlXpfM/ofSedvJNOPIP71f2T5IjX6cqU88OsqKt3xTuIJGl5ZnTyGAjJ3bkp1L3vWLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=aHB2VdSK;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D4D3606A31D
	for <ntfs@lists.linux.dev>; Mon, 14 Dec 2026 05:38:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D4D3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=aHB2VdSK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=1c
	tWTFveGYVW80veleGZTNoFwEdHM0PLAyq8xys6XB8=; b=aHB2VdSKtULdezM9Uw
	+igF3KLPPvpF80adA3xCestYCbwutSncCxi1J4qFM0IttFzvglzo60IBcx4jhf8h
	ULsi42WEt+fDLB2aMo+h/BGctsLLHVMCfQq7cn8dFcBo7WxvsI3dd9hgoQiR1AI5
	kDGotGsYDMzL17gf48w8ZfOT4=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wDnf8fbgB9rYP9BOw--.59679S2;
	Mon, 14 Dec 2026 13:38:36 +0800 (CST)
From: Dandan Wu <dand_wu@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin12138@163.com
Cc: ntfs@lists.linux.dev,
	dand_wu@163.com,
	Dandan Wu <wudandan@kylinos.cn>,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v3 08/16] ntfs: trace cluster mapping and mapping-pair updates
Date: Mon, 14 Dec 2026 13:37:07 +0800
Message-Id: <20261214053715.1367049-9-dand_wu@163.com>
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
X-CM-TRANSID:_____wDnf8fbgB9rYP9BOw--.59679S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3Ary8Jw1Duryktr1UCF1UGFg_yoW3GFW8pF
	y7A3sxKws7Jry7tws7tw4jqw1a93yxCr4Utr17WasrAa1vqrn7Kr47KryFvr9ayryrt34S
	qF4jk3y7CayUZrDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0p_pB-tUUUUU=
X-CM-SenderInfo: xgdqvslzx6il2tof0z/xtbC6hz5kWsfgNw6DAAA3A

From: Dandan Wu <wudandan@kylinos.cn>

Trace cluster mapping results and mapping-pair update requests and
results. Read mapping outputs inside the event only on success.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Dandan Wu <wudandan@kylinos.cn>
---
 fs/ntfs/attrib.c     | 35 +++++++++++++++-------
 fs/ntfs/ntfs_trace.h | 71 ++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 96 insertions(+), 10 deletions(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index 55f0f76ec146..5c467851604f 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -3965,34 +3965,40 @@ static int __ntfs_attr_update_mapping_pairs(struct ntfs_inode *ni,
 	bool finished_build;
 	bool first_updated = false;
 	struct super_block *sb;
 	struct runlist_element *start_rl;
 	unsigned int de_cluster_count = 0;
 
+	if (ni)
+		trace_ntfs_update_mapping_pairs_enter(ni, from_vcn);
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
@@ -4093,30 +4099,31 @@ static int __ntfs_attr_update_mapping_pairs(struct ntfs_inode *ni,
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
@@ -4317,17 +4324,21 @@ static int __ntfs_attr_update_mapping_pairs(struct ntfs_inode *ni,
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
+	if (ni)
+		trace_ntfs_update_mapping_pairs_exit(ni, err);
 	return err;
 }
 
 int ntfs_attr_update_mapping_pairs_locked(struct ntfs_inode *ni,
 					  s64 from_vcn,
 					 struct ntfs_inode *locked_ni)
@@ -5536,18 +5547,19 @@ int ntfs_attr_map_cluster(struct ntfs_inode *ni, s64 vcn_start, s64 *lcn_start,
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
@@ -5697,12 +5709,15 @@ int ntfs_attr_map_cluster(struct ntfs_inode *ni, s64 vcn_start, s64 *lcn_start,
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
index 78eebd325b10..0cee0d23e9e1 100644
--- a/fs/ntfs/ntfs_trace.h
+++ b/fs/ntfs/ntfs_trace.h
@@ -327,12 +327,17 @@ DEFINE_EVENT(ntfs_inode_error_class, ntfs_attr_expand_exit,
 
 DEFINE_EVENT(ntfs_inode_error_class, ntfs_attr_truncate_exit,
 	TP_PROTO(struct ntfs_inode *ni, int error),
 	TP_ARGS(ni, error)
 );
 
+DEFINE_EVENT(ntfs_inode_error_class, ntfs_update_mapping_pairs_exit,
+	TP_PROTO(struct ntfs_inode *ni, int error),
+	TP_ARGS(ni, error)
+);
+
 DECLARE_EVENT_CLASS(ntfs_iget_class,
 	TP_PROTO(struct super_block *sb, const struct ntfs_attr *attr,
 		 bool new_inode, int error),
 	TP_ARGS(sb, attr, new_inode, error),
 	TP_STRUCT__entry(
 		__field(u64, ino)
@@ -895,12 +900,78 @@ TRACE_EVENT(ntfs_attr_lookup,
 		  __entry->attr_type,
 		  __print_hex_str(__get_dynamic_array(name),
 				  __get_dynamic_array_len(name)),
 		  __entry->vcn, __entry->error)
 );
 
+TRACE_EVENT(ntfs_update_mapping_pairs_enter,
+	TP_PROTO(struct ntfs_inode *ni, s64 vcn),
+	TP_ARGS(ni, vcn),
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

