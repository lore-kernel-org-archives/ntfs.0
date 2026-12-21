Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797847733;
	b=Inif2IAiBj2SwgmUBndEjtf4C8A+8JWCeHZeLAQq/HXTNTemmiGKpH8TqtY/wP9X0O6i
	 B+fE1oNYHnWJ8x7PNhsp+2U5jY8CRQ3s99pCmqgO6whNX3We6bxprhwGGZsmsT3SMHIrW
	 LwTLgnTJM38MQyl3rcm2vN9tdJ3aeXbAbQXBDB854ehEGEomHykI26CL9+HZAnI542Fds
	 Ezw4yS4VDSY+pjgrGyDo+fpnhVpRB0GhbAh60xAfcYyDtJVp84tG3syRhZd91CBatLTt9
	 DWL8jQ4rim1zX6nU78lUVqETTEVbHteP53fIztJkoBxTg0xZJySIYF/J/NUA5xFNbEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847733;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1jPYXvE2ip6r3wamOgF5ojQOlHbVzusikSaa0AVqFEM=;
	b=SZffv9kxzuKCcSkD+rq+oYnkDFP8thGwPxh8wWKpNggzu4QTLK7mnPaiJwcQ+oIcF5eJ
	 sFYBR2tbbp6rECZdaRVnbii8RceJHkP1XergpPiDPSsY2IyjOm1tw9q3XkGjkRhMvvOQG
	 4sJ4p8m0R6CoFEcumm6nTZzdBxCMNWIEKw+zjb8O2M0Gft0hHpCLu6UlOvhYMCIXL1ALQ
	 gYq0ZL/3DOAvHVrpovxiAxM3QMmqNMLW0pxXDPXe8W3teovpHmLSLVSXpMtGwWZZIqp2U
	 MLPONoY+GPOMY3LSYopuIzOgKshXj/tsajJTnNr5hXmDxeA9bDNC1MjmDDDL1rIAApg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=i+Vs4uz6;
	arc=none smtp.remote-ip=95.215.58.136
Received: from mta1.migadu.com (out-136.mta1.migadu.com [95.215.58.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7032606A68A
	for <ntfs@lists.linux.dev>; Mon, 21 Dec 2026 10:08:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7032606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=i+Vs4uz6
X-Envelope-To: ntfs@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=KRd5R/pmkJOQIb3r8+zaMGAa6vT+1/XFWzvK4elkKG0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797847728; v=1; x=1798452528;
 b=i+Vs4uz6bJuxc8j1TSLs0FDTcOL5Od3gW4fRdkqzo+5RmMC075M6ynHjBLYZo0MS+dATU5iy
 IeRhrh95gQ0e5Y7+oTgdZ9S8bz/siBelMBTAdCetf2w1FKiIszwCy0l+1ZjuUAJoQ3Y7N22Og2A
 JJDvnJ0OFWnhBPgBOTb+IVhM=
X-Envelope-To: ntfs@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 93ba66bce5865c97;
	Mon, 21 Dec 2026 10:08:48 +0000
X-Mizu-Trace-ID: 93ba66bce5865c97
X-Migadu-Flow: FLOW_OUT
From: baolin.liu@linux.dev
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v3 08/10] ntfs: preserve large folios during compressed writes
Date: Mon, 21 Dec 2026 18:06:52 +0800
Message-ID: <20261221100654.1774911-9-baolin.liu@linux.dev>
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
index 2a461303c6..faa308145a 100644
--- a/fs/ntfs/compress.c
+++ b/fs/ntfs/compress.c
@@ -1472,6 +1472,35 @@ static int ntfs_write_cb(struct ntfs_inode *ni, loff_t pos, struct page **pages,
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
@@ -1528,12 +1557,18 @@ int ntfs_compress_write(struct ntfs_inode *ni, loff_t pos, size_t count,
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
@@ -1541,9 +1576,7 @@ int ntfs_compress_write(struct ntfs_inode *ni, loff_t pos, size_t count,
 				goto out;
 			}
 
-			if (!full_cb)
-				folio_lock(folio);
-			pages[i] = folio_page(folio, 0);
+			pages[i] = folio_file_page(folio, index + i);
 		}
 
 		WARN_ON(!bytes);
@@ -1555,8 +1588,10 @@ int ntfs_compress_write(struct ntfs_inode *ni, loff_t pos, size_t count,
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
@@ -1587,6 +1622,8 @@ int ntfs_compress_write(struct ntfs_inode *ni, loff_t pos, size_t count,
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

