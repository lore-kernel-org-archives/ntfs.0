Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796113740;
	b=f1jQPEIEbA/6dBQwmPbzWtqfir2S4eMWELkIyXk6F04E3wWMOHkzDz1hONk9p3jNYEax
	 a5pkHdrCRcbyrCtCYC70wK4BfW2Sn+ckWLCz9srwPgfxHxh/J66lBmgCptYGA1LpEybB/
	 s/key2bXkSd9VqpyLmNtk0VJe0dnVm2UqFhtVqKkKovfC8OOoqgd5Hpo/tIxZ45Io+oYC
	 wzatJuQz8SGM5/AgWy8XJQSHFahBEXMPXOQCUNhFjdX67q8HQfFvc3EvwjzvZjr4KT+3I
	 UzrMALOXgexYHwZCzkIBxVf8nF00vCFkKbWIJ0VROYDpDb+CtOfMaODPHcFbidd7ODg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113740;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=uDBA83eVnpY00WYMPOSHSts5Ro0AlNXsxFUNFFgRUvE=;
	b=mLyUpKdlJdW8uoDz+Xsz9Z5LkGNHphohMttW27zFQfC0pD99tSj0a8HqODW/tWQ81GDj
	 q2DDbFc6dDJ3i2q38VHvZxv2yKLfvgd+53FWkUkKxPpycOmOuN/3VPJz+nasDl0v2chGm
	 yW4nmkbGI37o2gnen32+HnFeBC6JqAQHfP+K2uL3iHbrqSPREa1pLUZKux4ALv79t7SRw
	 To7U0VpNLBxRFe8Rbilpcs3te7gWKXul7LJ6tvQr/1BR5oRLAT5d0c6qjpVbGNNl909eL
	 rjZuM2X1KE9W3YlQSGQ2PdSRBZmTxkAcYZ+f99dYevdS3X7YD9QhUPoVw1Tego49PnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="E/4iwzvU";
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22E69606A32C
	for <ntfs@lists.linux.dev>; Tue,  1 Dec 2026 08:28:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22E69606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=E/4iwzvU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=uD
	BA83eVnpY00WYMPOSHSts5Ro0AlNXsxFUNFFgRUvE=; b=E/4iwzvUATjEADc4kM
	uteUYw3zJgSH4jOF0cOAHHfAU8q330zPsm3qcfPiiRzqcB5nwNvr/DXpGC73tG3n
	zNqnsncUisw/usyVlCwRdo8Gu9n374GGifPmbM+azIjC7NxG/IvvKrlKY2cZSEfQ
	RNrQDMDZB5RwoNZT8X3tpAV18=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD336owhQ5rlKDwLg--.51742S5;
	Tue, 01 Dec 2026 16:28:35 +0800 (CST)
From: Dandan Wu <dand_wu@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin12138@163.com
Cc: ntfs@lists.linux.dev,
	Dandan Wu <wudandan@kylinos.cn>,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v1 11/18] ntfs: trace delayed allocation reservation accounting
Date: Tue,  1 Dec 2026 16:27:17 +0800
Message-Id: <20261201082724.1167008-12-dand_wu@163.com>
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
X-CM-TRANSID:_____wD336owhQ5rlKDwLg--.51742S5
X-Coremail-Antispam: 1Uf129KBjvJXoWxAF1DKF1xZry8GF18XF4DXFb_yoWrCry3pF
	n7Ja43Gw4rJrnrK393tws0qryF9a4fG3yUGw1UW34fZ3Wvvr1xKrnrKFnYvryvkrW5Aw1Y
	qF1jk3yUu34UZw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zRtkuxUUUUU=
X-CM-SenderInfo: xgdqvslzx6il2tof0z/xtbC6RTMZGsOhTSBqwAA3r

From: Dandan Wu <wudandan@kylinos.cn>

Trace cluster reservation and release requests through buffered mapping,
allocation conversion, failure and inode cleanup. Record inode/stream
identity where available; allocator releases set has_inode=0 because
ntfs_cluster_alloc() only has volume context. Counts describe requests,
not the global free-space balance.

Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Dandan Wu <wudandan@kylinos.cn>
---
 fs/ntfs/inode.c      |  1 +
 fs/ntfs/iomap.c      |  5 ++++-
 fs/ntfs/lcnalloc.c   |  4 +++-
 fs/ntfs/ntfs_trace.h | 39 +++++++++++++++++++++++++++++++++++++++
 4 files changed, 47 insertions(+), 2 deletions(-)

diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
index 524ebc607a6b..b69256a57c72 100644
--- a/fs/ntfs/inode.c
+++ b/fs/ntfs/inode.c
@@ -447,6 +447,7 @@ static int ntfs_non_resident_dealloc_clusters(struct ntfs_inode *ni)
 	}
 
 	ntfs_release_dirty_clusters(ni->vol, ni->i_dealloc_clusters);
+	trace_ntfs_release_reserved_clusters(ni->vol, ni, ni->i_dealloc_clusters);
 	ntfs_attr_put_search_ctx(actx);
 	return err;
 }
diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
index 8f38763f4776..dbccf69d685f 100644
--- a/fs/ntfs/iomap.c
+++ b/fs/ntfs/iomap.c
@@ -506,8 +506,10 @@ static int ntfs_write_simple_iomap_begin_non_resident(struct inode *inode, loff_
 		up_write(&ni->runlist.lock);
 		mutex_unlock(&mrec_ni->mrec_lock);
 
-		if (lcn < LCN_DELALLOC)
+		if (lcn < LCN_DELALLOC) {
 			ntfs_hold_dirty_clusters(vol, max_clu_count);
+			trace_ntfs_reserve_clusters(vol, ni, max_clu_count);
+		}
 
 		rl_length = ntfs_cluster_to_bytes(vol, max_clu_count);
 		if (length > rl_length - vcn_ofs)
@@ -551,6 +553,7 @@ static int ntfs_write_simple_iomap_begin_non_resident(struct inode *inode, loff_
 				err = 0;
 			if (err) {
 				ntfs_release_dirty_clusters(vol, max_clu_count);
+				trace_ntfs_release_reserved_clusters(vol, ni, max_clu_count);
 				return err;
 			}
 		}
diff --git a/fs/ntfs/lcnalloc.c b/fs/ntfs/lcnalloc.c
index b0f1102c63e0..ffb22f14c6ca 100644
--- a/fs/ntfs/lcnalloc.c
+++ b/fs/ntfs/lcnalloc.c
@@ -778,8 +778,10 @@ switch_to_data1_zone:		search_zone = 2;
 			err = -EIO;
 			goto out_restore;
 		}
-		if (is_dealloc == true)
+		if (is_dealloc) {
 			ntfs_release_dirty_clusters(vol, rl->length);
+			trace_ntfs_release_reserved_clusters(vol, NULL, rl->length);
+		}
 		ntfs_debug("Done.");
 		goto out_restore;
 	}
diff --git a/fs/ntfs/ntfs_trace.h b/fs/ntfs/ntfs_trace.h
index d21d1575f6b0..7858010f17d3 100644
--- a/fs/ntfs/ntfs_trace.h
+++ b/fs/ntfs/ntfs_trace.h
@@ -1127,6 +1127,45 @@ DEFINE_EVENT(ntfs_map_cluster_class, name, \
 
 DEFINE_NTFS_MAP_CLUSTER_EVENT(ntfs_attr_map_cluster);
 
+DECLARE_EVENT_CLASS(ntfs_reservation_class,
+	TP_PROTO(struct ntfs_volume *vol, const struct ntfs_inode *ni,
+		 s64 clusters),
+	TP_ARGS(vol, ni, clusters),
+	TP_STRUCT__entry(
+		__field(dev_t, dev)
+		__field(bool, has_inode)
+		__field(u64, ino)
+		__field(u32, attr_type)
+		__dynamic_array(u8, name, ni ? ni->name_len * sizeof(__le16) : 0)
+		__field(s64, clusters)
+	),
+	TP_fast_assign(
+		__entry->dev = vol->sb->s_dev;
+		__entry->has_inode = ni != NULL;
+		__entry->ino = ni ? ni->mft_no : 0;
+		__entry->attr_type = ni ? le32_to_cpu(ni->type) : 0;
+		if (ni && ni->name_len)
+			memcpy(__get_dynamic_array(name), ni->name,
+			       ni->name_len * sizeof(__le16));
+		__entry->clusters = clusters;
+	),
+	TP_printk("dev %d:%d has_inode %d ino 0x%llx attr_type 0x%x name %s clusters %lld",
+		  MAJOR(__entry->dev), MINOR(__entry->dev),
+		  __entry->has_inode, __entry->ino, __entry->attr_type,
+		  __print_hex_str(__get_dynamic_array(name),
+				  __get_dynamic_array_len(name)),
+		  __entry->clusters)
+);
+
+#define DEFINE_NTFS_RESERVATION_EVENT(name) \
+DEFINE_EVENT(ntfs_reservation_class, name, \
+	TP_PROTO(struct ntfs_volume *vol, const struct ntfs_inode *ni, \
+		 s64 clusters), \
+	TP_ARGS(vol, ni, clusters))
+
+DEFINE_NTFS_RESERVATION_EVENT(ntfs_reserve_clusters);
+DEFINE_NTFS_RESERVATION_EVENT(ntfs_release_reserved_clusters);
+
 #endif /* _NTFS_TRACE_H */
 
 #undef TRACE_INCLUDE_PATH

