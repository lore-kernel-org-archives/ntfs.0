Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796088791;
	b=BvbziVZQpwsYJ+oQnsVaKMBojWnUZYaN812ieD7X2M2V5S2eU1+xmOxN5+MHqdCeKvD0
	 7oO3DKDvNxlbhnF8gzRckcUSo4q9twIQ939DZujOekL9stH5++oqj4oJVcMYjOCmKSfWv
	 Q880cQDkeUxaYdYmlyDFOZc5bR9Z5oFKyfpNtKdpHQMzRWuBmB/cBcGxoesjzGplmKaq4
	 9l1c3iX8GjSFWyDHtjiiePnm7hyvnZ3VoY9d9eeK7WTIlsETRTNv6F4Ta1sDEku0Ayl2M
	 V2dlfxZrbF+KtE556VVbidBdp0eBx+95md1qEdTo6j3+rDrb4WMz2wc5bP/EPiCCbng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796088791;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=selMz9fCR/YQRdUrOeP/kyLZL2390oF6P2xayzKOF3s=;
	b=fzaxWSGWT4M31e/26xLjN5lgfm9BS82Ohy6zn1PoaQtGAj0h6AkxV8uMtoh7gpIxFeDy
	 eOQFZe3Axt5aM48Z2uhyNfuBNGWNBynI3K9vxzfjsAhY+mkWQ8Q4/Ww5yZMzzIr4ylCPV
	 RIM3933ehzLDS5D7wpVqb8BCMPMTVepi5D4afMJrgQkUE1ceyyKv5ZC+KUd1p518kH3lz
	 JD7o3KIIXo1hC9qnXtJGqOAPHeMSDVf46pRvPan5SCB5z9Tduw2TjHrkOP/wmJ/85u23w
	 YFqEybO8BPPQa6Jk8BgoWSnxwpu2tqUNHKIGy8cGV9wUO7WEZ+k01ucEEEFn8CUkUAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8BAE606A32D
	for <ntfs@lists.linux.dev>; Tue,  1 Dec 2026 01:33:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8BAE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 24be4f70ed2711f19a56ed5b684f684d-20261201
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:3b000e0a-fd28-4be7-ba10-1ee5ce32550d,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:7db8b62,CLOUDID:cf3cc409624118f16d9699f903177acc,BulkI
	D:nil,BulkQuantity:0,SF:81|82|102|136|850|865|898,TC:nil,Content:0|15|50|9
	9,EDM:-3|-100,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,O
	SI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 24be4f70ed2711f19a56ed5b684f684d-20261201
X-User: zenghongling@kylinos.cn
Received: from localhost.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <zenghongling@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1701738841; Tue, 01 Dec 2026 09:33:00 +0800
From: Hongling Zeng <zenghongling@kylinos.cn>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	liubaolin12138@163.com
Cc: ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Hongling Zeng <zenghongling@kylinos.cn>,
	stable@vger.kernel.org,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v4 5/6] ntfs: serialize the mmap write fault initialized size update
Date: Tue,  1 Dec 2026 09:32:49 +0800
Message-Id: <20261201013250.503820-6-zenghongling@kylinos.cn>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261201013250.503820-1-zenghongling@kylinos.cn>
References: <20261201013250.503820-1-zenghongling@kylinos.cn>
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

Hold the MFT record lock across the check and the update and read
initialized_size under size_lock inside the critical section, so the
decision is made on the value that is current for the record and the
field can no longer regress through the fault path.

Fixes: b041ca562526 ("ntfs: update iomap and address space operations")
Cc: stable@vger.kernel.org
Signed-off-by: Hongling Zeng <zenghongling@kylinos.cn>
Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
---
 fs/ntfs/attrib.c |  1 +
 fs/ntfs/iomap.c  | 15 +++++++++++----
 2 files changed, 12 insertions(+), 4 deletions(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index 081ce3e829f2..56df3049a386 100644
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
index a9c04fb964ba..f191bd5c444e 100644
--- a/fs/ntfs/iomap.c
+++ b/fs/ntfs/iomap.c
@@ -669,10 +669,17 @@ static int ntfs_write_da_iomap_begin_non_resident(struct inode *inode,
 			return err;
 	}
 
-	if (ntfs_iomap_flags & NTFS_IOMAP_FLAGS_MKWRITE &&
-	    iomap->offset + iomap->length > ni->initialized_size) {
-		err = ntfs_attr_set_initialized_size(ni,
-				iomap->offset + iomap->length);
+	if (ntfs_iomap_flags & NTFS_IOMAP_FLAGS_MKWRITE) {
+		loff_t initialized_size;
+
+		mutex_lock(&mrec_ni->mrec_lock);
+		read_lock_irqsave(&ni->size_lock, irqflags);
+		initialized_size = ni->initialized_size;
+		read_unlock_irqrestore(&ni->size_lock, irqflags);
+		if (iomap->offset + iomap->length > initialized_size)
+			err = ntfs_attr_set_initialized_size(ni,
+					iomap->offset + iomap->length);
+		mutex_unlock(&mrec_ni->mrec_lock);
 	}
 
 	return err;
-- 
2.25.1

