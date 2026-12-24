Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798130432;
	b=CZ/4eYW/nzOASLMQ2ia1QWEEOhaOYguDHRAd/mxcdpjjSlnyCz30VTRqBnHQw11vWpWG
	 iY6+tKn6pSlMZ+xbHDHY66vdgO98ueuuPZniPUiYzl8ZlkfZI0a4SVt3qNxHb6eR8RhEM
	 jnJtaTgHEJleocbSeKgqvnq/CNyyeLR/fX3zp3AXpfXFuXpDJ3QgfxWUH6n9Rp90dIzqO
	 vJJX31RChnpL04Af8o6JwKgZ2QWhGYNTSBDcDFrMtQfLPzFsF2v9uDU7UJTJjcwxL8qqE
	 jHxpXHNE4vNvAYkZQqeQcrd255PN4HW+mdcWHqAdyZ4eY6zATJvUCTrtysw4JwnOMMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798130432;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nSZ9nEI3ScstCvjTZj0I+MBelUWsiALaFJi6tTX9Lac=;
	b=t74ZbbZkTuKOmnESFRHCxM8lnbczOINK+ExoTtm8qdO5x4uoMteoF+nhCk9zmCXHjulV
	 GpZrv0p9MzsD0ao635L2NIuanNyBFDi44plPj0UtfNqXsvSMNFpZkapOeCx2guAoJrs/X
	 Lz8rw/zazGNzEXzmQ9obRbLMO/5lIuXWKU4VRlGmxLdSUhE/OcjHfQuBq6aF9Fz+DKMNC
	 BdVdsF8pIIzh/h8dkAY6bjA152qjG+kwF15xV4ySmNWjB2PaXzrvGO7xeya9BsZRrSqPM
	 LFpplp/DdOTu5WPnJx8Lh/b3DUhFp0G5OOq3eOY5nB820SLOlKwaciVHqbTGfQlMy/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xQaIgFcZ;
	arc=none smtp.remote-ip=95.215.58.36
Received: from out-36.mta1.migadu.com (out-36.mta1.migadu.com [95.215.58.36])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FF71606A31A
	for <ntfs@lists.linux.dev>; Thu, 24 Dec 2026 16:40:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FF71606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xQaIgFcZ
X-Envelope-To: ntfs@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=zOeJNuKuCMHmbn7NwyVeX6ebi2d0zPehJ/oHZDSbx/Y=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798130429; v=1; x=1798735229;
 b=xQaIgFcZ722t7u3Acki80gnIg3ATXKOVfPwuo/JKmSwlShOwTpOOhAtYlfexeKC6ES1wLygj
 8Z07kGIeKMhlvL/iiSRGzvmb023IBFj5lLt08XzxERdmMxclFEU+AJvyA9l32cQX0d21BFPvmJB
 CTPnftrK3RVRGiLXIrYIHVEo=
X-Envelope-To: ntfs@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id b6b76b99b3bb041c;
	Thu, 24 Dec 2026 16:40:29 +0000
X-Mizu-Trace-ID: b6b76b99b3bb041c
X-Migadu-Flow: FLOW_OUT
From: baolin.liu@linux.dev
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v5 03/10] ntfs: allow vmalloc for large runlist backups
Date: Fri, 25 Dec 2026 00:39:49 +0800
Message-ID: <20261224163956.715504-4-baolin.liu@linux.dev>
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

ntfs_attr_map_cluster() backs up the runlist before merging an allocation.
With sufficient fragmentation, the backup exceeds KMALLOC_MAX_SIZE and
kmemdup() triggers an allocation warning. generic/299 with 512-byte
clusters reproduces this with both order-0 and large-folio kernels.

Use kvmemdup() because the backup need not be physically contiguous.
Both normal cleanup and rollback already support kvfree().

Fixes: 91709ba5d6d7 ("ntfs: protect runlist updates with the runlist lock")
Signed-off-by: Baolin Liu <liubaolin@kylinos.cn>
---
 fs/ntfs/attrib.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index 45c01b10a7..25c5ee9973 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -5605,8 +5605,8 @@ int ntfs_attr_map_cluster(struct ntfs_inode *ni, s64 vcn_start, s64 *lcn_start,
 	lcn = rlc->lcn;
 	clu_count = rlc->length;
 	old_rl_count = ni->runlist.count;
-	old_rl = kmemdup(ni->runlist.rl,
-			 old_rl_count * sizeof(*old_rl), GFP_NOFS);
+	old_rl = kvmemdup(ni->runlist.rl,
+			  old_rl_count * sizeof(*old_rl), GFP_NOFS);
 	if (!old_rl) {
 		err = -ENOMEM;
 		if (ntfs_cluster_free_from_rl(vol, rlc)) {
-- 
2.53.0

