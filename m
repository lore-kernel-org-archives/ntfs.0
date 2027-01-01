Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.205
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798799688;
	b=x0U5e8H0m6LJn9OCTd79qmnH4XA+Js/mu8y55/W9CqGB8KDZctjiA8EPCfGYU1lLKtPF
	 rt8Ia34BE5u1dY8eWZ5Jh8DiGlKuva0lbsHgpW6cKSQ1CJAVeSESuuiwMGzth7lY1Zq3a
	 oM3qgKm2eH5hX1Pz1t4lc87KJziYZzRVrsWXXx+nF2g59j3fWglzkPIo/6sl3NSTNbinR
	 INBjnBuNq5yQpzJpBk8RKU0W8XHSg2hf728VZotGEbFEx8fxfN1tFBvJY3OZxI14HJbVJ
	 y0NWaVvc3ejZQFPPx0crVrqP+V7w7AxhRSnKbMF8bmchS2dIvYMCAXNWLu767zEbUew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798799688;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7Y8yrnnZjfaj+sZlddDYzOLB0SK8MH0lB560B0e2J+Q=;
	b=VFMkRkULEg1/EBIff0YNgAH6ho+plLMa03VXfT7Qi+EW8lnrbknO1xRavB8xuoHRgbQI
	 /j/s/KzWoIgTp/GyUV0i22H9SiYd3X4Bc/tPjs8CwDEr5mYkkaFZpPe4XKjnacGKHa2w1
	 E9pYuxNaxJ5WDsGQmsuendZiCZroxB1rNTPTT47FbcWLu9leGftkRSUF56iPZzghBzbWS
	 aRCqDo0LX8v+PXUCI+BpWP1jmPjbCmJuY4GoGpKtNgV6M1YdKi2njlBDyXL40SHjG6Shw
	 32kHyJhFieAhKUVt9PEWr/mbgBBT76IshFk/cUNuFi+SSYvmNclFCWUN3f0HLfzICUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=SCDiQ35w;
	arc=none smtp.remote-ip=95.215.58.205
Received: from out-205.mta1.migadu.com (out-205.mta1.migadu.com [95.215.58.205])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99D13606A683
	for <ntfs@lists.linux.dev>; Fri,  1 Jan 2027 10:34:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99D13606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=SCDiQ35w
X-Envelope-To: ntfs@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=3GQFtjk07sIoIoLajmQVmtEx5vnU2MITm9KSkfGo95A=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798799685; v=1; x=1799404485;
 b=SCDiQ35wo+HYJqABkFSnntxPs/Uvy8Rf1bLovwsYU4sfIjTUHYgvL1v//M8mGg/d58eOGdpp
 zvQuJCCe6ImfV8IGs5CDqbQhPixxhfWRF2IYm+8nTeO904SQyT7CRVRZRr+eFvS+NIlJU7ui3Sy
 5iK8ErgBCmuRujdmpc6zOvv0=
X-Envelope-To: ntfs@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 58e9a9ce2717d354;
	Fri, 01 Jan 2027 10:34:45 +0000
X-Mizu-Trace-ID: 58e9a9ce2717d354
X-Migadu-Flow: FLOW_OUT
From: baolin.liu@linux.dev
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v6 02/10] ntfs: snapshot resident data for direct reads
Date: Fri,  1 Jan 2027 18:34:19 +0800
Message-ID: <20270101103427.3388463-3-baolin.liu@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270101103427.3388463-1-baolin.liu@linux.dev>
References: <20270101103427.3388463-1-baolin.liu@linux.dev>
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

A direct read of a resident attribute copies to userspace while holding
mrec_lock. If the copy faults on user memory, mmap_lock is taken with
mrec_lock held, the reverse of the mmap_lock -> invalidate_lock ->
mrec_lock order of mmap and attribute operations. generic/075 followed
by generic/210 or generic/418 triggers the lockdep splat.

Copy the data into a temporary buffer while holding the lock, and drop
the lock before handing the mapping to iomap. The end callback frees the
buffer, also when the copy to userspace fails or is short. Buffered
reads keep their current locking.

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

