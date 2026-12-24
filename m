Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798130427;
	b=DCfjynfanCY+QO5yVywxJE5AboPd/4yk/HyGctlY0l3UU98WTrb+0dWZmaWVnoHmTAkW
	 7dbGBGF5v8pfZyq0MxPgEkTrx64kDmdETICKWm08o58kiK6Qm53PMkyGEdxI5I6Rv+aX1
	 YG9gn3mTkXk0h8Cd3BO9W+8rvfYBDAH5/nev9gVrKp3lUU4Yk9BC/xW8/1bnXSau59NBd
	 3OhENqpMQiIFtoPLsshmx1v7m9GgfqjDzPn4Pkllzmw0XNJhXSz8HaueU7LvtkB8PQJBB
	 yZxNTqjnnf4ZvtOsNlV3f841Z22DLaj4Fa2m90q0Mn/cOQQZl0mGR7FD+ZsM3KjGu2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798130427;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/lUzpH6X49Pe/4WOteGPhoz9auf+uEmNVG5H607FT9Q=;
	b=2QcOQ2qHMIL6ipUDFak4tYgQFmCH7ub6BmocMcYcwpafjdecvUu6rLBmX3SKtwqrZ2FT
	 Ppp3THAvZPb28A7AqMIt5TtngQkjOeG6+jQrt7uVo7dwN5E8Us0f5Fy4QzMoq3YgQTiVb
	 kl4Xn5Q6VDAHrvwXXhEi2o2aVmtvO/cL5nlTafTEQrA+zChdrATWBeGBoEvAL+WjjF2ta
	 v4UPCZXoqNpLcFJjJPgPTmEqDDuiVc+fTOFwp48K4xx2vSst9fJdyys7PbfMTcQvZU0+V
	 DvDQjzUb547cA3thj86dN17xYhCl8ceAubKmprsVmZbPWyqYwfdHCx0oyvbJ+MvvbpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ojyXduLL;
	arc=none smtp.remote-ip=91.218.175.7
Received: from out-7.mta0.migadu.com (out-7.mta0.migadu.com [91.218.175.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD7D3606A31A
	for <ntfs@lists.linux.dev>; Thu, 24 Dec 2026 16:40:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD7D3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ojyXduLL
X-Envelope-To: ntfs@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=9fmQ8rTbu1m6fa4ltGnnHZAtQdxrR1VW/BLVHzrHv6c=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798130424; v=1; x=1798735224;
 b=ojyXduLLmR+VROMQ39eZS1fjcQw8ch9+s1SOll0Us/zEdV94UILza6iElV/LGj15aikjR5EB
 lRdQZJt6/B2P70CbwiCVc2VcxXxHnt9t5+xOrFlr+o64VdRC82iYpFDUVacTQHRH0w2LfzCw+7d
 /NsJ14Frej5zm9N0ZTnXZ93A=
X-Envelope-To: ntfs@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id f7296e5add05e41e;
	Thu, 24 Dec 2026 16:40:24 +0000
X-Mizu-Trace-ID: f7296e5add05e41e
X-Migadu-Flow: FLOW_OUT
From: baolin.liu@linux.dev
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v5 02/10] ntfs: snapshot resident data for direct reads
Date: Fri, 25 Dec 2026 00:39:48 +0800
Message-ID: <20261224163956.715504-3-baolin.liu@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224163956.715504-1-baolin.liu@linux.dev>
References: <20261224163956.715504-1-baolin.liu@linux.dev>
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
index 5a1a51e1c7..1661494e6d 100644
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

