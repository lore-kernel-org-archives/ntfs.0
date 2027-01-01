Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798799791;
	b=CmQpoQoZcCQAV9C90xOBeDobOwnzKOoG0xCbreNQVRu4VChMLOSB8SShEWV725SN9h8U
	 DNxIOJdwXRRtSTPfb72Lvx6Ckqn7iv0EL+LCkTAUCnjhnL0iJUmnogqEms1NV9uP4JwOO
	 p7FDQANloPQDah70zrJ+yG6nKAk8/PLjwJVyNuCc1jhjcsXnVMhJYSihodU2cYvaQPV5y
	 mRaA8sc2x11UuegUgbD6iT2tp+abZmD6WO9JXuhaWhxJkWcJOb8DemgPbDiNChB1Qt8LE
	 r5EveAwQPkcPhQsAXQBBmuffXHYJOl8o37RJoF/cay2X9Lt8ub4YyKlZh9xjjC9VeYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798799791;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=R2iSTdlUAbqdA5gQx9/LCLPudJskES/TVz8ZkOnKDP0=;
	b=RhC/GBC2A+B3EZA5L0oVKWuPD7JGAy6fTENOgxi46xz4n1JNhEH2sE1tMzY5AiYJ/MW1
	 YY9fHyigjvZkKtTbrCl++cYBroK0Pngr0BZKR9NiHJI3zgPmhTrUVMbBW9W//mo00tFy/
	 KaMapCKWrtTTblbDE3rcqoWRY+PR513Ap90BdR3MKt+IuNE//Z3k3Etu8JXF5QRv5ZOc0
	 fTfeeUL4FQodSC9Nqo+/m1tvoGXlJNSGeyF4U5Zz0/RLy0Q4gsYw7doNPw60dfQ2ij6ce
	 Xk43oFffFejOHXNYaU0LEl31VZzpGNUIVzuhtSXij+B2VZ2O/8CctaZWfdh1FQz/ALg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=D4nJFqgU;
	arc=none smtp.remote-ip=91.218.175.44
Received: from out-44.mta0.migadu.com (out-44.mta0.migadu.com [91.218.175.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E5AA606A31F
	for <ntfs@lists.linux.dev>; Fri,  1 Jan 2027 10:36:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E5AA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=D4nJFqgU
X-Envelope-To: ntfs@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=3S9gljqy6ml/ZfU18f0nVRO1kXOZ2FkZpInMRTopwzY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798799788; v=1; x=1799404588;
 b=D4nJFqgUDjYrSmjNo+/TxdawsiVCoIoSaIxymD8T8wxU0Cf2jVa4sr3X10id/YHF86YAX+f1
 PGRc3StN6WeNiEixgTKNpb94qEX20Akrt9NwTDiPjZZf9gI89vv3NTPkr2EyN/TwjHWeSHtrle6
 UfIIYIg0O5h+bts84AJWvjyo=
X-Envelope-To: ntfs@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 0ffd1eeaf2207cfd;
	Fri, 01 Jan 2027 10:36:28 +0000
X-Mizu-Trace-ID: 0ffd1eeaf2207cfd
X-Migadu-Flow: FLOW_OUT
From: baolin.liu@linux.dev
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v6 10/10] ntfs: enable large folios for ordinary files
Date: Fri,  1 Jan 2027 18:34:27 +0800
Message-ID: <20270101103427.3388463-11-baolin.liu@linux.dev>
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
put_folio callbacks.

Also document the feature; there is no mount option or on-disk format
change.

Signed-off-by: Baolin Liu <liubaolin@kylinos.cn>
---
 Documentation/filesystems/ntfs.rst | 19 +++++++
 fs/ntfs/inode.c                    | 10 ++++
 fs/ntfs/iomap.c                    | 87 +++++++++---------------------
 3 files changed, 55 insertions(+), 61 deletions(-)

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
index 41f4027a9e..54bb3398b6 100644
--- a/fs/ntfs/inode.c
+++ b/fs/ntfs/inode.c
@@ -698,6 +698,8 @@ static struct lock_class_key ntfs_dir_inval_lock_key;
 
 void ntfs_set_vfs_operations(struct inode *inode, mode_t mode, dev_t dev)
 {
+	struct ntfs_inode *ni = NTFS_I(inode);
+
 	if (S_ISDIR(mode)) {
 		if (!NInoAttr(NTFS_I(inode))) {
 			inode->i_op = &ntfs_dir_inode_ops;
@@ -722,6 +724,14 @@ void ntfs_set_vfs_operations(struct inode *inode, mode_t mode, dev_t dev)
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
index 1661494e6d..ad074c64a7 100644
--- a/fs/ntfs/iomap.c
+++ b/fs/ntfs/iomap.c
@@ -12,72 +12,37 @@
 #include "ntfs.h"
 #include "iomap.h"
 
-static void ntfs_iomap_put_folio_non_resident(struct inode *inode, loff_t pos,
-					      unsigned int len, struct folio *folio)
-{
-	struct ntfs_inode *ni = NTFS_I(inode);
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
-	}
-	folio_unlock(folio);
-	folio_put(folio);
-}
-
 /*
- * iomap_zero_range is called for an area beyond the initialized size,
- * garbage values can be read, so zeroing out is needed.
+ * Read for a buffered write or for zeroing.  iomap_write_begin() reads
+ * the blocks around the operation into a folio that is not uptodate and
+ * marks the range uptodate itself.  The device holds no data from the
+ * initialized size on, and the write path maps the allocated clusters
+ * past it as written, so zero what the read brought in from there
+ * before iomap marks the range uptodate.  Doing it here rather than at
+ * the end of the operation keeps a short copy from leaving stale device
+ * data in the folio.
  */
-static void ntfs_iomap_put_folio(struct inode *inode, loff_t pos,
-		unsigned int len, struct folio *folio)
+static int ntfs_iomap_read_folio_range(const struct iomap_iter *iter,
+				       struct folio *folio, loff_t pos, size_t len)
 {
-	if (NInoNonResident(NTFS_I(inode)))
-		return ntfs_iomap_put_folio_non_resident(inode, pos,
-							 len, folio);
-	folio_unlock(folio);
-	folio_put(folio);
+	struct ntfs_inode *ni = NTFS_I(iter->inode);
+	loff_t init = ni->initialized_size;
+	int err;
+
+	err = iomap_bio_read_folio_range_sync(iter, folio, pos, len);
+	if (err)
+		return err;
+
+	if (init - pos < (loff_t)len) {
+		folio_zero_segment(folio,
+				   offset_in_folio(folio, max(init, pos)),
+				   offset_in_folio(folio, pos) + len);
+	}
+	return 0;
 }
 
 const struct iomap_write_ops ntfs_iomap_folio_ops = {
-	.put_folio = ntfs_iomap_put_folio,
+	.read_folio_range = ntfs_iomap_read_folio_range,
 };
 
 static int ntfs_read_iomap_begin_resident(struct inode *inode, loff_t offset, loff_t length,
@@ -347,7 +312,7 @@ static bool ntfs_iomap_valid(struct inode *inode, const struct iomap *iomap)
 }
 
 static const struct iomap_write_ops ntfs_zero_iomap_folio_ops = {
-	.put_folio = ntfs_iomap_put_folio,
+	.read_folio_range = ntfs_iomap_read_folio_range,
 	.iomap_valid = ntfs_iomap_valid,
 };
 
-- 
2.53.0

