Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798010081;
	b=39sKFag/TduzNAULR6/JykY4zytmk8W+KY+8lADWlRXujbCaLPKfbS3JJ6EKCWX5pXTH
	 QjPxj2eaexwRm5WNyA309Mx5Mf2T/bMhrr9pfS+sG/7a+JgMQnDLNVzETW7cfiv71o79m
	 SFtttCmXgq0SdqFoEl+hw/r2EwxyiRdKpLRLtjQThM8YHEHNG9mbj8ChA3GB1GJKKWn1G
	 gnaC5hyyjKHnmnkwmeqH1tC2KpamS6vngms24TlHkI93kY08hyMEcq8yXY63TcqCyNK7A
	 xzuvVpnhzUqmE7xPMhn5Mai0yvbs/KK41Lu7eGfFsR2ffznSSl59Nfkje0YbJPtOJ1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798010081;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=h3Zv1zC1F0imeRaQgT7WquYI0xadFLA6pW0VkwJJg8Q=;
	b=zOz3HzUwTVhsw50V8Mn4XS0kLzVsM40JrguGv71TlLgmKKoC0KFq5QkAeU3eBBnGPsyw
	 xM1NdpcGIwv5x3fohyNtWBdx+m/BG0X75p/kJs0X8kMi+AWIhejRbJTpfmrRO9b3S2mJ5
	 3tnQcxEVD1Db35avIVwLggnRU/NOpodPqQlfxyTI2XW2IvpjImPwt4Rmi7+aynViapAK6
	 976qhrw5Szf0SniBeo1/NjY8UVMwbkJINUY7fslxT2RgCmZwNYYnD9yDFwCnN4jZgfukW
	 s664kSyDXi7XCZY4iJH/Xzoiw2Ariw88HJhshleGMgrOvyalKfIOagnZ9fI7T+o03lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xYKk3Ovl;
	arc=none smtp.remote-ip=91.218.175.153
Received: from mta0.migadu.com (out-153.mta0.migadu.com [91.218.175.153])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44B4D606A31A
	for <ntfs@lists.linux.dev>; Wed, 23 Dec 2026 07:14:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44B4D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xYKk3Ovl
X-Envelope-To: ntfs@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=c9Uda7S3Ue1PFh59kEqwKHpbdyGm4Hl5HJiPT+f3HYg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798010079; v=1; x=1798614879;
 b=xYKk3OvlyeI2ItZygaLBCvuBwD28aDEg0gt+XMZudq9z3FkIvPb7uZv3fL3RYXZRdS1Qbzwu
 4yRspjvXJQvsUML2sjk/91kRaY9Xbmu1+0zG2QDT4pey1aPR1IJ9v9va5pUrdOuD9Tb+MIo+Lku
 NdzFo7edv8BU3SVBCdkCXK2I=
X-Envelope-To: ntfs@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 8584b3f3a0f4a0f2;
	Wed, 23 Dec 2026 07:14:39 +0000
X-Mizu-Trace-ID: 8584b3f3a0f4a0f2
X-Migadu-Flow: FLOW_OUT
From: baolin.liu@linux.dev
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v4 02/10] ntfs: snapshot resident data for direct reads
Date: Wed, 23 Dec 2026 15:14:16 +0800
Message-ID: <20261223071424.2567274-3-baolin.liu@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261223071424.2567274-1-baolin.liu@linux.dev>
References: <20261223071424.2567274-1-baolin.liu@linux.dev>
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

