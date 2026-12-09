Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796783870;
	b=S+t8Bv/ESbf2OKBuOASA4cV1cX9oJiapqRvEiV59PR82Ni33DCPsEEKzoPVIYUmvKww5
	 XyYyiZfCA94SdXFKwB3smJOsdBoZeDKmLqbG7OHEShyDKMB3t5Fp9EgY+Ebwb41JpaH8s
	 wdJsPKHreI/hd+zuNA/xyysQh2BGMC1qO6RTQ3RX68gY20nlFVTwTfm1AWfIhSjgPjWOh
	 snaa5RYypul5lKPx3yTh43+qi4DOwcY9Q65x1IqIsXvUImr2e+IgntbZ5JbBFYoOs4LkM
	 nmlIwQk+AvNBz7Znlp/TTsJ/bm7V9v9ai5hFtJXOuWqBSH4vzGmEWEscFD92Tv7LZQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796783870;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=KlfWO84EGBVTwmuo/2Uh2Om2H8k1a03c//66WUUwAW8=;
	b=oooilvAj8Va9NHYPGWFEXvfqV/ripM9QCBdOO6yLBd6wq0MhGIyQbxEb/eyeaCK6s+Dx
	 feCmYuMKTU0/szEtEmz/x5pNJnypi/SE0utcBMeLgqXMMVER6XJRMREk+NzzFS+cffLk9
	 T5cvMYHXd82k+Y/11JfA4ZTR9YUC1wiDDg2bSc2PCratlQDg/rIZFXPDmXLRFdOIRovmI
	 jvLhNmjZiotNKVG//s3YTbW2HdM6uHFr1NmBRqgrqWmuLHiK2lZGBZwTF5fBtFo6BdsU0
	 GoB21wKoIGNxacOPmGSwuFRJwh01M2xrFb7Lt3NUwxm1VnKy05NWMzoo7J6zHNVg2Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=SFJvzC8T;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A944606A32D
	for <ntfs@lists.linux.dev>; Wed,  9 Dec 2026 02:37:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A944606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=SFJvzC8T
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Kl
	fWO84EGBVTwmuo/2Uh2Om2H8k1a03c//66WUUwAW8=; b=SFJvzC8TBQcyAXL4r+
	goABLwLlQWWZR6jwMsHkrPgZMPBTIy74MNgtD9dyLQ3c05vtZUPTjtCqjWKrerLJ
	MZDWZZEyMPmOjCt3BgySxtpUm2RAl5pUmmpDs1gQHAA5vj56FTK4wBf3SryQg3lc
	iLSmXyJHeU0HqwfcPrSkGD/40=
Received: from localhost.localdomain (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgDHAXXwvhhrf2h+Jg--.9652S2;
	Wed, 09 Dec 2026 10:37:37 +0800 (CST)
From: Dandan Wu <dand_wu@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin12138@163.com
Cc: ntfs@lists.linux.dev,
	Dandan Wu <wudandan@kylinos.cn>,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v2 08/16] ntfs: trace cluster mapping and mapping-pair updates
Date: Wed,  9 Dec 2026 10:36:02 +0800
Message-Id: <20261209023610.1469006-9-dand_wu@163.com>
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
X-CM-TRANSID:PCgvCgDHAXXwvhhrf2h+Jg--.9652S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3Ary5AFW7Gr47Cw1xGr4rZrb_yoWxWF13pF
	y7A3sxKws7Jr17tws3tw1jqw1avayIkr4Ut342g3srAa1vqrn7Kr17KryF9r9ay3s5t34S
	qr4jka9rCa1UZrDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jeFAJUUUUU=
X-CM-SenderInfo: xgdqvslzx6il2tof0z/xtbC6hHMZGsYvvGMswAA3Q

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
index 62f9766d7afb..d08efe2fbcb8 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -3899,9 +3899,13 @@ static int __ntfs_attr_update_mapping_pairs(struct ntfs_inode *ni,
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
@@ -3909,7 +3913,8 @@ static int __ntfs_attr_update_mapping_pairs(struct ntfs_inode *ni,
 	sb = ni->vol->sb;
 	if (!NInoNonResident(ni)) {
 		ntfs_error(sb, "%s: resident attribute", __func__);
-		return -EINVAL;
+		err = -EINVAL;
+		goto trace_out;
 	}
 
 	if (ni->nr_extents == -1)
@@ -3920,7 +3925,8 @@ static int __ntfs_attr_update_mapping_pairs(struct ntfs_inode *ni,
 	ctx = ntfs_attr_get_search_ctx(base_ni, NULL);
 	if (IS_ERR(ctx)) {
 		ntfs_error(sb, "%s: Failed to get search context", __func__);
-		return PTR_ERR(ctx);
+		err = PTR_ERR(ctx);
+		goto trace_out;
 	}
 
 	/* Fill attribute records with new mapping pairs. */
@@ -4027,11 +4033,11 @@ static int __ntfs_attr_update_mapping_pairs(struct ntfs_inode *ni,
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
 
@@ -4044,7 +4050,8 @@ static int __ntfs_attr_update_mapping_pairs(struct ntfs_inode *ni,
 				ntfs_attr_put_search_ctx(ctx);
 				if (ntfs_inode_add_attrlist(base_ni)) {
 					ntfs_error(sb, "Can not add attrlist");
-					return -EIO;
+					err = -EIO;
+					goto trace_out;
 				}
 				goto retry;
 			}
@@ -4250,11 +4257,15 @@ static int __ntfs_attr_update_mapping_pairs(struct ntfs_inode *ni,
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
 
@@ -5439,12 +5450,13 @@ int ntfs_attr_map_cluster(struct ntfs_inode *ni, s64 vcn_start, s64 *lcn_start,
 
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
@@ -5600,6 +5612,9 @@ int ntfs_attr_map_cluster(struct ntfs_inode *ni, s64 vcn_start, s64 *lcn_start,
 out:
 	kvfree(old_rl);
 	ntfs_attr_put_search_ctx(ctx);
+trace_out:
+	trace_ntfs_attr_map_cluster(ni, vcn_start, max_clu_count,
+				    lcn_start, lcn_count, balloc, err);
 	return err;
 }
 
diff --git a/fs/ntfs/ntfs_trace.h b/fs/ntfs/ntfs_trace.h
index daa7bc0238aa..2f8524842d76 100644
--- a/fs/ntfs/ntfs_trace.h
+++ b/fs/ntfs/ntfs_trace.h
@@ -334,6 +334,11 @@ DEFINE_EVENT(ntfs_inode_error_class, ntfs_attr_truncate_exit,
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
@@ -927,6 +932,72 @@ TRACE_EVENT(ntfs_attr_lookup,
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

