Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796123613;
	b=OAcphzHlrMxfUfneZTgtBG/PK75xiTka67XrrRmbAfSeQTbBlghtbN7aTe5lD9p8yatX
	 gpH4FnlU5diYxKeEumrV0iXQHL3/ITM7skGJ0CCUn2QkKLEqYPD6Fh/96jzmM95vzJJi3
	 dIyEbJRVzyUIZLXJpjKUnAyQ8GO5hB39wDUXgM3geaFzlqPHVvY8pRFdm9WGaH8UkBw2E
	 7UpnTcSH6Gwls6D6zQGbW8IhYvOj4j3kzPK29YGxciEAjho6I+fCv9lrJ7ewUMyWfkuGz
	 OcVzZNDD0G7YeoFaL2Esv7mMp9nW+43xX4YQQSBEqPB954bWAzCYX6HIYNI00ag6QuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796123613;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pBLNBvEZ3sCiLHSrgX3XbZuK6afzd6sBYVRYsyhW9YM=;
	b=4viqfOCy2phu02Nms8ZiBRKiPZ8m9uzLQsT3/TucatVtGGdkEjbBaHRHCjtMtgUXU0u9
	 NyVrLgZ20LX7IqSfRdgP/kAepYxnYyMrLknXJdTzuBlmLdwbSOondgtZSfQHZdi7+ienV
	 eKRU3QNlIEGAoibvGbkXjDxcclVChGRT9IuI0q0al0Im1resomWd9x+36xbjuhiaUjvUO
	 Vdk15AJRcgMdaQ6LbXKbvPIRAx2W6d/ZxCvx1Ybxo1HXGFkrDDd/MskfoU/mVNWq5Ij2S
	 XGi3wh0e+VUzshW/b9GHfEctOpg+YbTSHYfHa60fJ/UB657N2fWpTs9F9W56C1GN87Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B6D4606A685
	for <ntfs@lists.linux.dev>; Tue,  1 Dec 2026 11:13:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B6D4606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 3b5829bced7811f19a56ed5b684f684d-20261201
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:5d0846b6-129a-4c90-99bf-1bff82fde3e2,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:7db8b62,CLOUDID:35de5483ed54b9b08e58af697dc8ec70,BulkI
	D:nil,BulkQuantity:0,SF:81|82|102|850|865|898,TC:nil,Content:0|15|50|99,ED
	M:-3,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:
	0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 3b5829bced7811f19a56ed5b684f684d-20261201
X-User: zenghongling@kylinos.cn
Received: from localhost.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <zenghongling@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 123328377; Tue, 01 Dec 2026 19:13:27 +0800
From: Hongling Zeng <zenghongling@kylinos.cn>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin12138@163.com
Cc: ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Hongling Zeng <zenghongling@kylinos.cn>,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v5 1/6] ntfs: mark the record dirtied by a resident write in iomap_end
Date: Tue,  1 Dec 2026 19:13:16 +0800
Message-Id: <20261201111321.747420-2-zenghongling@kylinos.cn>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261201111321.747420-1-zenghongling@kylinos.cn>
References: <20261201111321.747420-1-zenghongling@kylinos.cn>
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

A buffered write to a resident attribute is copied straight into the
mft record found by the search in ntfs_write_iomap_begin_resident().
With an attribute list that record can be an extent record, while
ntfs_write_iomap_end_resident() only marks the base inode dirty, so
the record holding the copied data is never written out and the write
is lost on a clean unmount.

Carry the inode of the record the lookup found in iomap->private, so
ntfs_write_iomap_end_resident() can mark that record dirty once the
data has been copied into it.  The base inode the mrec_lock was taken
on follows from the extent link.  Marking the record after the copy
also keeps a write that failed before copying anything from writing
back an unchanged extent record.

Keep marking the base record in iomap_end.  The base record also
holds the standard information, which the write's timestamp update
modifies and which is likewise only written out when the record is
marked dirty.

Fixes: 5aec1efb11ab ("ntfs: use direct pointer for inline data to avoid redundant allocation")
Suggested-by: Hyunchul Lee <hyc.lee@gmail.com>
Signed-off-by: Hongling Zeng <zenghongling@kylinos.cn>
Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
---
 fs/ntfs/iomap.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
index ce916707f69b..920a1aa917fe 100644
--- a/fs/ntfs/iomap.c
+++ b/fs/ntfs/iomap.c
@@ -691,7 +691,8 @@ static int ntfs_write_iomap_begin_resident(struct inode *inode, loff_t offset,
 	iomap->inline_data = kattr;
 	iomap->offset = 0;
 	iomap->length = attr_len;
-	iomap->private = mrec_ni;
+	/* The record can be an extent record: let iomap_end mark it dirty. */
+	iomap->private = ctx->ntfs_ino;
 
 out:
 	if (ctx)
@@ -755,8 +756,14 @@ static int ntfs_write_iomap_end_resident(struct inode *inode, loff_t pos,
 					 loff_t length, ssize_t written,
 					 unsigned int flags, struct iomap *iomap)
 {
-	struct ntfs_inode *base_ni = iomap->private;
-
+	struct ntfs_inode *rec_ni = iomap->private;
+	struct ntfs_inode *base_ni = rec_ni->nr_extents >= 0 ? rec_ni :
+			rec_ni->ext.base_ntfs_ino;
+
+	/* Mark the record the data was copied into, if anything was. */
+	if (written && rec_ni != base_ni)
+		mark_mft_record_dirty(rec_ni);
+	/* The timestamp update dirties the base record regardless. */
 	mark_mft_record_dirty(base_ni);
 	mutex_unlock(&base_ni->mrec_lock);
 	return written;
-- 
2.25.1

