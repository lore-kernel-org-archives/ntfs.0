Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797847745;
	b=LQn0q0+6SEgzOr8/gS+0/OfofSRH6LOMxQnAG3VRcbX1d9xzMzBUc3y2l6E7+FuNYle7
	 TlXefa+IdIXvxS1vwTGoeqogfPiVbmXAjc0JavbcN1/vmBMvTu+tEY5JE7tNw4hmlakHJ
	 CL8M3CIn7GAVn+i3l9yIKA1b910AX7DyHFtc1avb/EFZv62K2CPKH1pNaDkaHFiIs+/rm
	 Q+pN8YaOJ0OQljd20uQHBYi/j6rSbJ+sUqDYEaGAce7Hx8PGSSyFJLUc0yGG0OhXL20a7
	 WYHfog7YmlFGhEGM1ih5xEaUIsVWBMHD/ccG4fukvRLM91JyquP5Mc8R+w3IWiKQIfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847745;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3akX2pkbixMnaeftLaV1NkuB8VJ/9VmS1zr4oKO9la0=;
	b=G/vSoA0MiVuNtvscaVBbDbgZ4rKiMRrW8CCpMQlRTZPJ8Fr1jEF1HIK/DqRiyDOznvp/
	 ktpMFHpf6+ek+Fykkjz65MUZn5tMO9MR6lzxelfqvPWrltTPNotaruN0Y8n0lA/qYA/8g
	 mTnANRSxIlb75crVveupipG9fwFxE9PPmiSLSMnUuuJeXiqtHg0Vt8OnY1RhgbH5P664L
	 Ss/DvAIMivpidkrIbRJle2JCiLAszGKtwJJnkGRNreU1Bd11JobLF/82rWBJ5WgP28mpb
	 M62B0Q/Ub5wzrY90srfw0soF+eIATKTNzayysBDNuenPREDN1Kc0LnkZZih1i4gmaAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=EJ8YIuZL;
	arc=none smtp.remote-ip=95.215.58.147
Received: from mta1.migadu.com (out-147.mta1.migadu.com [95.215.58.147])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1687606A334
	for <ntfs@lists.linux.dev>; Mon, 21 Dec 2026 10:09:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1687606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=EJ8YIuZL
X-Envelope-To: ntfs@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=g80VQDpmp5BPZTwMXZ7hCpdX5iB6a7kZjAbGgrJcqfA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797847741; v=1; x=1798452541;
 b=EJ8YIuZLsLc5ofuEQxYtj9QlPMEujXAyY414dXrCNWOW04zajUfIfORTk7HZOdS/7NKq3dWP
 ylc7Ji5btqpFSKso1XvCYXFkn6fV4BziYt3khwmNZilFYkZASPDaSXYRC8fwC8SJzktM3d97H1a
 fhne+2RoRY8rkgYQOIyXDhKQ=
X-Envelope-To: ntfs@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 3e69584e2724af8a;
	Mon, 21 Dec 2026 10:09:01 +0000
X-Mizu-Trace-ID: 3e69584e2724af8a
X-Migadu-Flow: FLOW_OUT
From: baolin.liu@linux.dev
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v3 10/10] ntfs: enable large folios for ordinary files
Date: Mon, 21 Dec 2026 18:06:54 +0800
Message-ID: <20261221100654.1774911-11-baolin.liu@linux.dev>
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

Enable large page-cache folios for ordinary, unnamed regular-file data
streams. The iomap read, readahead, buffered-write and writeback paths
already support them. Keep the minimum order at zero for base-page
fallback.

At inode initialization, exclude metadata, the files below $Extend,
SYSTEM-marked files, directories, named/internal streams, MST-protected
data, encrypted files, and files already using native or WOF compression.
Newly created files, O_TMPFILE files and resident files that grow
nonresident use the same initialization path. The preceding compression
changes handle empty files that change compression state without changing
their folio policy.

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
index 9ce6d028eb..a86bde5275 100644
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
+	    !NInoExtendSys(ni) && !(ni->flags & FILE_ATTR_SYSTEM) &&
+	    !NInoMstProtected(ni) && !NInoCompressed(ni) &&
+	    !NInoWofCompressed(ni) && !NInoEncrypted(ni))
+		mapping_set_large_folios(inode->i_mapping);
 }
 
 static bool ntfs_non_resident_sizes_inconsistent(struct inode *vi,
-- 
2.53.0

