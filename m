Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797233427;
	b=nYymjV04qY7RntysRkAfpzYqG4zLM1nEL+NHpXGTuAqzU4YXqcuSHqxmIe+Qh1PrILzV
	 yoTMuw+15uIUYtmdQiXNJTs/crb5Ke/RSfUmVsDMQ0J7imD0gYrzRA8fOoKkwOYXMKVHC
	 VZdtW0teFZr8df6fmRRSdUqC78AZ5AYQtHximIpMrqBIBCia0lyLIKthMBza2WgZ/kO9m
	 idUkDg/YXxaUVT3H8A/rdHJcxYBvsG7en46AIVAhNF3Rz6GlFkoloO+hSIk9UisKnUJ5m
	 F3GIJDV+3wspOlY2OpDbdA3KqXk7W0uRTdD4rp/gnCghjDgQq/AvcGDdXh/iJW74u3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233427;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pS3X+CE7Uu9hOhh8bGOYR1u823T763JwncgTqwiy9l8=;
	b=JGmCHhB2qeFFX2kyiuNfca/rxahO8CWKN4r9Uruuu4OCNGF5DvWmX6KaaXOglg+KO8EY
	 tkd//nDP1d1lbpUAhXGCda9v9WtIeO14i3h21Oacci8kJG+RE1DJXhRODbWN8oFwqK6TV
	 +9npJa+wOMCyErSseweyu9Ys0aFHdHuko8sTi15fNPhHqw/444BHAXMUXw0f/oYTplC+X
	 NLlg+xYdyVpi1cIBb/CaZY9U+CwebhAHbAh8Ehn03mnAN00ktQFhxQ+FGNGO9oz4wM1jD
	 Wq42Y4GnU1cAjAB4FAA/wJU3P7QlioqBBy38I5NArwaLyw/PFX0V07gQiNnv7z1ih8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="F/XByzDG";
	arc=none smtp.remote-ip=91.218.175.180
Received: from mta0.migadu.com (out-180.mta0.migadu.com [91.218.175.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF530606A698
	for <ntfs@lists.linux.dev>; Mon, 14 Dec 2026 07:30:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF530606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=F/XByzDG
X-Envelope-To: ntfs@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=8mrLU/gn/0y4FlahENDZawnbBDxZqbk93R0s+gphVO8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797233424; v=1; x=1797838224;
 b=F/XByzDGPiniFCo52G0kFVS16z+s+AXK/cbqfVfa3eTsVWKRaY4P7kAjFdc2JzswNehotHQ8
 nKDVZWghQkqqhoFOnTt4fJiAP5XKDtZ1Iq2BOMPaQ0qwD2P6dTsddDY++M6ud9eF0LqpvkvnPYU
 ShLSafqmVrBPUZOzZIXUiMR0=
X-Envelope-To: ntfs@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id b9beadb525cda0bc;
	Mon, 14 Dec 2026 07:30:24 +0000
X-Mizu-Trace-ID: b9beadb525cda0bc
X-Migadu-Flow: FLOW_OUT
From: baolin.liu@linux.dev
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v2 8/9] ntfs: preserve large folios during compressed writes
Date: Mon, 14 Dec 2026 15:28:17 +0800
Message-ID: <20261214072818.1026045-9-baolin.liu@linux.dev>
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
index ff4ec602c6..0e068e8da2 100644
--- a/fs/ntfs/compress.c
+++ b/fs/ntfs/compress.c
@@ -1465,6 +1465,35 @@ static int ntfs_write_cb(struct ntfs_inode *ni, loff_t pos, struct page **pages,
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
@@ -1521,12 +1550,18 @@ int ntfs_compress_write(struct ntfs_inode *ni, loff_t pos, size_t count,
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
@@ -1534,9 +1569,7 @@ int ntfs_compress_write(struct ntfs_inode *ni, loff_t pos, size_t count,
 				goto out;
 			}
 
-			if (!full_cb)
-				folio_lock(folio);
-			pages[i] = folio_page(folio, 0);
+			pages[i] = folio_file_page(folio, index + i);
 		}
 
 		WARN_ON(!bytes);
@@ -1548,8 +1581,10 @@ int ntfs_compress_write(struct ntfs_inode *ni, loff_t pos, size_t count,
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
@@ -1580,6 +1615,8 @@ int ntfs_compress_write(struct ntfs_inode *ni, loff_t pos, size_t count,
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

