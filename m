Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.84
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797233323;
	b=kdsivjVMTbe2zMw/swLJsZ1DJhlPJzMmHP3YXJcoYEd6Y9vVRknxzhYXp2+PN8ukSQEv
	 29KI4lDpE0JZygUwAS3S9mkAcdVAvU2WchrSdxb0Iu2XPqs30JAH/Hae8wlH9v8B6B0u3
	 CGA8ttyYyJdSe0E8ky6/lXaq1GXoEKGpfC6K/e5Aon1bL57l6Y2NaOTaMICDoEAXNsAov
	 8laJArIst0scse6pvqeEwgaQC3t1hx5nPB6i+pc3OSNGrqmc9K1jd7MaBzQTRy1Nk4WdK
	 +xhO9NOBKefELk4bs5YJlOvDfubuNa7lzMXyKJe1Jgmdlxdbf5mU18aE2s3l7dL1rLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233323;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1N2sbuceNcCDGVqU1Yh4xLDxQybDHv5e8Uz30i9QC/M=;
	b=iLdV9AApH/HtAh08Ertf1zhEqehQ9pBtlqcVyafjYohqMSUUjkCPWrer0dqusFYtFIT0
	 9FyUTBNYAEMed1PXXlHfQ4GZY9SFbYjC17MeoB0GVID3Ix0MwXMRcc2jF1/o8n6Zn3l5L
	 hnmUieIhyShUQitl//MbIFz/zOuPq2+UoVDlllp6z4egMs/y9TIhDobUzp1jUbcRJZaR+
	 UVIKu8xGO/4eTUT82IdHqFQySbPTa0IyDdRhGvCCglTXUySwI/0g6Qtr8SXjOXc5q1QDW
	 D363yK8U7TMMyYGwWFsto0t75OHD+9DFAAyp/QeOOXp2ErtGfgJkX57DOk0GdhGiIwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jOOiJ3UW;
	arc=none smtp.remote-ip=95.215.58.84
Received: from mta1.migadu.com (out-84.mta1.migadu.com [95.215.58.84])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8B31606A31D
	for <ntfs@lists.linux.dev>; Mon, 14 Dec 2026 07:28:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8B31606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jOOiJ3UW
X-Envelope-To: ntfs@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=FvVeu7yq7NwikaW5+5XAp0indAM2I+27rCdKU2mv70k=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797233320; v=1; x=1797838120;
 b=jOOiJ3UWrC8sVFc0k3CN5dlzdQoCFfgrPNbA+xIzryZmVs2LXUtHQQUPFWQYNyaOG0v/8ttJ
 qqLoQerHa31gXYfnBibHI1VPxTEBIcrwMfGLhlpgLv2qIzJnzLi8SpGqRk4qzmNHosBfZTU8ArH
 rqfsChtGMb1Qz7/raVZLIQeE=
X-Envelope-To: ntfs@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id bcf48fece8ba55ea;
	Mon, 14 Dec 2026 07:28:39 +0000
X-Mizu-Trace-ID: bcf48fece8ba55ea
X-Migadu-Flow: FLOW_OUT
From: baolin.liu@linux.dev
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v2 1/9] ntfs: read compression units without the block device page cache
Date: Mon, 14 Dec 2026 15:28:10 +0800
Message-ID: <20261214072818.1026045-2-baolin.liu@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261214072818.1026045-1-baolin.liu@linux.dev>
References: <20261214072818.1026045-1-baolin.liu@linux.dev>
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

Fixes: 495e90fa3348 ("ntfs: update attrib operations")
Signed-off-by: Baolin Liu <liubaolin@kylinos.cn>
---
 fs/ntfs/compress.c | 33 +++++++++++++++++----------------
 1 file changed, 17 insertions(+), 16 deletions(-)

diff --git a/fs/ntfs/compress.c b/fs/ntfs/compress.c
index 688d13239a..64a6b0841b 100644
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
-- 
2.53.0

