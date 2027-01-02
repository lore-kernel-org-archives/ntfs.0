Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798895755;
	b=ldawSC9iRkX6SmbfbQzh+DfcXh60vHqUTKn9fqMffC+pE77YO28xM6X50cHfKODbC2w+
	 3CvRlRIv4wJJesk6M99MiktvX4SlC6glH5aDI5CUacgWFNmRseRWHNKPKqNHpkpp1CdWv
	 FkboJDdNyGFgt/EfgZuXciC5DeM9azAXGNRuxzCP6jPCdsDJ3E4X6dhwFZbsUV4PDpGLI
	 qoK/+/D2FOl29Gr1BPvuHf4c7mwLi5d/PIsKqFaQiNJhFyNYuXBJArbmFTjZjm4arhrZB
	 MGO8NPB2u80TVZCh/cV4Toe5psL7pcMbaE9IHIz+xsdHXKWJCAyQw0jQGFCAV8YM7kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798895755;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KyYR4xXvx3ULH8RoEj81jQq0R5CohhLa8p4K4chuR4s=;
	b=AEba4VVSNhktPjXqaM76NvlnjGCwX+XfOwtBk8iB0HAQcPWyupC3zKm28pxZEeYLsjmB
	 5MZpIiv850BhcNFT5nUPPFFymJeTPOSmpDgPn2VyRBlYTAxf0aSdfAsdxgFJbaDxEez2J
	 9V+PdTQ1cxNFHuB6SNl+rJjHFI43GTWhoSg55igQyZv1dTmG3QLlehl/kOTNPyRrPDN2X
	 E+9IMsA7E/hI7NDTi4p/SpqMfdZ6QCrBBqplPo2dv44cG6L9sG/r+LsMDoDnU+KNAhMZV
	 Ykd7DKx+rDDDc0xt1gcWmtRZZV0WVhSdqaeha1Wqxe2NJ0Kxa51GRau5x5+iXhZ3Tvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=G13te1bk;
	arc=none smtp.remote-ip=95.215.58.239
Received: from out-239.mta1.migadu.com (out-239.mta1.migadu.com [95.215.58.239])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1A83606A31F
	for <ntfs@lists.linux.dev>; Sat,  2 Jan 2027 13:15:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1A83606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=G13te1bk
X-Envelope-To: ntfs@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=wBEBHoiaujrFCu5jkmjQ06V4fr2VhW35AoAImB9UsVU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798895752; v=1; x=1799500552;
 b=G13te1bk/P2E3gsVs+W7J8ll81z50P+ISrBYSPxkZbok1YM0a1MNZq7UVMXRzfHbQQkK0uEu
 CgKxVCPikuFzQNNeiaNVyDhq7yg/OXYM5Mh94+9QR9tIwy2UTSmLa2wz3nWbIpVLAd7T0fOVN4p
 OcPZSIIYbC5UylIO2FT2Br4Y=
X-Envelope-To: ntfs@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id a092a2ede83acb2d;
	Sat, 02 Jan 2027 13:15:52 +0000
X-Mizu-Trace-ID: a092a2ede83acb2d
X-Migadu-Flow: FLOW_OUT
From: baolin.liu@linux.dev
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v7 9/9] ntfs: enable large folios for ordinary files
Date: Sat,  2 Jan 2027 21:13:50 +0800
Message-ID: <20270102131350.4075350-10-baolin.liu@linux.dev>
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

Enable large page-cache folios for the data stream of ordinary regular
files. The minimum order stays 0, so base pages are still used when a
large folio cannot be allocated.

The policy is set when the inode is initialized and kept by an empty
file whose compression is changed later. Metadata, the files below
$Extend, files marked SYSTEM, directories, named and internal streams,
MST-protected data, encrypted files and files with native or WOF
compression are excluded.

The write path maps the clusters past the initialized size as written
and zeroed them in the put_folio callback, up to the last sector the
copy reached, so a short copy left the sectors read beyond it as the
device had them. Zero them in the ->read_folio_range() callback of the
write path instead, before the range is marked uptodate, and drop the
put_folio callbacks. That part is not read from the device at all; only
the block that holds the initialized size is.

Also document the feature; there is no mount option or on-disk format
change.

Signed-off-by: Baolin Liu <liubaolin@kylinos.cn>
---
 Documentation/filesystems/ntfs.rst | 19 ++++++
 fs/ntfs/inode.c                    | 10 ++++
 fs/ntfs/iomap.c                    | 92 +++++++++++-------------------
 3 files changed, 61 insertions(+), 60 deletions(-)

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
index 86c0dc22b7..6d350770a5 100644
--- a/fs/ntfs/inode.c
+++ b/fs/ntfs/inode.c
@@ -700,6 +700,8 @@ static struct lock_class_key ntfs_dir_inval_lock_key;
 
 void ntfs_set_vfs_operations(struct inode *inode, mode_t mode, dev_t dev)
 {
+	struct ntfs_inode *ni = NTFS_I(inode);
+
 	if (S_ISDIR(mode)) {
 		if (!NInoAttr(NTFS_I(inode))) {
 			inode->i_op = &ntfs_dir_inode_ops;
@@ -724,6 +726,14 @@ void ntfs_set_vfs_operations(struct inode *inode, mode_t mode, dev_t dev)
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
index 1661494e6d..968945a924 100644
--- a/fs/ntfs/iomap.c
+++ b/fs/ntfs/iomap.c
@@ -12,72 +12,44 @@
 #include "ntfs.h"
 #include "iomap.h"
 
-static void ntfs_iomap_put_folio_non_resident(struct inode *inode, loff_t pos,
-					      unsigned int len, struct folio *folio)
+/*
+ * Read for a buffered write or for zeroing.  iomap_write_begin() reads
+ * the blocks around the operation into a folio that is not uptodate and
+ * marks the range uptodate itself.  The device holds no data from the
+ * initialized size on, and the write path maps the allocated clusters
+ * past it as written, so read only what lies below it and zero the
+ * rest before iomap marks the range uptodate.  Doing it here rather than
+ * at the end of the operation keeps a short copy from leaving stale
+ * device data in the folio.
+ */
+static int ntfs_iomap_read_folio_range(const struct iomap_iter *iter,
+				       struct folio *folio, loff_t pos, size_t len)
 {
+	struct inode *inode = iter->inode;
 	struct ntfs_inode *ni = NTFS_I(inode);
-	unsigned long sector_size = 1UL << inode->i_blkbits;
-	loff_t start_down, end_up, init;
-
-	start_down = round_down(pos, sector_size);
-	end_up = (pos + len - 1) | (sector_size - 1);
-	init = ni->initialized_size;
-
-	if (init >= start_down && init <= end_up) {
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
-			folio_zero_segment(folio,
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
+	loff_t init = ni->initialized_size;
+	size_t off = offset_in_folio(folio, pos);
+	size_t read;
+	int err;
+
+	if (init <= pos) {
+		folio_zero_segment(folio, off, off + len);
+		return 0;
 	}
-	folio_unlock(folio);
-	folio_put(folio);
-}
+	read = min_t(size_t, len, round_up(init, i_blocksize(inode)) - pos);
+	err = iomap_bio_read_folio_range_sync(iter, folio, pos, read);
+	if (err)
+		return err;
 
-/*
- * iomap_zero_range is called for an area beyond the initialized size,
- * garbage values can be read, so zeroing out is needed.
- */
-static void ntfs_iomap_put_folio(struct inode *inode, loff_t pos,
-		unsigned int len, struct folio *folio)
-{
-	if (NInoNonResident(NTFS_I(inode)))
-		return ntfs_iomap_put_folio_non_resident(inode, pos,
-							 len, folio);
-	folio_unlock(folio);
-	folio_put(folio);
+	if (init - pos < (loff_t)len) {
+		folio_zero_segment(folio, offset_in_folio(folio, init),
+				   off + len);
+	}
+	return 0;
 }
 
 const struct iomap_write_ops ntfs_iomap_folio_ops = {
-	.put_folio = ntfs_iomap_put_folio,
+	.read_folio_range = ntfs_iomap_read_folio_range,
 };
 
 static int ntfs_read_iomap_begin_resident(struct inode *inode, loff_t offset, loff_t length,
@@ -347,7 +319,7 @@ static bool ntfs_iomap_valid(struct inode *inode, const struct iomap *iomap)
 }
 
 static const struct iomap_write_ops ntfs_zero_iomap_folio_ops = {
-	.put_folio = ntfs_iomap_put_folio,
+	.read_folio_range = ntfs_iomap_read_folio_range,
 	.iomap_valid = ntfs_iomap_valid,
 };
 
-- 
2.53.0

