Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.103
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797847638;
	b=oyYZolROEV0KHH4I5v52kRJw1KHcUcGH7MPTRLksDFvTs48hyCaXX9oiHS6W+HzrQUZj
	 1wYOkHvJGQgCmvDc8yb2uRkAIL4S5vglmQXbS0XofQamJ2/lvk6Ov8TF0yOP6FoLd5qzP
	 lhDl4Opdd/OxQtqhaMIwfBxfcYiiwAoU0Q9raJDqhBrojoujQdCJaDo2ETXvagtoXLfxT
	 BSFzUNHiXM+Vk47BfFEaVg+Wtkj1YJngPApPTg65IHmGc7TSmZYO3wKQNazvRaF/wxtIh
	 t03ZK/sCuXUALpTqVPsPTPWxWJ53XJR4kC7/RdLCva9kbpsSc+JV3ttBGcSakNYePyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847638;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=h3Zv1zC1F0imeRaQgT7WquYI0xadFLA6pW0VkwJJg8Q=;
	b=RHrW2cC9CZuXYeQAVVhYq5AVwUhA926UtpDbZEv8NCKtSxJnC+8BGbRwUm+KwmtcduQv
	 tyQkfxxNVBoc0eyJQoVXFfSBt9jE9RxspR/1RyMXAuIEHVlPvAvE1JxJBYHVB3zMRCui3
	 6k/4a4J+kzAd20glcknVSe5AZU4Fie5AH/+kY7Y7Sz7Hm2XvYpB4G2DP/Gg/075jO1OxE
	 VzZXu2fxXwIgiepgsBslfQtZNgo7HFRhJ56x1cwbEnKwDzdIvuqhXmWAYyIgUs68vN1Sb
	 0YVFPrW0LRt9i52tj/EiMQhgqAkisnxnVRNlaDatO+QC5c1cjszstwMLZpeYO9ak8dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=A76+SgKH;
	arc=none smtp.remote-ip=95.215.58.103
Received: from mta1.migadu.com (out-103.mta1.migadu.com [95.215.58.103])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7FC3606A335
	for <ntfs@lists.linux.dev>; Mon, 21 Dec 2026 10:07:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7FC3606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=A76+SgKH
X-Envelope-To: ntfs@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=c9Uda7S3Ue1PFh59kEqwKHpbdyGm4Hl5HJiPT+f3HYg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797847635; v=1; x=1798452435;
 b=A76+SgKHJLRTNugqCSVV2d1g8kSZMMUcGj+vbbj4szOpEmKvBTdMbNiXSMVCWB/bgjb+msHL
 qNQmAK0wVBlV6cidRYrtrXtl45OTFdXv3u8S5IduL0VlgohT1fG8fONHpvhavWkxZI8/X/wgITl
 KaEJUmoAsK9hGoad09gr/EMc=
X-Envelope-To: ntfs@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id c965c67ed5c1f039;
	Mon, 21 Dec 2026 10:07:15 +0000
X-Mizu-Trace-ID: c965c67ed5c1f039
X-Migadu-Flow: FLOW_OUT
From: baolin.liu@linux.dev
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v3 02/10] ntfs: snapshot resident data for direct reads
Date: Mon, 21 Dec 2026 18:06:46 +0800
Message-ID: <20261221100654.1774911-3-baolin.liu@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221100654.1774911-1-baolin.liu@linux.dev>
References: <20261221100654.1774911-1-baolin.liu@linux.dev>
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

From: Baolin Liu <liubaolin@kylinos.cn>

Resident direct reads copy data to userspace while holding mrec_lock.
A user fault can acquire mmap_lock, reversing the mmap_lock ->
invalidate_lock -> mrec_lock order used by mmap and attribute operations.
Running generic/075 followed by generic/210 or generic/418 exposes this
lockdep cycle.

Copy the resident data into a temporary buffer under mrec_lock, then
release the lock before returning the direct-read mapping to iomap.
Free the snapshot in the end callback, including after failed or partial
user copies. Buffered reads retain their existing locking.

Fixes: d9e00c457d4a ("ntfs: serialize resident iomap reads with mrec_lock")
Signed-off-by: Baolin Liu <liubaolin@kylinos.cn>
---
 fs/ntfs/iomap.c | 20 ++++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
index 616a40a792..8b4c7a66cc 100644
--- a/fs/ntfs/iomap.c
+++ b/fs/ntfs/iomap.c
@@ -285,8 +285,22 @@ static int __ntfs_read_iomap_begin(struct inode *inode, loff_t offset, loff_t le
 static int ntfs_read_iomap_begin(struct inode *inode, loff_t offset, loff_t length,
 		unsigned int flags, struct iomap *iomap, struct iomap *srcmap)
 {
-	return __ntfs_read_iomap_begin(inode, offset, length, flags, iomap,
-			srcmap, true, true);
+	struct ntfs_inode *base_ni;
+	void *data;
+	int err;
+
+	err = __ntfs_read_iomap_begin(inode, offset, length, flags, iomap,
+				      srcmap, true, true);
+	if (err || !(flags & IOMAP_DIRECT) || iomap->type != IOMAP_INLINE)
+		return err;
+
+	/* Direct reads may fault on user memory; do not hold mrec_lock. */
+	base_ni = iomap->private;
+	data = kmemdup(iomap->inline_data, iomap->length, GFP_NOFS);
+	mutex_unlock(&base_ni->mrec_lock);
+	iomap->private = NULL;
+	iomap->inline_data = data;
+	return data ? 0 : -ENOMEM;
 }
 
 static int ntfs_read_iomap_end(struct inode *inode, loff_t pos, loff_t length,
@@ -296,6 +310,8 @@ static int ntfs_read_iomap_end(struct inode *inode, loff_t pos, loff_t length,
 
 	if (base_ni)
 		mutex_unlock(&base_ni->mrec_lock);
+	else if ((flags & IOMAP_DIRECT) && iomap->type == IOMAP_INLINE)
+		kfree(iomap->inline_data);
 	return written;
 }
 
-- 
2.53.0

