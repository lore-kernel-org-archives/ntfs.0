Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.183
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798010167;
	b=n5X6FEQVsC5mZXWS6ny+mQkB9IwLc9oIeEmIYNMit+SvGho4QntuR+yy+OYI8JyEG5ZJ
	 CZ+9aG1oJpJJAwo1HbYqKkrBz0j5duiLj6wjRpxSYG9PuRqnxG9wUcYOd148303dnJ3SX
	 whizpfS+aulCatBCCbYxZJdsL3h8ZPYYmSKVjdHUI4I2NBh0bFt9JrWphiMVcHLx47Zy/
	 VYo0bfUrM7hMskIZk2oRCDcrvdV/m88ZiFtvqNv0GqgUsOqbs3pZGixtgj7MXh77tW4mi
	 VaH5ff2eN46n9dEvtIDV/V7SsF5Shf7i/AQG10fjRyMMK2lbW0Cf5V/8QeMXGVmTOZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798010167;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Hu6QKDSw0GvipPyRnTO7xHdYkNjXbTBsSKNTdf7vdlI=;
	b=MfcIXwLqSbGwaT8cQiMkGWmrmwARCWzMEAN+iY2uR/CRIt9dqe1Xz9SmFmDj/FkdizbL
	 WBiRidaPxPaIEQecBJfAr/R4SBAtX1Q1ZpY+7QjEzWEC0ZgFktqccrU6ICNVAJi1/vMf/
	 dGsJdObEf106jEJycmptw1MjUPuwrjXKkNPYxoCTxdQJk7mkYBTl3gq1inpJBzdrrceZL
	 OQMpinBPXyKyajRxv2S/93bHgZWHc1rR4sgfXF2LSsxw2tlALRlPNNvrvid1aOVABFyXO
	 undIsomqqY1kFiexgJGgCSqfJg65B40Qx2QSxJO4c0+Tw2jY27pJKEXYQ7ZDPcgJgeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=GmHJ8q3O;
	arc=none smtp.remote-ip=91.218.175.183
Received: from mta0.migadu.com (out-183.mta0.migadu.com [91.218.175.183])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A252606A334
	for <ntfs@lists.linux.dev>; Wed, 23 Dec 2026 07:16:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A252606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=GmHJ8q3O
X-Envelope-To: ntfs@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=RE9mH6tMlB3jNrzq6ZH0n8JStR7bNSjd/P+mGpbohwg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798010164; v=1; x=1798614964;
 b=GmHJ8q3OMJZEuA4uxU85aloOPYKT+OophTABpidMRKhXhKdPEjaV1mxQnjhx49hmTFPipX+o
 jWKWa7XQuxwhkoHF9eQ43ai+yVzoMszdQfFhS7OHMDiTvI6u+rTcuQkZ6z3QsXsAaUtTVIO/7A+
 pFW4QH60LjOlVnQfjQVGNqsY=
X-Envelope-To: ntfs@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id b4dd65596c8ad3b6;
	Wed, 23 Dec 2026 07:16:03 +0000
X-Mizu-Trace-ID: b4dd65596c8ad3b6
X-Migadu-Flow: FLOW_OUT
From: baolin.liu@linux.dev
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v4 10/10] ntfs: enable large folios for ordinary files
Date: Wed, 23 Dec 2026 15:14:24 +0800
Message-ID: <20261223071424.2567274-11-baolin.liu@linux.dev>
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

Enable large page-cache folios for ordinary, unnamed regular-file data
streams. The iomap read, readahead, buffered-write and writeback paths
already support them. Keep the minimum order at zero for base-page
fallback.

At inode initialization, exclude metadata, the files below $Extend,
SYSTEM-marked files, directories, named/internal streams, MST-protected
data, encrypted files, and files already using native or WOF compression.
Newly created files, O_TMPFILE files and resident files that grow
nonresident use the same initialization path. The preceding compression
changes handle empty files that change compression state without changing
their folio policy.

Document the CONFIG_TRANSPARENT_HUGEPAGE dependency and retained-VMA
restrictions. No mount option or on-disk format change is needed.

ntfs_iomap_put_folio_non_resident() now zeroes only up to the last sector
of the write, not to the end of the folio: a buffered write reads only
those from the device, and ->read_folio() zeroes the rest past the
initialized size.  Zeroing to the end of a 2 MiB folio cost that per
small write.

Signed-off-by: Baolin Liu <liubaolin@kylinos.cn>
---
 Documentation/filesystems/ntfs.rst | 19 ++++++++++
 fs/ntfs/inode.c                    | 10 ++++++
 fs/ntfs/iomap.c                    | 57 +++++++++++++-----------------
 3 files changed, 53 insertions(+), 33 deletions(-)

diff --git a/Documentation/filesystems/ntfs.rst b/Documentation/filesystems/ntfs.rst
index fd324f59ee..d5cc9917a9 100644
--- a/Documentation/filesystems/ntfs.rst
+++ b/Documentation/filesystems/ntfs.rst
@@ -12,6 +12,7 @@ The Linux NTFS filesystem driver
    - Linux file attributes
    - Temporary files
    - Space accounting
+   - Large folios
    - Supported mount options
 
 
@@ -98,6 +99,24 @@ an allocation policy, not an on-disk allocation; it is independent of the
 placement preference controlled by ``mft_zone_multiplier``.
 
 
+Large folios
+============
+
+With ``CONFIG_TRANSPARENT_HUGEPAGE`` enabled, ordinary regular files support
+large page-cache folios through iomap. This includes newly created files,
+``O_TMPFILE`` files and resident files that grow into non-resident data.
+The minimum folio order remains zero; allocation may fall back to base pages.
+No mount option or on-disk format change is needed.
+
+System metadata, directories, named streams, encrypted files and files loaded
+with native or WOF compression retain their existing folio policy. Empty files
+can still switch native compression on or off through ``system.ntfs_attrib``
+or ``system.ntfs_attrib_be``. The mapping keeps its original folio order limits;
+the native compression paths also handle large folios encountered after a
+switch. Shared writable mappings created before enabling compression cannot
+write compressed data; such writes fault with ``SIGBUS``.
+
+
 Supported mount options
 =======================
 
diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
index 9ce6d028eb..a86bde5275 100644
--- a/fs/ntfs/inode.c
+++ b/fs/ntfs/inode.c
@@ -684,6 +684,8 @@ static struct lock_class_key ntfs_dir_inval_lock_key;
 
 void ntfs_set_vfs_operations(struct inode *inode, mode_t mode, dev_t dev)
 {
+	struct ntfs_inode *ni = NTFS_I(inode);
+
 	if (S_ISDIR(mode)) {
 		if (!NInoAttr(NTFS_I(inode))) {
 			inode->i_op = &ntfs_dir_inode_ops;
@@ -708,6 +710,14 @@ void ntfs_set_vfs_operations(struct inode *inode, mode_t mode, dev_t dev)
 		else
 			inode->i_mapping->a_ops = &ntfs_aops;
 	}
+
+	/* Enable large folios only for ordinary, uncompressed data streams. */
+	if (S_ISREG(mode) && ni->type == AT_DATA && !ni->name_len &&
+	    !NInoAttr(ni) && ni->mft_no >= FILE_first_user &&
+	    !NInoExtendSys(ni) && !(ni->flags & FILE_ATTR_SYSTEM) &&
+	    !NInoMstProtected(ni) && !NInoCompressed(ni) &&
+	    !NInoWofCompressed(ni) && !NInoEncrypted(ni))
+		mapping_set_large_folios(inode->i_mapping);
 }
 
 static bool ntfs_non_resident_sizes_inconsistent(struct inode *vi,
diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
index 8b4c7a66cc..3dd81dfd69 100644
--- a/fs/ntfs/iomap.c
+++ b/fs/ntfs/iomap.c
@@ -12,52 +12,43 @@
 #include "ntfs.h"
 #include "iomap.h"
 
+/*
+ * Zero what the copy may have brought in from the device past the
+ * initialized size.  iomap_write_begin() reads the sectors of the write,
+ * from round_down(@pos) to @end_up, into a folio that is not uptodate,
+ * through a completion that, unlike ntfs_iomap_read_end_io(), leaves the
+ * tail of the sector holding the initialized size as it is on disk.
+ * Nothing else of the folio was read for this write: what lies there was
+ * either brought in by ->read_folio(), which zeroes past the initialized
+ * size, or is not uptodate yet.  The zeroing therefore ends with @end_up;
+ * with large folios, zeroing to the end of the folio would be many times
+ * the size of a small write.
+ */
 static void ntfs_iomap_put_folio_non_resident(struct inode *inode, loff_t pos,
 					      unsigned int len, struct folio *folio)
 {
 	struct ntfs_inode *ni = NTFS_I(inode);
 	unsigned long sector_size = 1UL << inode->i_blkbits;
+	loff_t fpos = folio_pos(folio);
 	loff_t start_down, end_up, init;
+	size_t zero_end;
 
 	start_down = round_down(pos, sector_size);
 	end_up = (pos + len - 1) | (sector_size - 1);
 	init = ni->initialized_size;
+	zero_end = min_t(loff_t, folio_size(folio), end_up + 1 - fpos);
 
 	if (init >= start_down && init <= end_up) {
-		if (init < pos) {
-			loff_t offset = offset_in_folio(folio, pos + len);
-
-			if (offset == 0)
-				offset = folio_size(folio);
-			folio_zero_segments(folio,
-					    offset_in_folio(folio, init),
-					    offset_in_folio(folio, pos),
-					    offset,
-					    folio_size(folio));
-
-		} else  {
-			loff_t offset = max_t(loff_t, pos + len, init);
-
-			offset = offset_in_folio(folio, offset);
-			if (offset == 0)
-				offset = folio_size(folio);
+		if (init < pos)
+			folio_zero_segments(folio, init - fpos, pos - fpos,
+					    pos + len - fpos, zero_end);
+		else
 			folio_zero_segment(folio,
-					   offset,
-					   folio_size(folio));
-		}
-	} else if (init <= pos) {
-		loff_t offset = 0, offset2 = offset_in_folio(folio, pos + len);
-
-		if ((init >> folio_shift(folio)) == (pos >> folio_shift(folio)))
-			offset = offset_in_folio(folio, init);
-		if (offset2 == 0)
-			offset2 = folio_size(folio);
-		folio_zero_segments(folio,
-				    offset,
-				    offset_in_folio(folio, pos),
-				    offset2,
-				    folio_size(folio));
-	}
+					max_t(loff_t, pos + len, init) - fpos,
+					zero_end);
+	} else if (init <= pos)
+		folio_zero_segments(folio, start_down - fpos, pos - fpos,
+				    pos + len - fpos, zero_end);
 	folio_unlock(folio);
 	folio_put(folio);
 }
-- 
2.53.0

