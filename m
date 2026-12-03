Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796270843;
	b=v78oqsJNeE9cY7sIGxsESVLmWnR/qYCNrGJ3w2JiwpvOfx1aPch2R6zPliQMv2QwCLpT
	 zG/KZHFvvQrinOQ+jT4u3Q0OMinMpBT35mzh+ybAm0weBaafCIXZ4fsLYBCPEGF5MmbYm
	 yYXqechglpwONEs9olG7Pe5VGsCk2/E6C6d8ldPArYocR5Mn1Bq8wjRyBjcUp6QrlfbJI
	 Las6Cr/X7HJiDV0wUonzz6ENsHpC1ZHmu667+CPsthi5UDc77aXB/o426RPJ1CIHxinA/
	 CpaGjtROxe18z8MT8VMkMvzu+TXiepYZJYuPZWqJsDokr79PPEPP4s1Rc5mpbhzh6rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796270843;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=5Bnx/wkKHxyJyC8y7i3wMpg3f85CLACeHA8xOG9GcRY=;
	b=J4gjz14pJ3BAsUjOmJ3/9SQCod/ckl2TE8mjKSQfazCYA0UsZXROQgrBoWSEpXKPiwLf
	 076xGmHyzuMQ/ewmcBkl+iK8GCf4z70N1KZWWSY8DzxLOgDGlrtm1xYOkIWtej5d+Ot1r
	 ie5az5/jrlyzjBiJyp4zUpqYutFsC6yPAEPvl4LurywbRKzPEJ7MXr5tpXoawLkXvgLx4
	 4lRk/pwNUhDkOSYm8fhWTlWqZf3ZCZbeORVmehMumRlc1TCy/kkGXlZAh/xN7hvntcf67
	 i8HT9WbTvcPElO4axE5k8HCpgWIXV7+auF+EDfi5/0+tjwLepBC6mcBTTTV/mVzYJgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=MineGePl;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 664DA606A32F
	for <ntfs@lists.linux.dev>; Thu,  3 Dec 2026 04:07:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 664DA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=MineGePl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=5B
	nx/wkKHxyJyC8y7i3wMpg3f85CLACeHA8xOG9GcRY=; b=MineGePlp3Zjgw3VK+
	8a1I2QsETu2DUj7++3V8XbA6J5vtd0DQsNNULwHKzZtwXUATdN/QiUoj5GU9eIyJ
	6jQMHV9eeG9r0Z460yaRFzCsh65CMlTvzFG4ORcCAN29ltwShr5Yaq5qIuoOYzLw
	T94ASnllXy4mvrf/a999y1uq8=
Received: from liubaolin-ROG-Strix-G713PV-G713PV (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wD33yfs6hBrK9w8MA--.17535S6;
	Thu, 03 Dec 2026 12:07:12 +0800 (CST)
From: Baolin Liu <liubaolin12138@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v1 12/13] ntfs: preserve large folios during compressed writes
Date: Thu,  3 Dec 2026 12:03:51 +0800
Message-ID: <20261203040352.1161120-13-liubaolin12138@163.com>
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
X-CM-TRANSID:_____wD33yfs6hBrK9w8MA--.17535S6
X-Coremail-Antispam: 1Uf129KBjvJXoWxWryxGF47ur45GFW3AF4UCFg_yoWrJr4kpF
	WUGrnYyF4vq3W2ywn3JF1v934a93s3XFWUCayxGw13Z3Z8JasrKF18tw1DXFWfJr95A3Z7
	XrsrAw1j9F1YqFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jx0eQUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6hDVoGsQ6vAZNAAA3D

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
index 1fff4fee7849..2959a16969df 100644
--- a/fs/ntfs/compress.c
+++ b/fs/ntfs/compress.c
@@ -1435,6 +1435,35 @@ out:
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
@@ -1491,12 +1520,18 @@ int ntfs_compress_write(struct ntfs_inode *ni, loff_t pos, size_t count,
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
@@ -1504,9 +1539,7 @@ int ntfs_compress_write(struct ntfs_inode *ni, loff_t pos, size_t count,
 				goto out;
 			}
 
-			if (!full_cb)
-				folio_lock(folio);
-			pages[i] = folio_page(folio, 0);
+			pages[i] = folio_file_page(folio, index + i);
 		}
 
 		WARN_ON(!bytes);
@@ -1518,8 +1551,10 @@ int ntfs_compress_write(struct ntfs_inode *ni, loff_t pos, size_t count,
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
@@ -1550,6 +1585,8 @@ int ntfs_compress_write(struct ntfs_inode *ni, loff_t pos, size_t count,
 release_pages:
 		for (i = 0; i < pages_per_cb; i++) {
 			folio = page_folio(pages[i]);
+			if (i + 1 < pages_per_cb && folio == page_folio(pages[i + 1]))
+				continue;
 			if (!err) {
 				folio_clear_dirty(folio);
 				folio_mark_uptodate(folio);

