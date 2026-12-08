Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725734;
	b=CE1Rn1VAoFCqRawxxbAu4nzhghCMkh5ZQqH6SCX/6mzFG7JfFt3Af5n6TNWUwq6NQHHS
	 FTvvwCo+UO26W0wIj6viSSauo5illnuFPtXe+y2wHefyXK8z0opLFd7XePBrBssfvXzDz
	 YtYB28mhohA9diuuxviKjnW3VBef1iupeXQOJcuJgL5Or0ukMoPwsbA7baVMZQoiwqJ33
	 8X+BWqzio6RHR7e8wVLe7A3OxAqcVgbzuoZvyxUrcyTjo1OyUtPWO+fGMyhCgHSgFrCFC
	 pcchSsLNWZpeevafjg1Un2skzzXKEJCYB1TC23PoIT2Teg6sJVP+kNUOrFBTQvCEeXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725734;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=0aXEoY4y0r6Q1XYCpdVZxFCW83EYotbK92rENwrAlYg=;
	b=i3dlQ+aade+0s/SLEXvMBO//g4jtCwMgT3oqYMybtTN3I/JOf8KHOGde5E194FJU85xT
	 xE6h4TKrU7dJ7pUW9zS6scGQH/Ze9b06g1BgmlOsSLz+9hjXnUo2STzWKTMnoccFjG5cx
	 s+v3eIaHzxYVLeJ8p9zI0IIy2GFGELpekhdKX6cpF7Z3pchs9xL039uz5U9Y0Vq8SMgKp
	 Gdu54C/vPFfBCq+Up5iSse4DeJoh+MdwgHRlID239cPKgvRuO9JKvdEhPwL8rPaOB9pFY
	 TpOChP1rlwBNqfH2uLPZMT/FYALU18rlVh3jZj8Q8IUsUL9m6H+XavBfqUcDs2Mj4rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37173606A32D
	for <ntfs@lists.linux.dev>; Tue,  8 Dec 2026 10:28:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37173606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id A89BD68D09; Tue,  8 Dec 2026 11:28:49 +0100 (CET)
Date: Tue, 8 Dec 2026 11:28:49 +0100
From: Christoph Hellwig <hch@lst.de>
To: ernest.borowski.git@proton.me
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>,
	Baolin Liu <liubaolin12138@163.com>,
	Christian Brauner <brauner@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	"Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Zhan Xusheng <zhanxusheng1024@gmail.com>, stable@vger.kernel.org
Subject: Re: [PATCH v6 01/16] iomap: punch out a run of clean blocks in one
 call
Message-ID: <20261208102849.GB3525@lst.de>
References: <20261208-b4-ntfs-delalloc-fixes-v6-0-90dd30989711@proton.me> <20261208-b4-ntfs-delalloc-fixes-v6-1-90dd30989711@proton.me>
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208-b4-ntfs-delalloc-fixes-v6-1-90dd30989711@proton.me>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Tue, Dec 08, 2026 at 02:22:35AM +0100, Ernest Borowski via B4 Relay wrote:
> "ntfs: punch out the delalloc reservation of a failed buffered write"
> later in this series needs this, so it goes to stable with it.

This doesn't really  into the commit log.  You'll need to watch out
for that.

> -static void iomap_write_delalloc_ifs_punch(struct inode *inode,
> -		struct folio *folio, loff_t start_byte, loff_t end_byte,
> -		struct iomap *iomap, iomap_punch_t punch)

Keeping this helper would improve the code structure I think by better
separating the cases. Untested updated version below:

---
From 450a473b63734d44932f433b8ce71b1912b1bd6a Mon Sep 17 00:00:00 2001
From: Ernest Borowski <ernest.borowski.git@proton.me>
Date: Tue, 24 Nov 2026 00:50:18 +0100
Subject: iomap: punch out a run of clean blocks in one call

iomap_write_delalloc_ifs_punch() calls ->punch() once for every clean
block of a dirty folio.  A file system that reserves delayed allocation
space in units larger than a block can release a unit only when one call
covers it whole.  ntfs reserves whole clusters and uses 512 byte blocks,
so with 1 KiB clusters a buffered write into a hole that fails after
zeroing the first cluster of a 4 KiB folio leaves the other three
clusters of that folio reserved, and writeback later allocates them.

Pass each range of contiguous clean blocks to ->punch() in one call.
The clean blocks at the start of a dirty folio join the range that ends
there, and the clean blocks at the end of the part of the folio being
scanned are left to the next punch, which also covers what follows
them: the next folio, the gap to the next cached data, or the range past
the end of the scan.  Otherwise a clean 1 KiB cluster that straddles the
end of the scan, which stops at the block that holds EOF, still goes to
->punch() in two parts and stays reserved.  The blocks left over are
punched after their folio is unlocked, as the range past the end of the
scan always was.  XFS and ext4 punch any range they are given, so for
them this only means fewer calls.

Cc: stable@vger.kernel.org
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/iomap/buffered-io.c | 65 +++++++++++++++++++++++-------------------
 1 file changed, 36 insertions(+), 29 deletions(-)

diff --git a/fs/iomap/buffered-io.c b/fs/iomap/buffered-io.c
index 25915c0f5e1c..d847b807a4ea 100644
--- a/fs/iomap/buffered-io.c
+++ b/fs/iomap/buffered-io.c
@@ -1350,33 +1350,38 @@ int iomap_fsverity_write(struct file *file, loff_t pos, size_t length,
 }
 EXPORT_SYMBOL_GPL(iomap_fsverity_write);
 
+/*
+ * When we have per-block dirty tracking, there can be blocks within a folio
+ * which are marked uptodate but not dirty.  In that case it is necessary to
+ * punch out such blocks to avoid leaking any delalloc blocks.
+ *
+ * A file system that reserves space in units larger than a block can only
+ * release a unit that one ->punch() call covers whole, so pass every clean
+ * range in one call: the clean blocks before the first dirty block join the
+ * range that ends at start_byte, and clean blocks at the end of the range are
+ * not punched here but left to the next punch, which also covers what follows
+ * them.
+ */
 static void iomap_write_delalloc_ifs_punch(struct inode *inode,
-		struct folio *folio, loff_t start_byte, loff_t end_byte,
-		struct iomap *iomap, iomap_punch_t punch)
+		struct folio *folio, loff_t *punch_start_byte, loff_t start_byte,
+		loff_t end_byte, struct iomap *iomap, iomap_punch_t punch)
 {
-	unsigned int first_blk, last_blk;
-	loff_t last_byte;
 	u8 blkbits = inode->i_blkbits;
-	struct iomap_folio_state *ifs;
-
-	/*
-	 * When we have per-block dirty tracking, there can be
-	 * blocks within a folio which are marked uptodate
-	 * but not dirty. In that case it is necessary to punch
-	 * out such blocks to avoid leaking any delalloc blocks.
-	 */
-	ifs = folio->private;
-	if (!ifs)
-		return;
-
-	last_byte = min_t(loff_t, end_byte - 1, folio_next_pos(folio) - 1);
-	first_blk = offset_in_folio(folio, start_byte) >> blkbits;
-	last_blk = offset_in_folio(folio, last_byte) >> blkbits;
-	while ((first_blk = ifs_next_clean_block(folio, first_blk, last_blk))
-		       <= last_blk) {
-		punch(inode, folio_pos(folio) + (first_blk << blkbits),
-				1 << blkbits, iomap);
-		first_blk++;
+	loff_t range_end = min_t(loff_t, end_byte, folio_next_pos(folio));
+	unsigned int start_blk = offset_in_folio(folio, start_byte) >> blkbits;
+	unsigned int last_blk = offset_in_folio(folio, range_end - 1) >> blkbits;
+	unsigned int blk;
+
+	while ((blk = ifs_next_dirty_block(folio, start_blk, last_blk)) <=
+			last_blk) {
+		loff_t pos = folio_pos(folio) + ((loff_t)blk << blkbits);
+
+		if (pos > *punch_start_byte)
+			punch(inode, *punch_start_byte,
+			      pos - *punch_start_byte, iomap);
+		start_blk = ifs_next_clean_block(folio, blk + 1, last_blk);
+		*punch_start_byte = min(range_end, folio_pos(folio) +
+					  ((loff_t)start_blk << blkbits));
 	}
 }
 
@@ -1387,16 +1392,18 @@ static void iomap_write_delalloc_punch(struct inode *inode, struct folio *folio,
 	if (!folio_test_dirty(folio))
 		return;
 
-	/* if dirty, punch up to offset */
+	if (folio->private) {
+		iomap_write_delalloc_ifs_punch(inode, folio, punch_start_byte,
+				start_byte, end_byte, iomap, punch);
+		return;
+	}
+
+	/* Without per-block state the whole folio is dirty. */
 	if (start_byte > *punch_start_byte) {
 		punch(inode, *punch_start_byte, start_byte - *punch_start_byte,
 				iomap);
 	}
 
-	/* Punch non-dirty blocks within folio */
-	iomap_write_delalloc_ifs_punch(inode, folio, start_byte, end_byte,
-			iomap, punch);
-
 	/*
 	 * Make sure the next punch start is correctly bound to
 	 * the end of this data range, not the end of the folio.
-- 
2.53.0

