Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796270843;
	b=KBf6LjxZsIfYNDSYun8sCNiGhYMjFqeZ1R8QH35Jjr9Hznp6+vc79T96DiRjTqwoxGH1
	 JVDHH/MWjdW/OjaDOALRwRm3W5GnkccsxCT9CNj04UKi8gLKmUx5GFs/8aJVXV+ZmDAzU
	 h5gfVXkB3tP3pn7PymNp+C4lmF3OyFhndlImQVzlQWWSPMllmefnT7q15w5taTCEVMorx
	 +NynUFP3KQ0UmuG+1a6pjj+phAd3gmGNKx7V+GFvOlXN58+cP05wkvYcde1vofmDi7dHN
	 1xpRpZIrOGMiMb/2B3YeuPeRyYrEIehAuP5/rFncZ9rApNG+06yofA2ttPbL8joEBxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796270843;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=9AWw0MXMAWqsmAxzmwRSDa0bXmMXi110fKryJsn5K1g=;
	b=wThR+YL6ERKc7aVHZWLaO5EOzpCfxTsgMJKv32AI/8++Hhl+K4cvosn1rcEiYVzsCTkw
	 P2zMOSFyee5gbSM7DkfGzqXj91bFVuuqtB8Lh4igkQMUh/rP3dz60dOcgaMu//0i9NCui
	 2ZPZhVKF23qdPPuvU1NBCSakharme6mFfp9C1RUA8j5+S/a95WE2ZInHiWUDnTB3Es3+B
	 M1bkSb12y/ivWmL8uGqzS2/BxV5oqhVFczfPGrUCZZ+XFKiFNkSqXSw/iy7FG1dygYi6W
	 09pD7xGMgtJ8Qpd9q+5jF7d78EtPFR30sEJFI1qst9iVQtEy13R9RcuGNUO83VU//Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Rmj3Lh7U;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D09C0606A32D
	for <ntfs@lists.linux.dev>; Thu,  3 Dec 2026 04:07:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D09C0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Rmj3Lh7U
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=9A
	Ww0MXMAWqsmAxzmwRSDa0bXmMXi110fKryJsn5K1g=; b=Rmj3Lh7UEPg13Q75uw
	L0NDAkzHOjBjHNKID0jJzEETSJlPFmuZjbZc9nvaYjlovnXq1QGj3FH1kNgPGgLB
	l2MPyVBfgPoTPvUzTrrMuJQxP4h8l7Y2eAb4lhIKkM9rQToBqkuP0/9grdV/sUYa
	q7JmuvDqEyQ9M8GfiOsG5T0R0=
Received: from liubaolin-ROG-Strix-G713PV-G713PV (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wD33yfs6hBrK9w8MA--.17535S7;
	Thu, 03 Dec 2026 12:07:13 +0800 (CST)
From: Baolin Liu <liubaolin12138@163.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v1 13/13] ntfs: enable large folios for ordinary files
Date: Thu,  3 Dec 2026 12:03:52 +0800
Message-ID: <20261203040352.1161120-14-liubaolin12138@163.com>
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
X-CM-TRANSID:_____wD33yfs6hBrK9w8MA--.17535S7
X-Coremail-Antispam: 1Uf129KBjvJXoWxXr1xAw43XF1furWrtr4ruFg_yoWrJF48pa
	9Yk34fKrs7Xry3Krs2kw4Igr43XFykJw4UJFWxXr1UJ3Z8Xw1F9a4ftw1kXFW8GryfAa90
	qr40gFyUur4jy3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jcPEfUUUUU=
X-CM-SenderInfo: xolxutxrol0iasrtmqqrwthudrp/xtbC6hHVoGsQ6vEZYAAA3X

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
index f4c1a281f76d..31f91589bc74 100644
--- a/Documentation/filesystems/ntfs.rst
+++ b/Documentation/filesystems/ntfs.rst
@@ -12,6 +12,7 @@ The Linux NTFS filesystem driver
    - Linux file attributes
    - Temporary files
    - Space accounting
+   - Large folios
    - Supported mount options
 
 
@@ -93,6 +94,24 @@ an allocation policy, not an on-disk allocation; it is independent of the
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
index 4fbdcd459652..05733cda433c 100644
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

