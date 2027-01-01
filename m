Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798799785;
	b=Icag5/wO6ddL6hOzRY6eq/h6PneTJx5tUkEShp7/5QZKjzWzt9rlpUTnbAUudc43m/7Y
	 rVBJNHd52lqCcdh8u8MK2O29xulwiLbbT6TQ2VRosHTeIwl0BB+0fakPZkEmFZuT6Kd4S
	 dz8EAHQsArAbrLN+SduodUKjbHO5RTdoUbhx5jY1/Eu0ZzV1ot+ZDRVrau/rlmEqADuzF
	 s/gaMJtl5uKV8wDYF9Vum0rFh9QRakM3A9ax+AFdOcscgUsn+YRM0KPikzdcXFzZRXfS9
	 1amueU0Zxp0qT1M14Qu7Uo3Q7M2EEqQEmFGa2c7ztY6tG2G1UxkR+5KmA7B24kycxaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798799785;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xS1t2VJLPk+2wYiPXESniEOjo+OYXV5Jv7npXM92rvw=;
	b=2pv2vditQwvmXLPWvtEfXxexlGpSHwnhkBzdmY2UtSNs3wuUqRFNLVOpaHHKFGRWeShK
	 rvonXLC+3xqnkBXXCkFfzDS7encgDHrYN3Q7ZNOK+t51JrNnXvhjg/ed/49ZlUEsLSOVM
	 8sp2rasjqFsUj92qyLU20LImCcgGGAGd086vvC5VGLC0j0BCBL5tZ9o4JyvXwy1xhs/xY
	 yzvoS1XVka4WvI59StHjKJvjXHWOS0NUHmyNSY41zIPOhJecmpc6CaKj/+IC406LLfciX
	 q47+SJJ6Rsb/sLGq7evmGBDurW8tfKF7/kcGG4DleEkC7jzaOGr9jlGb73Lcef+UkMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fxrF8s99;
	arc=none smtp.remote-ip=91.218.175.41
Received: from out-41.mta0.migadu.com (out-41.mta0.migadu.com [91.218.175.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C96F606A31F
	for <ntfs@lists.linux.dev>; Fri,  1 Jan 2027 10:36:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C96F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fxrF8s99
X-Envelope-To: ntfs@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=gf7RlcyzQ6Uia/SvHPtHYhbswavnl5Q8bRigg36MUo4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798799782; v=1; x=1799404582;
 b=fxrF8s99m7hARFktShQD6YSreLtod4rTki6ALXp3dq+tKKFtYuCs007CJ/RnIuo+VbzZr3xZ
 EDyqUyTBDrR7pcpCYEGf7JjtccF/ZwfQX0lJvboO3Xk5uEK6XRZDXX145GfB8qXNog5uTXq5qep
 eYwEG4hZISJykXzFdwXsM/Lw=
X-Envelope-To: ntfs@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 3e9d6e2da0bf43c6;
	Fri, 01 Jan 2027 10:36:22 +0000
X-Mizu-Trace-ID: 3e9d6e2da0bf43c6
X-Migadu-Flow: FLOW_OUT
From: baolin.liu@linux.dev
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v6 09/10] ntfs: invalidate the page cache before fallocate changes the extents
Date: Fri,  1 Jan 2027 18:34:26 +0800
Message-ID: <20270101103427.3388463-10-baolin.liu@linux.dev>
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
 fs/ntfs/file.c | 83 ++++++++++++++++++++++++++++++++++++++++++++++----
 1 file changed, 77 insertions(+), 6 deletions(-)

diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index 8d9ab35ed4..2df7efdf54 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -1618,6 +1618,25 @@ static int ntfs_allocate_range(struct ntfs_inode *ni, int mode, loff_t offset,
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
@@ -1639,10 +1658,34 @@ static int ntfs_punch_hole(struct ntfs_inode *ni, int mode, loff_t offset,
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
@@ -1701,6 +1744,12 @@ static int ntfs_collapse_range(struct ntfs_inode *ni, loff_t offset, loff_t len)
 	loff_t offset_down = round_down(offset,
 			max_t(unsigned long, vol->cluster_size, PAGE_SIZE));
 
+	/* Only a non-resident attribute has extents to collapse. */
+	if (!NInoNonResident(ni)) {
+		err = -EOPNOTSUPP;
+		goto out;
+	}
+
 	old_size = i_size_read(vi);
 	start_vcn = ntfs_bytes_to_cluster(vol, offset);
 	end_vcn = ntfs_bytes_to_cluster(vol, offset + len - 1) + 1;
@@ -1716,7 +1765,15 @@ static int ntfs_collapse_range(struct ntfs_inode *ni, loff_t offset, loff_t len)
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
@@ -1741,6 +1798,12 @@ static int ntfs_insert_range(struct ntfs_inode *ni, loff_t offset, loff_t len)
 	s64 start_vcn, end_vcn;
 	int err;
 
+	/* Only a non-resident attribute has extents to shift. */
+	if (!NInoNonResident(ni)) {
+		err = -EOPNOTSUPP;
+		goto out;
+	}
+
 	old_size = i_size_read(vi);
 	start_vcn = ntfs_bytes_to_cluster(vol, offset);
 	end_vcn = ntfs_bytes_to_cluster(vol, end_offset - 1) + 1;
@@ -1751,7 +1814,15 @@ static int ntfs_insert_range(struct ntfs_inode *ni, loff_t offset, loff_t len)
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

