Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798895654;
	b=Mq8QKrBCeZ0egSDbMRO5SBrdINRz7p0x7O4TZQBbddI4W7kTdaKsbnJY/gB9nbPk2qw6
	 K1M/y+OAcltQymywVYZU7KAVOKaEtnXPPjT8BtGFerJI1jAT8SkfUG8AzWethsDT/ykuB
	 EqV8NKGrtBwnNlZtQsAzoRcM8MTNBfbLjACSEimtr88u8cYWpX3opXSOSuSD/5knCvkCK
	 +lh8FHAg+CB55UvN7bssWbO4V1kVzPZgK5sf+YoFP2sDbsHmaPbKKy7HncOYkOfYfATwt
	 f/FwbMUIvftMAIAhjGM2eY6P9t5UU0/Uve0EL093UAgT8YCSX4QhaX3WRT9pQDjU47Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798895654;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7Y8yrnnZjfaj+sZlddDYzOLB0SK8MH0lB560B0e2J+Q=;
	b=N+PZ0xURFXgVwVNy4a5XCmU5ojsJU+fZ5So3gO21r0gFSXfuDB0HbJWQTcImW2KWX+rj
	 z4O1WuyunHV/wZ6WYnB6ZUUNsEgjOvuZTN4ugeoUcSyitJZ2m9LCSK0eYnIAnMjiS+wjJ
	 tq4LCluuTlVXPWEN7dXEWAfpsczZGo0Wi+ftrxBF7z10W16HUcyBYPBcdZJ2Iq0cnjzzt
	 hJB0VOl0zXvgtZGSTr5+0crOGHMESR/hPo9Grov34+n+k0JdjZql4Jvls83LZHLqoT4qq
	 Xhovs6pbXy4SDUilnJ3BxgpntKAW4F5KYeMJAmIh8qfLvAaen+NKbeb0Cz5769AcJQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=lvAoQt9E;
	arc=none smtp.remote-ip=91.218.175.135
Received: from out-135.mta0.migadu.com (out-135.mta0.migadu.com [91.218.175.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CCF5606A31F
	for <ntfs@lists.linux.dev>; Sat,  2 Jan 2027 13:14:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CCF5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=lvAoQt9E
X-Envelope-To: ntfs@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=3GQFtjk07sIoIoLajmQVmtEx5vnU2MITm9KSkfGo95A=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798895651; v=1; x=1799500451;
 b=lvAoQt9E8cKpZGwDdS5Ux3Mo6rCmbl6SO7m3A/DaA/a+xEBazKWmMVztRTsnksyB4FYngjHV
 6CzfX21IFG9ta0y8N3MsVS7/lPyeQ0CN2AO/kAaaaSv3Zt9WtleERq6whFGAUmSwl1H4ZIa4AqD
 QxEb9wOmeMh5wpyz8ogATiPM=
X-Envelope-To: ntfs@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 18f87355e6191621;
	Sat, 02 Jan 2027 13:14:11 +0000
X-Mizu-Trace-ID: 18f87355e6191621
X-Migadu-Flow: FLOW_OUT
From: baolin.liu@linux.dev
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v7 1/9] ntfs: snapshot resident data for direct reads
Date: Sat,  2 Jan 2027 21:13:42 +0800
Message-ID: <20270102131350.4075350-2-baolin.liu@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102131350.4075350-1-baolin.liu@linux.dev>
References: <20270102131350.4075350-1-baolin.liu@linux.dev>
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

