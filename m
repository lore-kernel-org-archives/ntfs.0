Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798010079;
	b=NaYUMLvaKtLDtlw5apWNK6x+Rx/IKogZx5/XeQNhZvhpk0SgBL/2RnTO1QNybGdOCf2y
	 htXjEmxT6cYDyDckeFn2rB4/4NlTkPLF6fNzfvK+VtXcTq6C5uiQ5yA5zi9wcvYAGQZno
	 W7B58l8eLv3q9hGMc5RpK+hTDYkF3sh5TTXQRObWwlkM8tDJBmMFf6W1S6KQzOt3G8QEc
	 ACC7CZf9/enN8Xa06whC67csMBLK7hapM7Q69opSdOBbBDLKMXYrbrHOlIemxia5ZZkNe
	 oPZObFOYeykmK4xcf0WH5/r7quSCjH+cPL3UdX0SLqN1SLJV8j/VeswG1DLpgskCyWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798010079;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LuwwmfSbj5K5UZIZCHQicLn5Hs5oypOAWcX11Y5ounA=;
	b=E48Q5D3lp7rvfXDdVSVkvOYROK9yTnGbunh1vACZbmX5RD9xtYRuvAEDp4RYxON4lbhv
	 raxUFQl9cG7NEZsCM7pZbdRhCKVffwOtocq6mIEntHMIVwcZwxYMIN0eFPzpWIGdRLzih
	 nkZIKMhGB1WzfjNm12/iCbwYhtppCeQSgaUFUXUJ2ufJWKYW4RtmfghjjrYmQ6aSRjQnG
	 /IAKMbtLWjKaBOQjb/PofhK+kRRoDTCbyoSFICGJIbknTXyhJfLaP4WfQZPF/i82ffpyU
	 gJZEsaIogjTgqGqV6THK8kUuEaagL6hudSAt4e+tEsirXVPFMjeQXa7F4cgqb6s26+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=GJCJLDE0;
	arc=none smtp.remote-ip=91.218.175.149
Received: from mta0.migadu.com (out-149.mta0.migadu.com [91.218.175.149])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA2E9606A31A
	for <ntfs@lists.linux.dev>; Wed, 23 Dec 2026 07:14:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA2E9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=GJCJLDE0
X-Envelope-To: ntfs@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=Zgkyao1RrTEBM0ZCq8rN1opTDnXM8Ro505fEs7MbKZQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798010076; v=1; x=1798614876;
 b=GJCJLDE0CXTM4Hp0Pl7nOP4WZnSY3ZLMnXnCF0fWZ6qvT0eobtlHx1eIrL/FyKBKFgqruQrz
 puN1LqMRtBDfADfNlz7M94gCUhf4h0G6YPr6LpaHNWH8C+FAG1KwSd5muNj+meDXrUZafU/PMWs
 meC4r8Uhw87ELCUPGVpI479E=
X-Envelope-To: ntfs@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id f2889caa39bc9946;
	Wed, 23 Dec 2026 07:14:36 +0000
X-Mizu-Trace-ID: f2889caa39bc9946
X-Migadu-Flow: FLOW_OUT
From: baolin.liu@linux.dev
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v4 01/10] ntfs: read compression units without the block device page cache
Date: Wed, 23 Dec 2026 15:14:15 +0800
Message-ID: <20261223071424.2567274-2-baolin.liu@linux.dev>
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

