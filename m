Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.86
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797233330;
	b=vIYOT6P0Y9ruEO1DF7TW3sf3bKFxh5MnfEMd90OW7zwXI+96BFOSVi0tIi/tib6cvZMS
	 4w8Cienh10s1m7SpvKkxp+VG+X5OIFQbmM5z85reANM2ygd8ffD0rdf5N/UlVvK9ZSO8h
	 HnFv9Mk0Yb3+cFIRP5EEbTvxjny3rHzpPLDtT50pvozp5nax9GoxnIbpZLCR8QyLGXRx9
	 lkiK1uwT+O6deLFdhXvwGnkB6XEUBWFWJV9IVzavxaPiqj7vby8wxyHvKNxG77/3vmAUm
	 Y1p4D6Fg6bknx0US1g88Zyh3wVCHx936v8J/qNNswGP68Kgg6rVH5L4K1KzeLRZSLDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233330;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=h3Zv1zC1F0imeRaQgT7WquYI0xadFLA6pW0VkwJJg8Q=;
	b=GIYuPbUP4CenXd17pHKxF8hIq0sDVfjVh2jTYv4gzlipBIP7ZQO8tslx2Pi3KgwUUnns
	 6lDUwreQ7WZu3yzXvA6SLBR8yXKxCBWQzJfAQwl4xrFSEnHMr1duvZ9g/RROZ/8ppelZ5
	 /l5qxdd5IM4+oHHYsnVmkAf6K2FeYQ5l5+Va9vv8+IKmL+J7mNyVFtfHcii4mTUJ9pdvI
	 op5GmfVVJkiQ1bUxf6brzkvA9rVwGG0WoYEB6zWdt1/nVlCS9gFKHRBBCRZnSmiR9KXBU
	 4keDqfCMVzlBFOjT5tlwHxp2N7JrHuAZqHJs6QYuACdEnIeGEvmvaiYEA9e9IjyGunA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gxmvvOxW;
	arc=none smtp.remote-ip=95.215.58.86
Received: from mta1.migadu.com (out-86.mta1.migadu.com [95.215.58.86])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB55D606A31D
	for <ntfs@lists.linux.dev>; Mon, 14 Dec 2026 07:28:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB55D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gxmvvOxW
X-Envelope-To: ntfs@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=c9Uda7S3Ue1PFh59kEqwKHpbdyGm4Hl5HJiPT+f3HYg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797233327; v=1; x=1797838127;
 b=gxmvvOxWi7MXR9riJiRK2TbliFDF6klq5EdDcrUHKxc6fLauaRdsoBW2GJG2zstHrGlOpq+K
 W3vjreJQTKe/xqJcb//Aytkqu4ahgwdqRi9JABPPS2qdcS9kx4mgZ+0Mw1y5xzEvMdLqsTsB2p9
 Gw4D/0RTudHno82fqVEe6nHc=
X-Envelope-To: ntfs@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 7cd097ecd22b3d13;
	Mon, 14 Dec 2026 07:28:47 +0000
X-Mizu-Trace-ID: 7cd097ecd22b3d13
X-Migadu-Flow: FLOW_OUT
From: baolin.liu@linux.dev
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v2 2/9] ntfs: snapshot resident data for direct reads
Date: Mon, 14 Dec 2026 15:28:11 +0800
Message-ID: <20261214072818.1026045-3-baolin.liu@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261214072818.1026045-1-baolin.liu@linux.dev>
References: <20261214072818.1026045-1-baolin.liu@linux.dev>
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

