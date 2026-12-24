Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798130543;
	b=luD6Os7jFLZROEt8MMbhhE+IvghBycCLYmRQ/g90D5Ji1jUXh0E5tTFqG7k/dYxLqcV0
	 3VAUzIkga2pDnvljKjlLk2kHoINm0lxKKL7aZhpfk/Tj4nEHOje/Aaxt7ROCtnQ/YELFd
	 OCrhkTRv1iU7PEmPvApbUczLITrqSOYKxuUhAh9TgEuiOlhaYKVxcVEOjRd73jlRuIArE
	 y9MnMK5pTohDEpI+oqigg13T4OLvnbIOUJB0qAUXYkJlxvWjI1gZ0ssyI7BpBNYkjMSoh
	 TT69YHQkuMYgOoIkxvWAsgfub/NjTljiAzAWYorfnUHQ1BXkPgSZS/1gKsngUCQ9Vww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798130543;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Cun0kPKnLVljEXDJREkvZpQHJGk9jo/sh96zPe0ASpg=;
	b=g414mdHe7djMohIn1wLifoYd3xR4wH6ttQp/AsUMwejd3J1Gf0/+zaAnazpKMq+FZ+fG
	 Wwci2s4V/CsArFMrQBLacoxb2Y36Ulu6uAehxM0+ydf8pYP5o08X2DkMXuONQDbqiLp59
	 DkZNZkOVcsGIaPz6/sV7h/uZVs1O44nsTZPwz5qRCWzAkW6JmL9AI8zxPsraOTPVfF68r
	 JWUJzhgO5A2cdhl0aAA1S2jm6kGiB4F/hYjlfydtq4miRF2Xk+HlhghU/kgRa9ikphuzJ
	 aBa8ZtsBHRgmcwfCyaH5cGbyQyPmqGPh1/y+Flr33d0AMkFrd0bGAd6v3Dme5TS923g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="NZ6auI/v";
	arc=none smtp.remote-ip=91.218.175.41
Received: from out-41.mta0.migadu.com (out-41.mta0.migadu.com [91.218.175.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67C55606A31F
	for <ntfs@lists.linux.dev>; Thu, 24 Dec 2026 16:42:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67C55606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=NZ6auI/v
X-Envelope-To: ntfs@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=SCvb3ecjR2awIZukB18Dk9E6a79BabHJKMkjmN7dx9E=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798130540; v=1; x=1798735340;
 b=NZ6auI/vbn+be8Q/28UviJwB7v5K7Kosv5zmZq197eC7oGZs4Xzr1TkO8SUUmOVRcvPdZxAl
 APyRqJ4YD32fNLvRzvOUT8pBKW99kDMEs8dxotkTNfauw0PNUQqsM3Jdbj9GnJzsRV6jL6NMsVZ
 OJ8bB+up8f4F5ZoPY1bpTZew=
X-Envelope-To: ntfs@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id bae176442ac10b05;
	Thu, 24 Dec 2026 16:42:20 +0000
X-Mizu-Trace-ID: bae176442ac10b05
X-Migadu-Flow: FLOW_OUT
From: baolin.liu@linux.dev
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v5 09/10] ntfs: invalidate the page cache before fallocate changes the extents
Date: Fri, 25 Dec 2026 00:39:55 +0800
Message-ID: <20261224163956.715504-10-baolin.liu@linux.dev>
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
disk changes.  ntfs_punch_hole() invalidates only up to the end of the
hole, and a resident attribute, whose folio a store through a shared
mapping leaves dirty for good, keeps truncate_pagecache().  Collapse and
insert range invalidate to the end of the file and fail with -EOPNOTSUPP
on a resident attribute, which has no extents to shift.

Signed-off-by: Baolin Liu <liubaolin@kylinos.cn>
---
 fs/ntfs/file.c | 81 ++++++++++++++++++++++++++++++++++++++++++++++----
 1 file changed, 75 insertions(+), 6 deletions(-)

diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index e1b077d320..6993fa1e3f 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -1532,6 +1532,25 @@ static int ntfs_allocate_range(struct ntfs_inode *ni, int mode, loff_t offset,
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
@@ -1558,10 +1577,32 @@ static int ntfs_punch_hole(struct ntfs_inode *ni, int mode, loff_t offset,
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
+		 * would be spurious.
+		 */
+		loff_t end = round_up(end_offset, PAGE_SIZE);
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
@@ -1620,6 +1661,12 @@ static int ntfs_collapse_range(struct ntfs_inode *ni, loff_t offset, loff_t len)
 	loff_t offset_down = round_down(offset,
 			max_t(unsigned long, vol->cluster_size, PAGE_SIZE));
 
+	/* Only a non-resident attribute has extents to collapse. */
+	if (!NInoNonResident(ni)) {
+		err = -EOPNOTSUPP;
+		goto out;
+	}
+
 	if ((offset & vol->cluster_size_mask) ||
 	    (len & vol->cluster_size_mask) ||
 	    offset >= ni->allocated_size) {
@@ -1642,7 +1689,15 @@ static int ntfs_collapse_range(struct ntfs_inode *ni, loff_t offset, loff_t len)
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
@@ -1672,6 +1727,12 @@ static int ntfs_insert_range(struct ntfs_inode *ni, loff_t offset, loff_t len)
 		goto out;
 	}
 
+	/* Only a non-resident attribute has extents to shift. */
+	if (!NInoNonResident(ni)) {
+		err = -EOPNOTSUPP;
+		goto out;
+	}
+
 	if ((offset & vol->cluster_size_mask) ||
 	    (len & vol->cluster_size_mask) ||
 	     offset >= ni->allocated_size) {
@@ -1699,7 +1760,15 @@ static int ntfs_insert_range(struct ntfs_inode *ni, loff_t offset, loff_t len)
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

