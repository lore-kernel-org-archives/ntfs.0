Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.236
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798895750;
	b=hJ3DaVf1xUwtkQMqw67uvpFrOKdo5T6VhrYrj3fFtu+/02nNOVMoI0bO40oymQlju3FB
	 CailZrh9xAyJ1iksN1+rxb2Lcldogofu2fDoLe25cq/9sdT7bwKE2Cj5OD1SUsNFbm/pn
	 E3+G12rOPyLoCwzLzuZfQ+CMBwUW4mGeLdHCEwZdHstiVGJQRgaN6l4z26yiuiW8TgZbv
	 RaaZrExktJG6aMrFhEtQ3bZo6PVO/HHYmxr8vucpE27pvSvjzoLru7f4UWL/jFq43KerZ
	 V1dCQi4RhMDfXIbNz85gKpBszN+yfp4McYgcAhBAbC1psI96yzAigUMVwPdl/g2sZLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798895750;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ndpery4zQQsJjt8AmkS3Rjuxam+lB/8JPpc2PTBUtY4=;
	b=WyPwvEa3C/n5SCRB+lyinTM0ciK6Fn7qOHNcNHWAVr1UKNqF5Z+IHOOV12FdrK1tC4mu
	 PfFEq2WLjrxam1oNDkESoNf7c0cKWY4swoE69B4hVwOxGKCFXwrSXaNtoiDwL3vv9DOTV
	 uHVEBsKqVePpYpqjYql6p1VjPpW6h/evKiFw0zIlI2Qv5cN2H0X9S4uIc6bXYNCqAQ32U
	 nTXYpqZOIktu541C9BmUAuMXz3D3+KJ9mTvGCz7tiOK86C+t7BQzM1dk7sqRQxehm/J8e
	 34frZ5UJE1yHU07LXgkA9VoyDhhBqzhcrVXJcnn/jecCwdpjomjJYGzxM718OW0PLtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=EgC2oaef;
	arc=none smtp.remote-ip=95.215.58.236
Received: from out-236.mta1.migadu.com (out-236.mta1.migadu.com [95.215.58.236])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C824A606A31F
	for <ntfs@lists.linux.dev>; Sat,  2 Jan 2027 13:15:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C824A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=EgC2oaef
X-Envelope-To: ntfs@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=QI2gUFdHwtv240RwKCOQt7Gs1h7ZDFnbYZZaf3ZZ6XE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798895746; v=1; x=1799500546;
 b=EgC2oaefK4s68dg0Nga7uyuGfjnRT3BNoeEQcFoBliQ+CeWUuFzERgna8vxG6TXYc/xAqnu6
 C2J1awdXBIlSEHR4USO5ET0H+G/r1U2wvShF7kLu/eYjOMpmlw8DvolNHnOZIBGjZXNff2v8D2C
 dsnOY+Wcf2r65sh0cJIp88hM=
X-Envelope-To: ntfs@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 1183d24fb9361806;
	Sat, 02 Jan 2027 13:15:46 +0000
X-Mizu-Trace-ID: 1183d24fb9361806
X-Migadu-Flow: FLOW_OUT
From: baolin.liu@linux.dev
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v7 8/9] ntfs: invalidate the page cache before fallocate changes the extents
Date: Sat,  2 Jan 2027 21:13:49 +0800
Message-ID: <20270102131350.4075350-9-baolin.liu@linux.dev>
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

fallocate() writes the file back and calls truncate_pagecache() from the
start offset before changing the extents. A folio that a GUP pin holder
has dirtied again after the writeback is not dropped when it straddles
the start offset, which only a large folio can. truncate_pagecache()
cannot split a pinned folio: it zeroes it from the offset on and leaves
it dirty, and the next writeback stores the zeros over intact or
shifted data.

Invalidate the range instead, as xfs does since commit a38c5aadc06a
("xfs: don't change the block map under a dirty folio"). Invalidation
fails with -EBUSY while a dirty folio has to stay, so fallocate fails
before anything on disk changes. Punch hole invalidates up to the end
of the hole, collapse and insert range up to the end of the file. The
two fail with -EOPNOTSUPP on a resident attribute, and a punch hole on
one keeps truncate_pagecache().

Signed-off-by: Baolin Liu <liubaolin@kylinos.cn>
---
 fs/ntfs/file.c | 74 ++++++++++++++++++++++++++++++++++++++++++++++----
 1 file changed, 68 insertions(+), 6 deletions(-)

diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index f7cb7fc846..0a6f70e335 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -1595,6 +1595,9 @@ static int ntfs_check_fallocate(struct ntfs_inode *ni, int mode, loff_t offset,
 	case FALLOC_FL_INSERT_RANGE:
 		if (((offset | len) & vol->cluster_size_mask) || offset >= size)
 			return -EINVAL;
+		/* A resident attribute has no extents to shift. */
+		if (!NInoNonResident(ni))
+			return -EOPNOTSUPP;
 		if (mode & FALLOC_FL_COLLAPSE_RANGE)
 			return 0;
 		if (check_add_overflow(size, len, &size))
@@ -1623,6 +1626,25 @@ static int ntfs_allocate_range(struct ntfs_inode *ni, int mode, loff_t offset,
 	return err;
 }
 
+/*
+ * Drop the page cache over [@offset, @end) before the extents of @vi change;
+ * @end is LLONG_MAX for the rest of the file.  The caller holds the inode
+ * lock and the invalidate lock and has written the range back, but a GUP pin
+ * holder can dirty a folio again with neither of them.  truncate_pagecache()
+ * keeps a dirty large folio that straddles @offset, zeroed from @offset on,
+ * and reports nothing; writeback would then write it over the changed
+ * extents.  Invalidation removes whole folios, changes no data and fails
+ * with -EBUSY when a dirty folio has to stay.
+ */
+static int ntfs_invalidate_pagecache(struct inode *vi, loff_t offset,
+				     loff_t end)
+{
+	pgoff_t last = end == LLONG_MAX ? (pgoff_t)-1 : (end - 1) >> PAGE_SHIFT;
+
+	return invalidate_inode_pages2_range(vi->i_mapping, offset >> PAGE_SHIFT,
+					     last);
+}
+
 static int ntfs_punch_hole(struct ntfs_inode *ni, int mode, loff_t offset,
 		loff_t len)
 {
@@ -1644,10 +1666,34 @@ static int ntfs_punch_hole(struct ntfs_inode *ni, int mode, loff_t offset,
 	else
 		end_offset = offset + len;
 
-	err = filemap_write_and_wait_range(vi->i_mapping, offset_down, LLONG_MAX);
-	if (err)
-		goto out;
-	truncate_pagecache(vi, offset_down);
+	if (NInoNonResident(ni)) {
+		/*
+		 * Only the extents up to @end_offset change.  Leave the
+		 * folios past them alone: a GUP pin holder may have dirtied
+		 * one of them again, and failing with -EBUSY on its account
+		 * would be spurious.  A file can end in the last page, where
+		 * the round-up would overflow.
+		 */
+		loff_t end = end_offset > LLONG_MAX - (loff_t)(PAGE_SIZE - 1) ?
+			     LLONG_MAX : round_up(end_offset, PAGE_SIZE);
+
+		err = filemap_write_and_wait_range(vi->i_mapping,
+						   offset_down, end - 1);
+		if (err)
+			goto out;
+		err = ntfs_invalidate_pagecache(vi, offset_down, end);
+		if (err)
+			goto out;
+	} else {
+		/*
+		 * No extent changes: iomap_zero_range() below writes the hole
+		 * through the page cache and the MFT record.  A folio dirtied
+		 * by a store through a mapping would stay dirty, as writeback
+		 * does not write resident attributes, so invalidation could
+		 * never succeed.  Drop the page cache instead.
+		 */
+		truncate_pagecache(vi, offset_down);
+	}
 
 	start_vcn = ntfs_bytes_to_cluster(vol, offset);
 	end_vcn = ntfs_bytes_to_cluster(vol, end_offset - 1) + 1;
@@ -1721,7 +1767,15 @@ static int ntfs_collapse_range(struct ntfs_inode *ni, loff_t offset, loff_t len)
 	if (err)
 		goto out;
 
-	truncate_pagecache(vi, offset_down);
+	/*
+	 * Everything from @offset_down on moves, so invalidate to the end of
+	 * the file rather than to the old end of file: with clusters
+	 * preallocated past it, @offset_down can lie beyond that, and a
+	 * folio that straddles it would be skipped.
+	 */
+	err = ntfs_invalidate_pagecache(vi, offset_down, LLONG_MAX);
+	if (err)
+		goto out;
 
 	mutex_lock_nested(&mrec_ni->mrec_lock, NTFS_INODE_MUTEX_NORMAL);
 	err = ntfs_non_resident_attr_collapse_range(ni, start_vcn,
@@ -1756,7 +1810,15 @@ static int ntfs_insert_range(struct ntfs_inode *ni, loff_t offset, loff_t len)
 	if (err)
 		goto out;
 
-	truncate_pagecache(vi, offset_down);
+	/*
+	 * Everything from @offset_down on moves and the file grows, so
+	 * invalidate to the end of the file rather than to the old end of
+	 * file: with clusters preallocated past it, @offset_down can lie
+	 * beyond that, and a folio that straddles it would be skipped.
+	 */
+	err = ntfs_invalidate_pagecache(vi, offset_down, LLONG_MAX);
+	if (err)
+		goto out;
 
 	mutex_lock_nested(&mrec_ni->mrec_lock, NTFS_INODE_MUTEX_NORMAL);
 	err = ntfs_non_resident_attr_insert_range(ni, start_vcn,
-- 
2.53.0

