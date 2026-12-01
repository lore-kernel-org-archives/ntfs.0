Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796113737;
	b=o/GUet1xl41knOxobEcUhvQoTR45zZ8v/1K+5eNSkD1EZoeMULLh4yTq1HlcUjTtHHMm
	 6ZZeJsHR67/YFopwsVAq4ANQnshickdaqS+p9HwlXZR07EFAJaRK04JfsZxEw1haShFfc
	 PDpDPBrrGPwpiyyQzq4x/kAbHFvN25twvjNNUPOX4ogrXv/nmkyFZ+s7ww8dk/Ba8TkgD
	 qeDCOWPORxU3aYLsy2a6tLzTvEif2stZbZL5r3fJrsqRZsurBgE50WyJy+CYNtEla8OSz
	 4q6KWMREPtbtYfnYRwbtf5FLtRIRQUL/sIBQxHWSnKEeQTCtjdrvBNTGHcDHhA5KjqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113737;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=YvdX6S1SJSmYDxVfLX49BtNZ+sdOKnOJOAqTVDmHZgk=;
	b=2iljj9zf9rpZJffTsknPj8j3arlX8Xhq1RdH3Bqtp+VPQROrz7S63ZJQ3sIT3eMbjyBv
	 cHfF3UzcFFJ7jpet2OOukReQaUP2p7cV7n7hMyaVAI1/csZ8mdHcdzLvY/uv3qZUFNC3S
	 FDWlhqEq1VOGkQi5Bd8dDgAdPpOFTFhI+arBwW+oMcpwnuAxNhwUFFxQb7l5Wq2lrNof/
	 CBaEeMlgMuW3NPmrh1IYX6K/INfcBmizmNjW8N98pkhKWL21fUS/2WoF4qA1z5eJ1DqWI
	 YhO99XpjxGIXSM6BuvIiopgmlQqvMwHjidli68LjHWW449OClaoEAdhIO+GgoIAaLSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=VeB1thnW;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20030606A329
	for <ntfs@lists.linux.dev>; Tue,  1 Dec 2026 08:28:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20030606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=VeB1thnW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Yv
	dX6S1SJSmYDxVfLX49BtNZ+sdOKnOJOAqTVDmHZgk=; b=VeB1thnW2kMnhmlhly
	G5h2zAMOtSUZ0FhMsXchlroE9ZnKWstWepQDiXcaKz+vkN6owA1MQ6E1geawt4m/
	re3M4SteYpEnqpTJYxZLBse0WEwsoO6mCV5xgH8i4gpDc4B3uG2T6P5KTw4mfY90
	z8vSEOQ5ilODTDnLX5nlgq4nw=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD336owhQ5rlKDwLg--.51742S4;
	Tue, 01 Dec 2026 16:28:35 +0800 (CST)
From: Dandan Wu <dand_wu@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin12138@163.com
Cc: ntfs@lists.linux.dev,
	Dandan Wu <wudandan@kylinos.cn>,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v1 10/18] ntfs: trace cluster mapping and mapping-pair updates
Date: Tue,  1 Dec 2026 16:27:16 +0800
Message-Id: <20261201082724.1167008-11-dand_wu@163.com>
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
X-CM-TRANSID:_____wD336owhQ5rlKDwLg--.51742S4
X-Coremail-Antispam: 1Uf129KBjvJXoW3Jw43Zw4xCF15Jry3Gw43Awb_yoW3Jr4kpF
	y7A39xKws7Jrnrtwn3tw1jq343uayxCr4Ut342g3srAan2qrn7Kr17KFyF9r9ay3yrtw1a
	qr4qk3y7uayUZrDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zR0dgJUUUUU=
X-CM-SenderInfo: xgdqvslzx6il2tof0z/xtbC6RPLY2sOhTOBgwAA3D

From: Dandan Wu <wudandan@kylinos.cn>

Trace cluster mapping results and mapping-pair update entry/exit to
distinguish allocation from encoding mappings into attribute records.
Preserve the requested VCN and read mapping outputs only on success.
A successful update does not establish that metadata has reached disk.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Dandan Wu <wudandan@kylinos.cn>
---
 fs/ntfs/attrib.c     | 38 ++++++++++++++------
 fs/ntfs/ntfs_trace.h | 84 ++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 112 insertions(+), 10 deletions(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index c2b47cdda092..c6fa2eec78a6 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -3892,6 +3892,7 @@ static int __ntfs_attr_update_mapping_pairs(struct ntfs_inode *ni,
 	struct mft_record *m;
 	struct attr_record *a;
 	s64 stop_vcn;
+	s64 requested_vcn = from_vcn;
 	int err = 0, mp_size, cur_max_mp_size, exp_max_mp_size;
 	bool finished_build;
 	bool first_updated = false;
@@ -3899,9 +3900,13 @@ static int __ntfs_attr_update_mapping_pairs(struct ntfs_inode *ni,
 	struct runlist_element *start_rl;
 	unsigned int de_cluster_count = 0;
 
+	if (ni)
+		trace_ntfs_update_mapping_pairs_enter(ni, from_vcn, 0);
 retry:
-	if (!ni || !ni->runlist.rl)
-		return -EINVAL;
+	if (!ni || !ni->runlist.rl) {
+		err = -EINVAL;
+		goto trace_out;
+	}
 
 	ntfs_debug("Entering for inode %llu, attr 0x%x\n",
 			(unsigned long long)ni->mft_no, ni->type);
@@ -3909,7 +3914,8 @@ static int __ntfs_attr_update_mapping_pairs(struct ntfs_inode *ni,
 	sb = ni->vol->sb;
 	if (!NInoNonResident(ni)) {
 		ntfs_error(sb, "%s: resident attribute", __func__);
-		return -EINVAL;
+		err = -EINVAL;
+		goto trace_out;
 	}
 
 	if (ni->nr_extents == -1)
@@ -3920,7 +3926,8 @@ static int __ntfs_attr_update_mapping_pairs(struct ntfs_inode *ni,
 	ctx = ntfs_attr_get_search_ctx(base_ni, NULL);
 	if (IS_ERR(ctx)) {
 		ntfs_error(sb, "%s: Failed to get search context", __func__);
-		return PTR_ERR(ctx);
+		err = PTR_ERR(ctx);
+		goto trace_out;
 	}
 
 	/* Fill attribute records with new mapping pairs. */
@@ -4027,11 +4034,11 @@ static int __ntfs_attr_update_mapping_pairs(struct ntfs_inode *ni,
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
 
@@ -4044,7 +4051,8 @@ static int __ntfs_attr_update_mapping_pairs(struct ntfs_inode *ni,
 				ntfs_attr_put_search_ctx(ctx);
 				if (ntfs_inode_add_attrlist(base_ni)) {
 					ntfs_error(sb, "Can not add attrlist");
-					return -EIO;
+					err = -EIO;
+					goto trace_out;
 				}
 				goto retry;
 			}
@@ -4250,11 +4258,15 @@ static int __ntfs_attr_update_mapping_pairs(struct ntfs_inode *ni,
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
+		trace_ntfs_update_mapping_pairs_exit(ni, requested_vcn, err);
 	return err;
 }
 
@@ -5439,12 +5451,13 @@ int ntfs_attr_map_cluster(struct ntfs_inode *ni, s64 vcn_start, s64 *lcn_start,
 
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
@@ -5600,6 +5613,11 @@ int ntfs_attr_map_cluster(struct ntfs_inode *ni, s64 vcn_start, s64 *lcn_start,
 out:
 	kvfree(old_rl);
 	ntfs_attr_put_search_ctx(ctx);
+trace_out:
+	trace_ntfs_attr_map_cluster(ni, vcn_start, max_clu_count,
+				    err ? LCN_ENOENT : *lcn_start,
+				    err ? 0 : *lcn_count,
+				    !err && *balloc, err);
 	return err;
 }
 
diff --git a/fs/ntfs/ntfs_trace.h b/fs/ntfs/ntfs_trace.h
index 60285ba02b6d..d21d1575f6b0 100644
--- a/fs/ntfs/ntfs_trace.h
+++ b/fs/ntfs/ntfs_trace.h
@@ -1043,6 +1043,90 @@ TRACE_EVENT(ntfs_attr_lookup,
 		  __entry->vcn, __entry->error)
 );
 
+DECLARE_EVENT_CLASS(ntfs_runlist_class,
+	TP_PROTO(struct ntfs_inode *ni, s64 vcn, int error),
+	TP_ARGS(ni, vcn, error),
+	TP_STRUCT__entry(
+		__field(dev_t, dev)
+		__field(u64, ino)
+		__field(u32, attr_type)
+		__dynamic_array(u8, name, ni->name_len * sizeof(__le16))
+		__field(s64, vcn)
+		__field(int, error)
+	),
+	TP_fast_assign(
+		__entry->dev = ni->vol->sb->s_dev;
+		__entry->ino = ni->mft_no;
+		__entry->attr_type = le32_to_cpu(ni->type);
+		if (ni->name_len)
+			memcpy(__get_dynamic_array(name), ni->name,
+			       ni->name_len * sizeof(__le16));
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
+#define DEFINE_NTFS_RUNLIST_EVENT(name) \
+DEFINE_EVENT(ntfs_runlist_class, name, \
+	TP_PROTO(struct ntfs_inode *ni, s64 vcn, int error), \
+	TP_ARGS(ni, vcn, error))
+
+DEFINE_NTFS_RUNLIST_EVENT(ntfs_update_mapping_pairs_enter);
+DEFINE_NTFS_RUNLIST_EVENT(ntfs_update_mapping_pairs_exit);
+
+DECLARE_EVENT_CLASS(ntfs_map_cluster_class,
+	TP_PROTO(struct ntfs_inode *ni, s64 vcn, s64 requested, s64 lcn, s64 count,
+		 bool allocated, int error),
+	TP_ARGS(ni, vcn, requested, lcn, count, allocated, error),
+	TP_STRUCT__entry(
+		__field(dev_t, dev)
+		__field(u64, ino)
+		__field(u32, attr_type)
+		__dynamic_array(u8, name, ni->name_len * sizeof(__le16))
+		__field(s64, vcn)
+		__field(s64, requested)
+		__field(s64, lcn)
+		__field(s64, count)
+		__field(bool, allocated)
+		__field(int, error)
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
+		__entry->lcn = lcn;
+		__entry->count = count;
+		__entry->allocated = allocated;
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
+#define DEFINE_NTFS_MAP_CLUSTER_EVENT(name) \
+DEFINE_EVENT(ntfs_map_cluster_class, name, \
+	TP_PROTO(struct ntfs_inode *ni, s64 vcn, s64 requested, s64 lcn, s64 count, \
+		 bool allocated, int error), \
+	TP_ARGS(ni, vcn, requested, lcn, count, allocated, error))
+
+DEFINE_NTFS_MAP_CLUSTER_EVENT(ntfs_attr_map_cluster);
+
 #endif /* _NTFS_TRACE_H */
 
 #undef TRACE_INCLUDE_PATH

