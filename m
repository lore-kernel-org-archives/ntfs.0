Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797233431;
	b=Za3irPTMHGf9Pw+3t5iOpFRiZ/bkmaXLeKptM6lF+GUXJXMguuxYrHrni27ZN56RbFE9
	 Ibab1nxzuTeJqhJ59wz6l3iaEE0PC0y1Tkfcjw5nkgNU2syHSFT1WjOG6Pjak7O9M8/8f
	 5d1D8c4YujvdsbGzQsztWURX8ik1cq2ueaLvqV0+hO9HdqjYyHpNdwBKEQDp2DwvkSfSs
	 lBDtemhZzEuw1UwhJWNOzFlqUT4NjrIkzkezIQAypPCczdV3RDUT4tAGlWysAa9P/k7hs
	 6UDhsb/Hm4IZp3Dsa18gi4ox93dZQZu4aou4N5lTHXALNq0Uuka8+MhyaVQMtKQk+hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233431;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3XTwc2zTRgdwXIFcuY0CJjp7ZzwTEM6aeU0YoUKzi6o=;
	b=qXSyEJUix0vwR99RGLaqUJVvCLHYUl1prgSt1+dY4sxk7iWVKUplrRwLihPJY1uWeNzb
	 3zS38Vi8FCiZEghdIaldDaHGEhgp32TWPNahCoY/yFJ5HWJvLN0Kk9jqQhi22piT6793J
	 3+qYXbXAcCCnel2Gkzl781GeG4jZDOWQxntDLKrCIboHscAVFKvVNk1xSKVnj8G8z44NH
	 whrHfOfDA0vXw6Vg2hHrfXDanrSgoboTp+7dQ1LnlfDzifRAvPYCJU4UucQ8tXNB9A6pU
	 gOOSKMzwmAo4q3J1Cfu2UZ/9M7lGK5un8qqY5YjZNU6+Agr9C5eDWtZXvt4fJ5Lcb2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ljHZ+XGq;
	arc=none smtp.remote-ip=91.218.175.182
Received: from mta0.migadu.com (out-182.mta0.migadu.com [91.218.175.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DEC5606BD23
	for <ntfs@lists.linux.dev>; Mon, 14 Dec 2026 07:30:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DEC5606BD23
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ljHZ+XGq
X-Envelope-To: ntfs@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=CI+IOPJZezM+wJnYTeJG+bMonCmwi15nr2d1gJyBHxw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797233428; v=1; x=1797838228;
 b=ljHZ+XGqJj+1WT3DBHYbB+GkyNfMUY/DXwyPCXTrerc2SbZL8VhvM5yB57MiAb8/CIpx+Dsk
 gm/IN9xphHB2z+wxhSb9dD+rZuedglbs+LBPdmHKsLx6mn2LZM3f3P12e7JFRCXTXIDjJ6LDCzP
 /gz4XapMcKsvONqvXKodjkJo=
X-Envelope-To: ntfs@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id a8fdbe1ac3e28e22;
	Mon, 14 Dec 2026 07:30:28 +0000
X-Mizu-Trace-ID: a8fdbe1ac3e28e22
X-Migadu-Flow: FLOW_OUT
From: baolin.liu@linux.dev
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v2 9/9] ntfs: enable large folios for ordinary files
Date: Mon, 14 Dec 2026 15:28:18 +0800
Message-ID: <20261214072818.1026045-10-baolin.liu@linux.dev>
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

Enable large page-cache folios for ordinary, unnamed regular-file data
streams. The iomap read, readahead, buffered-write and writeback paths
already support them. Keep the minimum order at zero for base-page
fallback.

At inode initialization, exclude metadata, SYSTEM-marked files,
directories, named/internal streams, MST-protected data, encrypted files,
and files already using native or WOF compression. Newly created files,
O_TMPFILE files and resident files that grow nonresident use the same
initialization path. The preceding compression changes handle empty
files that change compression state without changing their folio policy.

Document the CONFIG_TRANSPARENT_HUGEPAGE dependency and retained-VMA
restrictions. No mount option or on-disk format change is needed.

Signed-off-by: Baolin Liu <liubaolin@kylinos.cn>
---
 Documentation/filesystems/ntfs.rst | 19 +++++++++++++++++++
 fs/ntfs/inode.c                    | 10 ++++++++++
 2 files changed, 29 insertions(+)

diff --git a/Documentation/filesystems/ntfs.rst b/Documentation/filesystems/ntfs.rst
index bdb32efa73..ba0bdf010e 100644
--- a/Documentation/filesystems/ntfs.rst
+++ b/Documentation/filesystems/ntfs.rst
@@ -12,6 +12,7 @@ The Linux NTFS filesystem driver
    - Linux file attributes
    - Temporary files
    - Space accounting
+   - Large folios
    - Supported mount options
 
 
@@ -96,6 +97,24 @@ an allocation policy, not an on-disk allocation; it is independent of the
 placement preference controlled by ``mft_zone_multiplier``.
 
 
+Large folios
+============
+
+With ``CONFIG_TRANSPARENT_HUGEPAGE`` enabled, ordinary regular files support
+large page-cache folios through iomap. This includes newly created files,
+``O_TMPFILE`` files and resident files that grow into non-resident data.
+The minimum folio order remains zero; allocation may fall back to base pages.
+No mount option or on-disk format change is needed.
+
+System metadata, directories, named streams, encrypted files and files loaded
+with native or WOF compression retain their existing folio policy. Empty files
+can still switch native compression on or off through ``system.ntfs_attrib``
+or ``system.ntfs_attrib_be``. The mapping keeps its original folio order limits;
+the native compression paths also handle large folios encountered after a
+switch. Shared writable mappings created before enabling compression cannot
+write compressed data; such writes fault with ``SIGBUS``.
+
+
 Supported mount options
 =======================
 
diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
index 9ce6d028eb..1dacc1eac4 100644
--- a/fs/ntfs/inode.c
+++ b/fs/ntfs/inode.c
@@ -684,6 +684,8 @@ static struct lock_class_key ntfs_dir_inval_lock_key;
 
 void ntfs_set_vfs_operations(struct inode *inode, mode_t mode, dev_t dev)
 {
+	struct ntfs_inode *ni = NTFS_I(inode);
+
 	if (S_ISDIR(mode)) {
 		if (!NInoAttr(NTFS_I(inode))) {
 			inode->i_op = &ntfs_dir_inode_ops;
@@ -708,6 +710,14 @@ void ntfs_set_vfs_operations(struct inode *inode, mode_t mode, dev_t dev)
 		else
 			inode->i_mapping->a_ops = &ntfs_aops;
 	}
+
+	/* Enable large folios only for ordinary, uncompressed data streams. */
+	if (S_ISREG(mode) && ni->type == AT_DATA && !ni->name_len &&
+	    !NInoAttr(ni) && ni->mft_no >= FILE_first_user &&
+	    !(ni->flags & FILE_ATTR_SYSTEM) && !NInoMstProtected(ni) &&
+	    !NInoCompressed(ni) && !NInoWofCompressed(ni) &&
+	    !NInoEncrypted(ni))
+		mapping_set_large_folios(inode->i_mapping);
 }
 
 static bool ntfs_non_resident_sizes_inconsistent(struct inode *vi,
-- 
2.53.0

