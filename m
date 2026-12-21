Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797847740;
	b=pktoHgbvXBbGb3SEb7dfPMIqD7F5dBGlS2aUO7hdhs991poMOiv8A/8nX7A+m19ru0V5
	 369kg2BTaobd2MlnledQ9J8EA2j8t/H+gc/lPR7KGR2+1OUrVb2D2rohhyR7q7ZvLy5KR
	 BfCpM7CG5DMjN7WOhuWrsQwA00DAddzEERloubrdXqFozhz7oKv1TUsjdv9H31uKIgNLI
	 FB9k2aKUlBCe1rLHbovt6oCMG1ctYUG9xM+O3yDs6KwF4gjtRsImynd7YQuN5dmK9Pw8h
	 F/D5FC9ygb2m2kl3dGwgGuiNv2YW26DNah+eDL8Js+WThQnkb6dYYC039o/OeZ3cRGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847740;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oKiol0uwTtRPrCGRF2Fesmm1TXif5w53aeVwiZbITQU=;
	b=Xnm7znmH+BsQc0Iv1YTkkhfmR4/+hzCE3JHP0Yn0Iok5EP4dFGbsM0/9GBDcZdfyQ6cW
	 0jMRTqX/jk7remoASKKT6zXfABKF1U8DneLRI1GoTnxJOmqMlQSmiaSCWwMdRV6ax3FZR
	 jj1/uj7bImGhtYqtbF0HOTcHaauhmQeVStJFOTez39mI2rHM4QyaeiuepnNjhMWnPIT4u
	 Q06Lg/J4QwVkfIZUggu03DzWnioQ1L9SujmthFISgcYxP695DOUXncdGp3QBerNx0W+8G
	 wpcl8CcLp54lDb1VWmj9x+nHzTAOkHXy5ry24OFK3WuTNlQpMmFkGnP9Y/bPnpJD+bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=KrGCi21b;
	arc=none smtp.remote-ip=91.218.175.163
Received: from mta0.migadu.com (out-163.mta0.migadu.com [91.218.175.163])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12F43606A33B
	for <ntfs@lists.linux.dev>; Mon, 21 Dec 2026 10:08:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12F43606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=KrGCi21b
X-Envelope-To: ntfs@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=nUvJ1uGN9FfXiNV8BRG1bopKw909DN2/5w7sxfB6Srg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797847735; v=1; x=1798452535;
 b=KrGCi21bgMQzzdcT+H9p129UB0HPrPcMJj8q/Qr5cE2y10OvpYkld4u6HURWPZSjoUeBE0bD
 lFqXsXNZ4jjFiJot5jx8+7vd8D+wGXH2R975IZ6SsiRkhL0WMU3U+M9/RzBzN0iBG2Q2xDxEisp
 zp6TzOdUEeEzornwQHDECPp0=
X-Envelope-To: ntfs@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 2e5840bb1edda82a;
	Mon, 21 Dec 2026 10:08:55 +0000
X-Mizu-Trace-ID: 2e5840bb1edda82a
X-Migadu-Flow: FLOW_OUT
From: baolin.liu@linux.dev
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v3 09/10] ntfs: invalidate the page cache before fallocate changes the extents
Date: Mon, 21 Dec 2026 18:06:53 +0800
Message-ID: <20261221100654.1774911-10-baolin.liu@linux.dev>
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

Punch hole, collapse range and insert range write the file back and
call truncate_pagecache() from the start offset before they change the
extents.  The inode lock and the invalidate lock stop new buffered
writes and faults, but the holder of a GUP write pin, for example an
O_DIRECT read into a shared writable mapping, takes neither of them and
can dirty a folio again after the writeback.

With order-0 folios such a folio is dropped, because the start offset is
always page-aligned.  A large folio can straddle it.  truncate_pagecache()
cannot split a pinned folio, so it zeroes the folio from the offset on,
keeps it dirty and reports nothing.  The extents are changed anyway, and
writeback then writes the zeroed folio over intact or shifted data.

Invalidate the range instead, as xfs does since commit a38c5aadc06a
("xfs: don't change the block map under a dirty folio").  Invalidation
removes whole folios without changing their data and returns -EBUSY
when a dirty folio has to stay, so fallocate fails before anything on
disk changes.

Signed-off-by: Baolin Liu <liubaolin@kylinos.cn>
---
 fs/ntfs/file.c | 27 ++++++++++++++++++++++++---
 1 file changed, 24 insertions(+), 3 deletions(-)

diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index 40ad460148..a64b3515a4 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -1507,6 +1507,21 @@ static int ntfs_allocate_range(struct ntfs_inode *ni, int mode, loff_t offset,
 	return err;
 }
 
+/*
+ * Drop the page cache from @offset on before the extents of @vi change.
+ * The caller holds the inode lock and the invalidate lock and has written
+ * the range back, but a GUP pin holder can dirty a folio again with neither
+ * of them.  truncate_pagecache() keeps a dirty large folio that straddles
+ * @offset, zeroed from @offset on, and reports nothing; writeback would then
+ * write it over the changed extents.  Invalidation removes whole folios,
+ * changes no data and fails with -EBUSY when a dirty folio has to stay.
+ */
+static int ntfs_invalidate_pagecache(struct inode *vi, loff_t offset)
+{
+	return invalidate_inode_pages2_range(vi->i_mapping, offset >> PAGE_SHIFT,
+					     -1);
+}
+
 static int ntfs_punch_hole(struct ntfs_inode *ni, int mode, loff_t offset,
 		loff_t len)
 {
@@ -1536,7 +1551,9 @@ static int ntfs_punch_hole(struct ntfs_inode *ni, int mode, loff_t offset,
 	err = filemap_write_and_wait_range(vi->i_mapping, offset_down, LLONG_MAX);
 	if (err)
 		goto out;
-	truncate_pagecache(vi, offset_down);
+	err = ntfs_invalidate_pagecache(vi, offset_down);
+	if (err)
+		goto out;
 
 	start_vcn = ntfs_bytes_to_cluster(vol, offset);
 	end_vcn = ntfs_bytes_to_cluster(vol, end_offset - 1) + 1;
@@ -1617,7 +1634,9 @@ static int ntfs_collapse_range(struct ntfs_inode *ni, loff_t offset, loff_t len)
 	if (err)
 		goto out;
 
-	truncate_pagecache(vi, offset_down);
+	err = ntfs_invalidate_pagecache(vi, offset_down);
+	if (err)
+		goto out;
 
 	mutex_lock_nested(&mrec_ni->mrec_lock, NTFS_INODE_MUTEX_NORMAL);
 	err = ntfs_non_resident_attr_collapse_range(ni, start_vcn,
@@ -1674,7 +1693,9 @@ static int ntfs_insert_range(struct ntfs_inode *ni, loff_t offset, loff_t len)
 	if (err)
 		goto out;
 
-	truncate_pagecache(vi, offset_down);
+	err = ntfs_invalidate_pagecache(vi, offset_down);
+	if (err)
+		goto out;
 
 	mutex_lock_nested(&mrec_ni->mrec_lock, NTFS_INODE_MUTEX_NORMAL);
 	err = ntfs_non_resident_attr_insert_range(ni, start_vcn,
-- 
2.53.0

