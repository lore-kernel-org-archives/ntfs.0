Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.237
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798010163;
	b=H3iuypARHFLfU25qC4nnpc7Z5/AOamXIMpS8uyKEWdYt4nSdBuj7fAR2WPz9jjEQ5Lcu
	 nd8WP4yBoqQLPMxXnhyrdkJ+AG4hIFWWS2+nye7XH5D93x2mOSmDR7mLRNxUG9OLwM2bh
	 H+7ZpPrnXt1dnq3sFTczcEuXA6GFSA8u225zlL7Dfn9guI9xeh/UuL+MUF1VMH1ChMBE8
	 1KEQEdDzYOslsAsBLN0E784ehO7SpQcJ2HJz7rnXkFA5w6kN0Z2kmHmh/9bxNkHk1/I8G
	 aukHQOUvv6wGV8/ipvGp738pu9nibqypEWPM7bOMNQiwovRsxG0OTnT2Fj444oLnNzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798010163;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gBSaPS2T33Y13XyM6d/8p7vLeF4A8YSzdJZMRKwnKpQ=;
	b=F1f1SokVynzkbNfGobNwMR3cMuxrwSMmdx0UpLLDtK84EpeQ1flM57+aLo8IxDaR7hkz
	 qD+2CVJZO4h2kFfBuv8crD47foieDz+QFWNzmsJRDhKpF24JpCn4cw6vzafhTULqz5W4B
	 5NVllS2c+lbCPRXHqNsO/JGzCIoUi+2IIEAVS8byW1SycjMNu6N/9WYtl/vknvdSdhx+H
	 GPEHH4Ba2Hkl1LZkeuZ/dtia6quEkKYS8P+E/KfiPMy4csWyV85gQHvmcrwL5aGITdkGp
	 kiIDQGCm6vvZjc7ZDkXWrxN7Nm4Ixujl6uNeazd1SnfvKOitJSN30zKcL2S1oNsxnbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DrK28wYv;
	arc=none smtp.remote-ip=95.215.58.237
Received: from mta1.migadu.com (out-237.mta1.migadu.com [95.215.58.237])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A531B606A31A
	for <ntfs@lists.linux.dev>; Wed, 23 Dec 2026 07:16:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A531B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DrK28wYv
X-Envelope-To: ntfs@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=PdOXsmLCOP8bwOUAcGVQ3EcW0fL4Zedisa0HwX77HPc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798010160; v=1; x=1798614960;
 b=DrK28wYvQxfZVsOsuv8Mzk7IjlKlbOa8AGyp8lwZUsxnlCIF25oLG7U0ZJCWMuN+MBvm+XbY
 whqXSTHC1skdXUYpjWw3cEKOAg2c/zYSQRAmWQ9faQdiTqAB8zXLOdAULlhGcxWhOWJ1Eaf9NuA
 dlSgm/QxwqKmG0JajwTruB9s=
X-Envelope-To: ntfs@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id c82559c85bce1b70;
	Wed, 23 Dec 2026 07:16:00 +0000
X-Mizu-Trace-ID: c82559c85bce1b70
X-Migadu-Flow: FLOW_OUT
From: baolin.liu@linux.dev
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v4 09/10] ntfs: invalidate the page cache before fallocate changes the extents
Date: Wed, 23 Dec 2026 15:14:23 +0800
Message-ID: <20261223071424.2567274-10-baolin.liu@linux.dev>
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
mapping leaves dirty for good, keeps truncate_pagecache().

Signed-off-by: Baolin Liu <liubaolin@kylinos.cn>
---
 fs/ntfs/file.c | 56 ++++++++++++++++++++++++++++++++++++++++++++------
 1 file changed, 50 insertions(+), 6 deletions(-)

diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index 40ad460148..90cf8ffb45 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -1507,6 +1507,22 @@ static int ntfs_allocate_range(struct ntfs_inode *ni, int mode, loff_t offset,
 	return err;
 }
 
+/*
+ * Drop the page cache over [@offset, @end) before the extents of @vi change.
+ * The caller holds the inode lock and the invalidate lock and has written
+ * the range back, but a GUP pin holder can dirty a folio again with neither
+ * of them.  truncate_pagecache() keeps a dirty large folio that straddles
+ * @offset, zeroed from @offset on, and reports nothing; writeback would then
+ * write it over the changed extents.  Invalidation removes whole folios,
+ * changes no data and fails with -EBUSY when a dirty folio has to stay.
+ */
+static int ntfs_invalidate_pagecache(struct inode *vi, loff_t offset,
+				     loff_t end)
+{
+	return invalidate_inode_pages2_range(vi->i_mapping, offset >> PAGE_SHIFT,
+					     (end - 1) >> PAGE_SHIFT);
+}
+
 static int ntfs_punch_hole(struct ntfs_inode *ni, int mode, loff_t offset,
 		loff_t len)
 {
@@ -1533,10 +1549,32 @@ static int ntfs_punch_hole(struct ntfs_inode *ni, int mode, loff_t offset,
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
@@ -1617,7 +1655,10 @@ static int ntfs_collapse_range(struct ntfs_inode *ni, loff_t offset, loff_t len)
 	if (err)
 		goto out;
 
-	truncate_pagecache(vi, offset_down);
+	err = ntfs_invalidate_pagecache(vi, offset_down,
+					round_up(old_size, PAGE_SIZE));
+	if (err)
+		goto out;
 
 	mutex_lock_nested(&mrec_ni->mrec_lock, NTFS_INODE_MUTEX_NORMAL);
 	err = ntfs_non_resident_attr_collapse_range(ni, start_vcn,
@@ -1674,7 +1715,10 @@ static int ntfs_insert_range(struct ntfs_inode *ni, loff_t offset, loff_t len)
 	if (err)
 		goto out;
 
-	truncate_pagecache(vi, offset_down);
+	err = ntfs_invalidate_pagecache(vi, offset_down,
+					round_up(old_size, PAGE_SIZE));
+	if (err)
+		goto out;
 
 	mutex_lock_nested(&mrec_ni->mrec_lock, NTFS_INODE_MUTEX_NORMAL);
 	err = ntfs_non_resident_attr_insert_range(ni, start_vcn,
-- 
2.53.0

