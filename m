Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798799682;
	b=43E3sgg4WAYmkSfXi0jJLQ/WFChumeekQiz/xHyZeeVg08fSaQH97hhQoELfE1oCr5e5
	 YrWKZTK2zQ8GSj6z6+jKYKPGWG8zFDdgPK2cVYRuI33j+IJrUewqbaQxLnO8r06lnGHlh
	 qilhaCiyCiJQJ96u5urQ56PfSEtFP1fCVFpy504rBP7L21NNDDD90pdMW1qmkWJ93BeuQ
	 TXdatohexM/osn7nKpnsVoRcE+SjAs11Pn7LmBpkS+xc7kHMJLXSFSoExfbnQok+fXg3H
	 PW/CoMDGQnfFXlY81TqzkgSzEyuNhQHK5OFRZ8S8rcEmWpoqZ3JUdk9x45i6LTuIGww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798799682;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vPMHBueqT/yIGsdj5pE/AmV4fMKlz3qY1MK5I9Llamg=;
	b=X/PZXf9ZkEylbRzfGlxHc2yKa9uUJ8eGt4NoJFCvqZuhO7+OLXamz/sv49Kl8lPPQzta
	 nGQHVkh4CsozHxwaBIVYi+1z5x7cNmlMvAZB1kx4T0y15Ce+Io3uiM098tjAMxgb8C+8I
	 4S31yabEfyeGnywInHAawcSLlhJaiVINsyGSnn4gYBisTQzB5k/P+xcVEm6jzmlDhvErQ
	 UktYkvd22L6rYophFrwqzIlHQiYrfJo4XwRiMAX0jdbzIxdscamXjOx3doUB8HzIDeW7t
	 9C2aakHApzmt/OAIglSwVVs5UL9MFu1ZMSJyH8lGImnL916Dguyb4p305YUlvTvv/Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=oKE4EAlU;
	arc=none smtp.remote-ip=95.215.58.203
Received: from out-203.mta1.migadu.com (out-203.mta1.migadu.com [95.215.58.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18262606A31F
	for <ntfs@lists.linux.dev>; Fri,  1 Jan 2027 10:34:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18262606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=oKE4EAlU
X-Envelope-To: ntfs@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=ddyka2ZoWCftNLfbnrkM2bmZZViDrGM+Af3jm4dv8Q0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798799680; v=1; x=1799404480;
 b=oKE4EAlUrd4SY/MvgVpCtKOaDEoyjkfVBLwf5KHV+vy2Gyn+9C+oEwTIeaS8q8JTYy2op7ax
 JufPbgsK5Qs4xCDPt01fBgY9db9uyIwk1D6RTbOqe1Qo/koJ9+thjSpxf6YIoEl4hCrhQI1a0KM
 oQ/jrnjFteZgM4RZcxYh/3Qc=
X-Envelope-To: ntfs@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 60c8ea917ecfa9aa;
	Fri, 01 Jan 2027 10:34:40 +0000
X-Mizu-Trace-ID: 60c8ea917ecfa9aa
X-Migadu-Flow: FLOW_OUT
From: baolin.liu@linux.dev
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v6 01/10] ntfs: read compression units without the block device page cache
Date: Fri,  1 Jan 2027 18:34:18 +0800
Message-ID: <20270101103427.3388463-2-baolin.liu@linux.dev>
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

Compressed reads go through the block device page cache. Once the
clusters of a compression unit are freed and reused, a device page can
still hold the old data, and a miss in the file cache returns it.
Rewriting a compressed file and reusing its clusters reproduces this.

Read the units with ntfs_bdev_read_data() instead, which reads file data
with bios and without REQ_META. The terminator written by the CPU into
the buffer is flushed before the next unit is read into it, and a
sparse unit, which reads nothing, skips the terminator.

Fixes: 495e90fa3348 ("ntfs: update attrib operations")
Signed-off-by: Baolin Liu <liubaolin@kylinos.cn>
---
 fs/ntfs/bdev-io.c  | 66 +++++++++++++++++++++++++++++-----------------
 fs/ntfs/compress.c | 46 +++++++++++++++++++-------------
 fs/ntfs/ntfs.h     |  1 +
 3 files changed, 71 insertions(+), 42 deletions(-)

diff --git a/fs/ntfs/bdev-io.c b/fs/ntfs/bdev-io.c
index 7db940ca50..8ffba737a2 100644
--- a/fs/ntfs/bdev-io.c
+++ b/fs/ntfs/bdev-io.c
@@ -9,37 +9,17 @@
 
 #include "ntfs.h"
 
-/*
- * ntfs_bdev_read - Read data directly from block device using bio
- * @bdev:	block device to read from
- * @data:	destination buffer
- * @start:	starting byte offset on the block device
- * @size:	number of bytes to read
- *
- * Reads @size bytes starting from byte offset @start directly from the block
- * device using one or more BIOs. This function bypasses the page cache
- * completely and performs synchronous I/O with REQ_META | REQ_SYNC flags set.
- *
- * The @start offset must be sector-aligned (512 bytes). If it is not aligned,
- * the function will return -EINVAL.
- *
- * If the destination buffer @data is not a vmalloc address, it falls back
- * to the more efficient bdev_rw_virt() helper.
- *
- * Return: 0 on success, negative error code on failure.
- */
-int ntfs_bdev_read(struct block_device *bdev, char *data, loff_t start, size_t size)
+static int ntfs_bdev_read_op(struct block_device *bdev, char *data,
+			     loff_t start, size_t size, blk_opf_t op)
 {
 	unsigned int done = 0, added;
 	int error;
 	struct bio *bio;
-	blk_opf_t op;
 	sector_t sector = ntfs_bytes_to_bio_sector(start);
 
 	if (start & (SECTOR_SIZE - 1))
 		return -EINVAL;
 
-	op = REQ_OP_READ | REQ_META | REQ_SYNC;
 	if (!is_vmalloc_addr(data))
 		return bdev_rw_virt(bdev, sector, data, size, op);
 
@@ -66,7 +46,45 @@ int ntfs_bdev_read(struct block_device *bdev, char *data, loff_t start, size_t s
 	error = submit_bio_wait(bio);
 	bio_put(bio);
 
-	if ((op & REQ_OP_MASK) == REQ_OP_READ)
-		invalidate_kernel_vmap_range(data, size);
+	invalidate_kernel_vmap_range(data, size);
 	return error;
 }
+
+/*
+ * ntfs_bdev_read - Read metadata directly from block device using bio
+ * @bdev:	block device to read from
+ * @data:	destination buffer
+ * @start:	starting byte offset on the block device
+ * @size:	number of bytes to read
+ *
+ * Reads @size bytes starting from byte offset @start directly from the block
+ * device using one or more BIOs. This function bypasses the page cache
+ * completely and performs synchronous I/O with REQ_META | REQ_SYNC flags set.
+ *
+ * The @start offset must be sector-aligned (512 bytes). If it is not aligned,
+ * the function will return -EINVAL.
+ *
+ * If the destination buffer @data is not a vmalloc address, it falls back
+ * to the more efficient bdev_rw_virt() helper.
+ *
+ * Return: 0 on success, negative error code on failure.
+ */
+int ntfs_bdev_read(struct block_device *bdev, char *data, loff_t start, size_t size)
+{
+	return ntfs_bdev_read_op(bdev, data, start, size,
+			REQ_OP_READ | REQ_META | REQ_SYNC);
+}
+
+/*
+ * ntfs_bdev_read_data - Read file data directly from block device using bio
+ *
+ * The read of ntfs_bdev_read() without REQ_META, for the compressed data of
+ * a file: it is user data, which the block layer has to throttle and to
+ * schedule like the data of the read path, not as root metadata.
+ *
+ * Return: 0 on success, negative error code on failure.
+ */
+int ntfs_bdev_read_data(struct block_device *bdev, char *data, loff_t start, size_t size)
+{
+	return ntfs_bdev_read_op(bdev, data, start, size, REQ_OP_READ | REQ_SYNC);
+}
diff --git a/fs/ntfs/compress.c b/fs/ntfs/compress.c
index 688d13239a..4e06411660 100644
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
+		err = ntfs_bdev_read_data(sb->s_bdev, cb_pos,
+					  ntfs_cluster_to_bytes(vol, lcn),
+					  bytes);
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
@@ -681,9 +682,18 @@ int ntfs_read_compressed_block(struct folio *folio)
 	if (rl)
 		up_read(&ni->runlist.lock);
 
-	/* Just a precaution. */
-	if (cb_pos + 2 <= cb + cb_size)
+	/*
+	 * The terminator ends the compressed data for the decompressor.  The
+	 * next compression block is read into this buffer with DMA, so write
+	 * this store back first: on architectures with aliasing caches, a
+	 * line left dirty here could be written over the data read afterwards.
+	 * A sparse compression block reads nothing, and the decompressor is
+	 * not given its buffer, so it needs no terminator and no flush.
+	 */
+	if (cb_pos > cb && cb_pos + 2 <= cb + cb_size) {
 		*(u16 *)cb_pos = 0;
+		flush_kernel_vmap_range(cb_pos, 2);
+	}
 
 	/* Valid input is only the filled data plus the terminator, if any. */
 	cb_filled = cb_pos - cb;
diff --git a/fs/ntfs/ntfs.h b/fs/ntfs/ntfs.h
index 0c93d1dbef..9c4fe6d03b 100644
--- a/fs/ntfs/ntfs.h
+++ b/fs/ntfs/ntfs.h
@@ -293,5 +293,6 @@ struct folio *ntfs_read_metadata_folio(struct address_space *mapping,
 
 /* From fs/ntfs/bdev-io.c */
 int ntfs_bdev_read(struct block_device *bdev, char *data, loff_t start, size_t size);
+int ntfs_bdev_read_data(struct block_device *bdev, char *data, loff_t start, size_t size);
 
 #endif /* _LINUX_NTFS_H */
-- 
2.53.0

