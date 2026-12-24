Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.57
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798130539;
	b=q5LCZN2GDhjQdBr+2tekf0Xc1aysrRuy8TtNvz3oqaLBRLPy2Zl8CE8wXIKtjyrw6+xM
	 teT4on1yHrvgVy5/t28ky6DOXuBPqf4KHLdSSTAH+6vZyzyl6XXwt4CVfl+eRaSS530ZQ
	 FMyaWQci00cRssCUcBbDkq4nMqMMaAtWJ7dI/91Xg7fYAokM3tJ5L7X9zeFAohjLL2A9c
	 bL3d7JV3b9xhjTDF4khnrH16zhx0eTKhde0WYQDhCuu4lpIgGvaWZVYeBY3SFWq+T46wf
	 nzwDkhG/3YD1cu4XSLmrFtoJTsK05ixKCPyGERWi3Q7bvEZAX0NXUkB+vMlVUD1nX2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798130539;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qdZeYGZkjrXaKFvdI2lE2fcAJehfeB4ufke7X1ue10c=;
	b=FIj1/ue/orRtO73cNltMEArfi/1x5X6dj08RMzwZRASS3yp5Nt7JNCCEw3Jm+so/2F5O
	 8LU9DU0KosEFLbZMZekqGT5oUKizSH8hQjG+MVAefbqmeCL8hEhRvymacQp6tN+IU1qqQ
	 ATpsJ4VXOMLAAjvTOnO6keuvgsAsMpMj8oNfujtryfgUEeDb9rtXnvGERYQ2x3MF2mg7e
	 dx43MCDvIMPwgqHvgza3DkKW4xE9K3LE1KSywIbYAIovcf09uFnnpUOvIdfRbuETR0sdw
	 OH7l77Ym0VE2dZMn4hzBxJ6ZlT5vdHDikqUK6AtaJPlgR4kBA+FYZgfg2EHaDLR0uhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HB+agnA6;
	arc=none smtp.remote-ip=95.215.58.57
Received: from out-57.mta1.migadu.com (out-57.mta1.migadu.com [95.215.58.57])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23FA7606A31F
	for <ntfs@lists.linux.dev>; Thu, 24 Dec 2026 16:42:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23FA7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HB+agnA6
X-Envelope-To: ntfs@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=CQfvkmD+Utqu11WDuhI0lC9w7APv/aL/fWz8ZIKaaEI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798130536; v=1; x=1798735336;
 b=HB+agnA65BCxcs6UpWbCqcLDdAYtQCCkE101hhFNsShDqGdtzwr5MCBWx65+byG8n8YwpSDm
 rJM9BJ0vS3SJcwXU3XZ48gu40Ryb/yZeonynmFiqN5RuLUoIkRGj3eGVva++sf8OqjVmliipMZb
 s3flWlhZVHODWuiVvF5/m8dE=
X-Envelope-To: ntfs@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 04628ce660b92689;
	Thu, 24 Dec 2026 16:42:16 +0000
X-Mizu-Trace-ID: 04628ce660b92689
X-Migadu-Flow: FLOW_OUT
From: baolin.liu@linux.dev
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v5 08/10] ntfs: preserve large folios during compressed writes
Date: Fri, 25 Dec 2026 00:39:54 +0800
Message-ID: <20261224163956.715504-9-baolin.liu@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224163956.715504-1-baolin.liu@linux.dev>
References: <20261224163956.715504-1-baolin.liu@linux.dev>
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

Overwriting a whole compression unit can still update only part of a
large folio. Skipping the read of a non-uptodate folio would leave the
rest of its data uninitialized.

Read such folios before updating the unit, then revalidate their mapping
and uptodate state after locking. Reuse one lock and reference for pages
in the same folio, select pages by file index, and use folio-relative
copy offsets.

Release each distinct folio once on completion or acquisition failure.
Clear uptodate for the whole folio after a failed compression write so
subsequent reads reload it from storage.

Signed-off-by: Baolin Liu <liubaolin@kylinos.cn>
---
 fs/ntfs/compress.c | 55 ++++++++++++++++++++++++++++++++++++++--------
 1 file changed, 46 insertions(+), 9 deletions(-)

diff --git a/fs/ntfs/compress.c b/fs/ntfs/compress.c
index 8eaa9542f2..1a10200a93 100644
--- a/fs/ntfs/compress.c
+++ b/fs/ntfs/compress.c
@@ -1474,6 +1474,35 @@ static int ntfs_write_cb(struct ntfs_inode *ni, loff_t pos, struct page **pages,
 	return err;
 }
 
+/* A partial compression unit must preserve the rest of a large folio. */
+static struct folio *ntfs_compress_get_folio(struct address_space *mapping,
+					     pgoff_t index, bool full_cb)
+{
+	struct folio *folio;
+
+retry:
+	if (full_cb) {
+		folio = filemap_grab_folio(mapping, index);
+		if (IS_ERR(folio))
+			return folio;
+		if (!folio_test_large(folio) || folio_test_uptodate(folio))
+			return folio;
+		folio_unlock(folio);
+		folio_put(folio);
+	}
+
+	folio = read_mapping_folio(mapping, index, NULL);
+	if (IS_ERR(folio))
+		return folio;
+	folio_lock(folio);
+	if (folio->mapping != mapping || !folio_test_uptodate(folio)) {
+		folio_unlock(folio);
+		folio_put(folio);
+		goto retry;
+	}
+	return folio;
+}
+
 int ntfs_compress_write(struct ntfs_inode *ni, loff_t pos, size_t count,
 		struct iov_iter *from)
 {
@@ -1530,12 +1559,18 @@ int ntfs_compress_write(struct ntfs_inode *ni, loff_t pos, size_t count,
 		}
 
 		for (i = 0; i < pages_per_cb; i++) {
-			if (full_cb)
-				folio = filemap_grab_folio(mapping, index + i);
-			else
-				folio = read_mapping_folio(mapping, index + i, NULL);
+			/* Several pages of a compression unit can share one lock. */
+			if (i && folio_contains(page_folio(pages[i - 1]), index + i)) {
+				pages[i] = folio_file_page(page_folio(pages[i - 1]),
+							   index + i);
+				continue;
+			}
+			folio = ntfs_compress_get_folio(mapping, index + i, full_cb);
 			if (IS_ERR(folio)) {
 				for (ip = 0; ip < i; ip++) {
+					if (ip + 1 < i && page_folio(pages[ip]) ==
+					    page_folio(pages[ip + 1]))
+						continue;
 					folio_unlock(page_folio(pages[ip]));
 					folio_put(page_folio(pages[ip]));
 				}
@@ -1543,9 +1578,7 @@ int ntfs_compress_write(struct ntfs_inode *ni, loff_t pos, size_t count,
 				goto out;
 			}
 
-			if (!full_cb)
-				folio_lock(folio);
-			pages[i] = folio_page(folio, 0);
+			pages[i] = folio_file_page(folio, index + i);
 		}
 
 		WARN_ON(!bytes);
@@ -1557,8 +1590,10 @@ int ntfs_compress_write(struct ntfs_inode *ni, loff_t pos, size_t count,
 			size_t cp, tail = PAGE_SIZE - off;
 
 			page = pages[ip];
-			cp = copy_folio_from_iter_atomic(page_folio(page), off,
-					min(tail, bytes), from);
+			cp = copy_folio_from_iter_atomic(page_folio(page),
+							 offset_in_folio(page_folio(page),
+									 pos + copied),
+							 min(tail, bytes), from);
 			flush_dcache_page(page);
 
 			copied += cp;
@@ -1589,6 +1624,8 @@ int ntfs_compress_write(struct ntfs_inode *ni, loff_t pos, size_t count,
 release_pages:
 		for (i = 0; i < pages_per_cb; i++) {
 			folio = page_folio(pages[i]);
+			if (i + 1 < pages_per_cb && folio == page_folio(pages[i + 1]))
+				continue;
 			if (!err) {
 				folio_clear_dirty(folio);
 				folio_mark_uptodate(folio);
-- 
2.53.0

