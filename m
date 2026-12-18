Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797564100;
	b=CVLbXE7ujjMFVRJg0iLhwUfcy9HSYcBtVcfWKc8+jYPDH8ZtP0IzUJvwImwtExcMKF9u
	 6fYRvsjEyVysnEWRo6fPm8mY6iaFQ8cQBmXJSi2eHvhMFTsIoUCMaULmby7Yd9FwUlxLO
	 2pid2FjnxhpmJVIQNKj2JcvcuZM48j3HCg+aMgrbj+v5wnsdvOgUIrylf0N4ZO/sfHV5T
	 MgRQ5m1g346V2qpvWK3R4xWrxSw1AieVnbJUe/0UUZa+NtVkLZnh1v9jHBxOFuVsdGwON
	 poheDdWsSJ6Pd3ROH/JhW09r1KRWx42tyt8r+TF8cK7C6xap/QvAN2x4EDOgzujvJnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797564100;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=q7h8XqciHhqpW1XjHqO0sMqhg/f+H6Xl4k/+nXtE33g=;
	b=Lp/RTAjZrmswVoo2U/HOVBhohHOdT9blhnASHt75mKIMOy4VRjJ5kCPLUufeqW3jZuCM
	 OdN23eEp03nu+NZukJxe2roEoc/vjjkaqNrqi4dJbLniwL9SURTe7u7a8YVGlRHQqGadO
	 3Jkgzc2GmLhdEDyEL9hRd6DSDFLuI9pK172X6F60414ViA0uoOxdjB/bPz3iSmT52d+Jj
	 zHkY5y2RkAhRbuZ5xVk1iwby1wRFTRmRbnio7yJyZgGRkq6+g23WZqUTAbkEOAwgQTbJg
	 a7fb/2O0Z3Dt7mtc6B/o4rD2e/7vjD9OAODfmTtvrblEwl0v9TbM7ojNYk4m1gymxJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3D66606A31D
	for <ntfs@lists.linux.dev>; Fri, 18 Dec 2026 03:21:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3D66606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 1f950368fa9211f19a56ed5b684f684d-20261218
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:b4cc8612-a40e-46f2-8e54-b6a0f03eb5dd,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:7db8b62,CLOUDID:e0d5defc874597873b6f4dd3d3b88fba,BulkI
	D:nil,BulkQuantity:0,SF:81|82|102|136|850|865|898,TC:nil,Content:0|15|50|9
	9,EDM:-3|-100,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,O
	SI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 1f950368fa9211f19a56ed5b684f684d-20261218
X-User: zenghongling@kylinos.cn
Received: from localhost.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <zenghongling@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 319392851; Fri, 18 Dec 2026 11:21:32 +0800
From: Hongling Zeng <zenghongling@kylinos.cn>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	liubaolin@kylinos.cn,
	zhongling0719@126.com,
	Hongling Zeng <zenghongling@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH v8 4/6] ntfs: serialize the mmap write fault initialized size update
Date: Fri, 18 Dec 2026 11:21:23 +0800
Message-Id: <20261218032125.2106955-5-zenghongling@kylinos.cn>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261218032125.2106955-1-zenghongling@kylinos.cn>
References: <20261218032125.2106955-1-zenghongling@kylinos.cn>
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

The mmap write fault path checks whether the faulting range extends
past ni->initialized_size with an unlocked read and then calls
ntfs_attr_set_initialized_size(), which rewrites the field and the
MFT record with its argument unconditionally. The call is made
without the MFT record lock that every other caller of the function
holds, and a buffered write or a second fault extending the
initialized size between the read and the rewrite can make the
rewrite shrink the field again, which exposes initialized data as
uninitialized.

Take the snapshot under size_lock, and hold the MFT record lock across
the check and the update, so the decision is made on the value that is
current for the record and the field can no longer regress through the
fault path.  A fault holds the mapping invalidate lock shared, which
shrinking takes exclusively, so the field can only move forward here: a
snapshot that already covers the fault can skip the record lock, which is
the steady state once ntfs_file_mmap_prepare() has extended the
initialized size.  Skipping is the only use of that outer snapshot, since
the update itself is decided again under the record lock.

Fixes: b041ca562526 ("ntfs: update iomap and address space operations")
Cc: stable@vger.kernel.org
Signed-off-by: Hongling Zeng <zenghongling@kylinos.cn>
Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Reviewed-by: Hyunchul Lee <hyc.lee@gmail.com>
---
 fs/ntfs/attrib.c |  1 +
 fs/ntfs/iomap.c  | 31 +++++++++++++++++++++++++++----
 2 files changed, 28 insertions(+), 4 deletions(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index 4416cbf2f002..169627138eb0 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -2431,6 +2431,7 @@ int ntfs_attr_set(struct ntfs_inode *ni, s64 ofs, s64 cnt, const u8 val)
 	return ret;
 }
 
+/* The caller must hold the base inode's mft record lock. */
 int ntfs_attr_set_initialized_size(struct ntfs_inode *ni, loff_t new_size)
 {
 	struct ntfs_attr_search_ctx *ctx;
diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
index df6f3869469b..df2ef97982d9 100644
--- a/fs/ntfs/iomap.c
+++ b/fs/ntfs/iomap.c
@@ -695,10 +695,33 @@ static int ntfs_write_da_iomap_begin_non_resident(struct inode *inode,
 			return err;
 	}
 
-	if (ntfs_iomap_flags & NTFS_IOMAP_FLAGS_MKWRITE &&
-	    iomap->offset + iomap->length > ni->initialized_size) {
-		err = ntfs_attr_set_initialized_size(ni,
-				iomap->offset + iomap->length);
+	if (ntfs_iomap_flags & NTFS_IOMAP_FLAGS_MKWRITE) {
+		loff_t end = iomap->offset + iomap->length;
+		loff_t initialized_size;
+
+		/*
+		 * A write fault holds the mapping invalidate lock shared, which
+		 * shrinking takes exclusively, so the initialized size can only
+		 * move forward here.  A snapshot that already covers the fault
+		 * needs neither the record lock nor an update, and that is the
+		 * common case.  The same snapshot cannot be used the other way
+		 * round: ntfs_attr_set_initialized_size() stores
+		 * unconditionally, so the decision to update is retaken under
+		 * mrec_lock.
+		 */
+		read_lock_irqsave(&ni->size_lock, irqflags);
+		initialized_size = ni->initialized_size;
+		read_unlock_irqrestore(&ni->size_lock, irqflags);
+
+		if (end > initialized_size) {
+			mutex_lock(&mrec_ni->mrec_lock);
+			read_lock_irqsave(&ni->size_lock, irqflags);
+			initialized_size = ni->initialized_size;
+			read_unlock_irqrestore(&ni->size_lock, irqflags);
+			if (end > initialized_size)
+				err = ntfs_attr_set_initialized_size(ni, end);
+			mutex_unlock(&mrec_ni->mrec_lock);
+		}
 	}
 
 	return err;
-- 
2.25.1

