Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.207
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798799694;
	b=iYGTdlcfr4B0xfyHThVbmrz/IXNrcQQUR8ru0lcyngFGySQ+lKGLXSAD58zEFcCOIpJY
	 rBkjgdNMHvbB0wVR4k/VyBXu803riIf/9svgHC+Psw8Nj3yMYQIgushsKbw5alq9LP2kt
	 zL6XXIpn/jipkfWsAyY2bGP3FqQvNxsykUp/8vmP1lA2kPqC8TLD1VCJjNVAn/LsBkeIU
	 buuYqqxRvRdW2SjM7EuPeeDpT3uJSqEkOPnYb3aarIIO6tnrS0LGfh+QP8rkLBN++zK3G
	 sg1IUY8dbAHUvhdMBRIuitb66Nj8tnKWLejIQW4p/rNsyesK7HmABNb68xbW605QNjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798799694;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=I5x1bDntDbPiSUYpcHvil8mT+znyv7bewxPfk+Zhtm4=;
	b=QZBa48XRAI9Mn0zmv/sQQDQJAJzs68DCGm+ApaTaSH3DA1TCg6g45VQ1K4DAlFNEsHfM
	 a2nXreRa8oNBUNhlAk+zc52wqwFTR5YunPsqRH8dAZ/D4DI3Bagl3NHjVE+CKcYumQGp2
	 QCdLkcn3EaxngztoEScG22JfEgk9dsYzLMyQ8U92qyTsbD+GnAiU+SD49IvtMye0qXy7O
	 T+WOLWieoovhk4O+8AjZKg8xYK7BJ6JNQ9x3n1is16tgdEKQLkDIz91kovkz3VMZXnXHu
	 oGLyiYa9Q5shc6fkWxOI9fcja3OUjj521zXLzUHqbEXvuIXf3ymnn8Z1cNx/WzV/hOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=itqjkETR;
	arc=none smtp.remote-ip=95.215.58.207
Received: from out-207.mta1.migadu.com (out-207.mta1.migadu.com [95.215.58.207])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A7E9606A31F
	for <ntfs@lists.linux.dev>; Fri,  1 Jan 2027 10:34:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A7E9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=itqjkETR
X-Envelope-To: ntfs@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=71+V7+ER5wXindvRPa8Qs14PFbcBALofgUcaThLvKRQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798799691; v=1; x=1799404491;
 b=itqjkETRy1fyC5aTIijbZpOYycajX9qoCrzg673KVIDy5J9BaPQC8ir0u7S0WypBF22sFa/M
 KCAbxLSEO69zAabC88BW/M4S32nH2ho3AkMFkb3a1p2Tlmdo4BTZev5ncHStC++v2xop9sfC8In
 iy9AfR80Gu8KRi9vcT4KVT48=
X-Envelope-To: ntfs@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 18d9821b7f4a263b;
	Fri, 01 Jan 2027 10:34:51 +0000
X-Mizu-Trace-ID: 18d9821b7f4a263b
X-Migadu-Flow: FLOW_OUT
From: baolin.liu@linux.dev
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v6 03/10] ntfs: allow vmalloc for large runlist backups
Date: Fri,  1 Jan 2027 18:34:20 +0800
Message-ID: <20270101103427.3388463-4-baolin.liu@linux.dev>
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

ntfs_attr_map_cluster() saves a copy of the runlist before merging a new
allocation. On a fragmented volume the copy is larger than
KMALLOC_MAX_SIZE, and kmemdup() warns about the allocation. generic/299
with 512-byte clusters runs into this, with and without large folios.

The copy does not need to be contiguous, so use kvmemdup(). It is
already freed with kvfree().

Fixes: 91709ba5d6d7 ("ntfs: protect runlist updates with the runlist lock")
Signed-off-by: Baolin Liu <liubaolin@kylinos.cn>
---
 fs/ntfs/attrib.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index eb5559e6c9..154373945b 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -5635,8 +5635,8 @@ int ntfs_attr_map_cluster(struct ntfs_inode *ni, s64 vcn_start, s64 *lcn_start,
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

