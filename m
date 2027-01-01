Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.38
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798799783;
	b=HGvtyNz277rjDSmNIAw2+REFRdzxkXs9UgngpsHfcY04L3VryzwL1o97dx7anvE+wvUl
	 XZ3VsI9+wZOzTCrewBtBAC4rmDc4Bz5x++s1FuQ0AN68Xil9Yw4/lK5NjayczHZHBh9QY
	 GmS+xlhHZ0NyEu+hZUpfVYIlp8WOkXVqHiaqWBQsUI2uMmMHW+z5586aeKGbF4Q8IRB6u
	 DPcmx7tMlWGPr+3kuibhiNic30AXSJJs8a2wDGAjFDU7iplfkO+NmOyusbIcrtI4xWnTm
	 Yf9Q4HAdGlPX1Dqaiy4Mbi0x12sf+06c41UF7eLj+tlfHCDP7AHJY4XVFVWtx9nJqfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798799783;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=D71jBTFIBpz0FBHWbfQ/VV3qvUdP0cad660vPvDDIuE=;
	b=UvTGe+15qubocd0HkHk9olyeuIxZMPjKXgPA7k+P4uhgJiNFB9lC3EH1BvdDWtrS27dr
	 vVs9E+qICxxIwRffajL6IxIqcYV7pr/izuHZBDJUd50+KEcy1gf0H0ieEHTqDHGpLzHrd
	 VlOgkb9STWRtNMf6VSrd+Kd19aUAJvLsG0XmR8KSpwIElr8dYjjDLZOaE/MT6oMMPkXbH
	 JVFUbL7ut3wWJI5LmYqvp7SCiDhT+ySu4ktnXdGFHm/0frk3lr7VJKxpCZag71E+tRvfF
	 U1SPWROFsW87ww3n17EJzMygK8pBZsqK3MnXYAA6aqhV+NPkkm45vOv0spJikkUzLrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="CJgrWeR/";
	arc=none smtp.remote-ip=91.218.175.38
Received: from out-38.mta0.migadu.com (out-38.mta0.migadu.com [91.218.175.38])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB482606A31F
	for <ntfs@lists.linux.dev>; Fri,  1 Jan 2027 10:36:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB482606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=CJgrWeR/
X-Envelope-To: ntfs@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=/7lMeOYcuDeCsid53kWJMRI/pUh0yid4QBG+/26SMrM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798799779; v=1; x=1799404579;
 b=CJgrWeR/mNa4bvAFQXHbGvz++Zue1JgsU3VMcFTx5f6JOKngbEdH6+yLDOIDibyMoFhvevrI
 8DeHBhXDvwoiwtVnc2Sjuynnoyx2cMX/uJ7T0ctg/pUQF0TNWDjjlsHVMnqYrPmdRRHzwYwUVLB
 z5VYXn0P+dDKuncr9s1HSoAU=
X-Envelope-To: ntfs@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 055169739eec667a;
	Fri, 01 Jan 2027 10:36:19 +0000
X-Mizu-Trace-ID: 055169739eec667a
X-Migadu-Flow: FLOW_OUT
From: baolin.liu@linux.dev
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v6 08/10] ntfs: preserve large folios during compressed writes
Date: Fri,  1 Jan 2027 18:34:25 +0800
Message-ID: <20270101103427.3388463-9-baolin.liu@linux.dev>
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

A compressed write that overwrites a whole compression unit skips the
read of the target folio. With a large folio the unit may cover only
part of it, and the rest of the folio would stay uninitialized.

Read the folio first when it is not uptodate, and after locking it check
that it still maps the file and is uptodate. The pages of one folio
share a lock and a reference. When the compression fails, clear uptodate
for the whole folio so that the next read reloads it from disk.

Signed-off-by: Baolin Liu <liubaolin@kylinos.cn>
---
 fs/ntfs/compress.c | 55 ++++++++++++++++++++++++++++++++++++++--------
 1 file changed, 46 insertions(+), 9 deletions(-)

diff --git a/fs/ntfs/compress.c b/fs/ntfs/compress.c
index b41f250d8b..daf8e17646 100644
--- a/fs/ntfs/compress.c
+++ b/fs/ntfs/compress.c
@@ -1479,6 +1479,35 @@ static int ntfs_write_cb(struct ntfs_inode *ni, loff_t pos, struct page **pages,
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
@@ -1535,12 +1564,18 @@ int ntfs_compress_write(struct ntfs_inode *ni, loff_t pos, size_t count,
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
@@ -1548,9 +1583,7 @@ int ntfs_compress_write(struct ntfs_inode *ni, loff_t pos, size_t count,
 				goto out;
 			}
 
-			if (!full_cb)
-				folio_lock(folio);
-			pages[i] = folio_page(folio, 0);
+			pages[i] = folio_file_page(folio, index + i);
 		}
 
 		WARN_ON(!bytes);
@@ -1562,8 +1595,10 @@ int ntfs_compress_write(struct ntfs_inode *ni, loff_t pos, size_t count,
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
@@ -1594,6 +1629,8 @@ int ntfs_compress_write(struct ntfs_inode *ni, loff_t pos, size_t count,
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

