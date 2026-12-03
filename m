Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796270781;
	b=YUbax1vLUm2D00iXEMA5mzV3FXjGcPxmgOewsOox0cKe2aL97h8UcrLQpk4iKi/gM8kM
	 PotL+TdoS/azO2nsfhITPQpFUwFMKp1yMpOPHsceaTCI6r6oKXC0NNW06SYYd9wAWe1FX
	 YyAVNBr/3VIOBNT82lypq/ov3exJLU4Z0/PAcAJBpOcCh5+m9Stua1zWnDYfRSwBPdXl5
	 cvczzu/OkcGO2z64kDGQtxi0mcsByXzjV4QlDPMl+E6wj7AseIJvFVMqUDVHlV8hzO2f1
	 uOG216PiSuhpgBRwDzpPitFnxaFs7EIX0P7/J9u8v61Dj8eYYc5dGrqBD6naW5vV3Mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796270781;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=Gbozs7LENXdyagxa71JulpyN50XR+e7yeMjMbb8SNjc=;
	b=wsGJCFpGJXruQL3tZcNL84/ulmJ+rh0Mq3fgy2Yc24avQUuj80pef+EMwmkBaQ/v1b2W
	 4UFYfPsi1K8F4oCmKRds9SUoPN7eEJ3kCuuc16BN4sNMQJdV7hrVkLY2DPT6VZIC9deKT
	 FvyOhlxFCD1rvlZaoohrcFXP+yAbQynLKNqIydrfA+AevMZ/bHzJSnZq5BF6e0Q8Le0t3
	 BYz4fD53ZZyukPMIbKdzcAngTD34nLZ99f6DEyNyuVISccVshox6ETwx9vbgiEAQezZge
	 ZB0GdwPedg6WStvFJBRnvg2mJF9Ck/7kUT1F+iOodQRLREmPufu1IPI4idp1e3jLbDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=dDKabQXy;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DFCB606A32C
	for <ntfs@lists.linux.dev>; Thu,  3 Dec 2026 04:06:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DFCB606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=dDKabQXy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Gb
	ozs7LENXdyagxa71JulpyN50XR+e7yeMjMbb8SNjc=; b=dDKabQXy2oyROk6o0N
	T+SOdzFTTmqA6AhvGdx4CHQK8/ip6nDJaBp08rdlb0wcrWNd3y1qD8zV3bC+zCcW
	XKMeaeFUL56gRLE4zz71Yx9rV0pY4iWWKWsUrh7mKAtuNpHPKePW+LQSVvcjdbxC
	Or7wM8dLp4QIBrJ99Imspuwxc=
Received: from liubaolin-ROG-Strix-G713PV-G713PV (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgC3F7Cp6hBr4BFFJg--.15232S4;
	Thu, 03 Dec 2026 12:06:04 +0800 (CST)
From: Baolin Liu <liubaolin12138@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v1 02/13] ntfs: read compression units without the block device page cache
Date: Thu,  3 Dec 2026 12:03:41 +0800
Message-ID: <20261203040352.1161120-3-liubaolin12138@163.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203040352.1161120-1-liubaolin12138@163.com>
References: <20261203040352.1161120-1-liubaolin12138@163.com>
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
X-CM-TRANSID:QCgvCgC3F7Cp6hBr4BFFJg--.15232S4
X-Coremail-Antispam: 1Uf129KBjvJXoWxGrWUJryfKw1fKF47ZF45GFg_yoW5CrW8pF
	ZIka4rtws3Ja12gwsFyF4DZryfG34rJa1UG343JF9293Z0yw1Ikr95KF9Y9ry8Gr97X3yv
	y3yUG34UurZxZFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jy-e5UUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6Q3Ej2sQ6q1AmQAA3K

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
 fs/ntfs/compress.c | 34 +++++++++++++++++-----------------
 1 file changed, 17 insertions(+), 17 deletions(-)

diff --git a/fs/ntfs/compress.c b/fs/ntfs/compress.c
index 82c7c7d29073..8a60f5e13202 100644
--- a/fs/ntfs/compress.c
+++ b/fs/ntfs/compress.c
@@ -19,6 +19,7 @@
 #include <linux/blkdev.h>
 #include <linux/vmalloc.h>
 #include <linux/slab.h>
+#include <linux/sched/mm.h>
 
 #include "attrib.h"
 #include "ntfs_codec.h"
@@ -495,13 +496,13 @@ int ntfs_read_compressed_block(struct folio *folio)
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
@@ -597,9 +598,10 @@ do_next_cb:
 	cb_end = cb + cb_size;
 
 	rl = NULL;
-	for (vcn = start_vcn, start_vcn += cb_clusters; vcn < start_vcn;
-			vcn++) {
+	for (vcn = start_vcn, start_vcn += cb_clusters; vcn < start_vcn;) {
 		bool is_retry = false;
+		s64 clusters;
+		size_t bytes;
 
 		if (!rl) {
 lock_retry_remap:
@@ -639,22 +641,20 @@ lock_retry_remap:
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
 
 	/* Release the lock if we took it. */

