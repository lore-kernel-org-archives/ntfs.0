Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.127
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797847635;
	b=eV+POLJfNsi71bbhulKNrnzUYR+TmyAqRJc0KFHjA0cWOA621gps67h2UScTaDuP1atQ
	 iGu8bIohU1auFC7UHFswux7NbGqft5WmK63bh5rTq3VmXamDtfxl5t45g1DAYefW2842R
	 ZVV5n/HpXC5t04uu01UHnrWRJsmX4vpVng8OE7vnn5lXlqlVpxwp5ao7VQkO/0ib5WLWb
	 O0Bdz882swPxGAjH8IM6Jg+WKy3zf9r60cYXxHJcQ1OMQ5pMGDPuN2yBQHPp84fpijfMa
	 Bq9SgoPpWNlkiZpDhcgGf7zRnAAms48GiWCp3aQasj2T5xEARyMIiVuFcs+rZEtj4ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847635;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LuwwmfSbj5K5UZIZCHQicLn5Hs5oypOAWcX11Y5ounA=;
	b=5Kgx3PGY6grp5Sb7Ue/KC0R5TXUKwmVHqhNyxCSwuAu2/vBWkKMYVImb0DFBjSL/MB7U
	 paRFUdXrsuSrEcamoaTp3r3V6XIMS4DbRXPcPeaSan6P5UpOeeKx5luIPJ9A816VNSsVx
	 pJiP2nw49GnxIT6lbBOHVzgenEla9NKLR+zyUlqC3OSxc0QXLUwR0j5CR8m2Hld5Adwhs
	 0NVJLi4r1gTBtJHNJ4oSiLmiuTsjG8//FOqFDkA8U4VoyCF/zuDTKrMZ7uavP3JoFlMXx
	 Cn+8TSkNhNWigZBmHmNHe4wbLCTKPqWr0lWBDcbb39JOH5pse2h/EYzdh1q3PXZHyvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vxtZGdoR;
	arc=none smtp.remote-ip=91.218.175.127
Received: from mta0.migadu.com (out-127.mta0.migadu.com [91.218.175.127])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0712606A31A
	for <ntfs@lists.linux.dev>; Mon, 21 Dec 2026 10:07:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0712606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vxtZGdoR
X-Envelope-To: ntfs@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=Zgkyao1RrTEBM0ZCq8rN1opTDnXM8Ro505fEs7MbKZQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797847633; v=1; x=1798452433;
 b=vxtZGdoRS1XF2ubuzWOV7vPijJcNHgBLim9rlwXBt8DLIZuusLmyd8wdtxU5Qu2RIMGigw99
 dmzRAh3lzrZS/lWzvQ7P06emjRlhO+6QkWLEI4ExzBVbBeam7Vkfig2puzjNajNjmzJmtkAGjXh
 ju1iVrmG5rZHtxP+M0NyhH6A=
X-Envelope-To: ntfs@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 17eb2ea1e1134db3;
	Mon, 21 Dec 2026 10:07:13 +0000
X-Mizu-Trace-ID: 17eb2ea1e1134db3
X-Migadu-Flow: FLOW_OUT
From: baolin.liu@linux.dev
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v3 01/10] ntfs: read compression units without the block device page cache
Date: Mon, 21 Dec 2026 18:06:45 +0800
Message-ID: <20261221100654.1774911-2-baolin.liu@linux.dev>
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

Native compression writes use BIOs, but reads use the block device page
cache. After clusters are freed and reused, cached device pages can
still contain old data. A file-cache miss can then return stale contents,
as reproduced by rewriting compressed files and reusing their clusters
on an order-0 kernel.

Read compression units with ntfs_bdev_read(), bypassing the device page
cache. Read contiguous clusters within a unit together and use a NOFS
scope while holding the runlist and compression-buffer locks.

The CPU writes the compression terminator into the vmalloc buffer, and
the next unit is read into that buffer by DMA.  Write the terminator back
with flush_kernel_vmap_range(), so that a cache line left dirty by the
store cannot overwrite the data read on architectures with aliasing
caches.

Fixes: 495e90fa3348 ("ntfs: update attrib operations")
Signed-off-by: Baolin Liu <liubaolin@kylinos.cn>
---
 fs/ntfs/compress.c | 44 ++++++++++++++++++++++++++------------------
 1 file changed, 26 insertions(+), 18 deletions(-)

diff --git a/fs/ntfs/compress.c b/fs/ntfs/compress.c
index 688d13239a..7d8783f3f8 100644
--- a/fs/ntfs/compress.c
+++ b/fs/ntfs/compress.c
@@ -19,6 +19,7 @@
 #include <linux/blkdev.h>
 #include <linux/vmalloc.h>
 #include <linux/slab.h>
+#include <linux/sched/mm.h>
 
 #include "attrib.h"
 #include "ntfs_codec.h"
@@ -507,13 +508,13 @@ int ntfs_read_compressed_block(struct folio *folio)
 	 * guarantees of start_vcn and end_vcn, no need to round up here.
 	 */
 	unsigned int nr_pages = ntfs_cluster_to_pidx(vol, end_vcn - start_vcn);
-	unsigned int xpage, max_page, cur_page, cur_ofs, i, page_ofs, page_index;
+	unsigned int xpage, max_page, cur_page, cur_ofs, i;
 	unsigned int cb_clusters, cb_max_ofs;
 	int cb_max_page, err = 0;
 	struct page **pages;
 	int *completed_pages;
 	unsigned char xpage_done = 0;
-	struct page *lpage;
+	unsigned int nofs_flags;
 
 	ntfs_debug("Entering, page->index = 0x%lx, cb_size = 0x%x, nr_pages = %i.",
 			index, cb_size, nr_pages);
@@ -617,8 +618,10 @@ int ntfs_read_compressed_block(struct folio *folio)
 	 */
 	if (ntfs_cluster_to_bytes(vol, vcn) >= i_size)
 		goto sparse_cb;
-	for (; vcn < start_vcn; vcn++) {
+	for (; vcn < start_vcn;) {
 		bool is_retry = false;
+		s64 clusters;
+		size_t bytes;
 
 		if (!rl) {
 lock_retry_remap:
@@ -658,22 +661,20 @@ int ntfs_read_compressed_block(struct folio *folio)
 			goto map_rl_err;
 		}
 
-		page_ofs = ntfs_cluster_to_poff(vol, lcn);
-		page_index = ntfs_cluster_to_pidx(vol, lcn);
-
-		lpage = read_mapping_page(sb->s_bdev->bd_mapping,
-					  page_index, NULL);
-		if (IS_ERR(lpage)) {
-			err = PTR_ERR(lpage);
+		clusters = min(rl->length - (vcn - rl->vcn), start_vcn - vcn);
+		bytes = ntfs_cluster_to_bytes(vol, clusters);
+		/* Compression writes use BIOs and do not update the bdev cache. */
+		nofs_flags = memalloc_nofs_save();
+		err = ntfs_bdev_read(sb->s_bdev, cb_pos,
+				     ntfs_cluster_to_bytes(vol, lcn),
+				     bytes);
+		memalloc_nofs_restore(nofs_flags);
+		if (err) {
 			mutex_unlock(&ntfs_cb_lock);
 			goto read_err;
 		}
-
-		lock_page(lpage);
-		memcpy_from_page(cb_pos, lpage, page_ofs, vol->cluster_size);
-		unlock_page(lpage);
-		put_page(lpage);
-		cb_pos += vol->cluster_size;
+		cb_pos += bytes;
+		vcn += clusters;
 	}
 
 sparse_cb:
@@ -681,9 +682,16 @@ int ntfs_read_compressed_block(struct folio *folio)
 	if (rl)
 		up_read(&ni->runlist.lock);
 
-	/* Just a precaution. */
-	if (cb_pos + 2 <= cb + cb_size)
+	/*
+	 * The terminator ends the compressed data for the decompressor.  The
+	 * next compression block is read into this buffer with DMA, so write
+	 * this store back first: on architectures with aliasing caches, a
+	 * line left dirty here could be written over the data read afterwards.
+	 */
+	if (cb_pos + 2 <= cb + cb_size) {
 		*(u16 *)cb_pos = 0;
+		flush_kernel_vmap_range(cb_pos, 2);
+	}
 
 	/* Valid input is only the filled data plus the terminator, if any. */
 	cb_filled = cb_pos - cb;
-- 
2.53.0

