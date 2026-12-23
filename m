Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798010084;
	b=QPR1kJJqs2R5+vKTH8ke+5c/DknlsdW6AeJLFp5F7YOAvthZxh95ub8dA9EWY036nMUV
	 xaZffJkObLCUIHr23TcuhuubyWwCgTqNqkRWkI1rbFxTixOypppmyzKULrVj/TQrWH7ZV
	 FxvSbFZ45+TuBDu8Rvp12alGgw/qDlveHQqroEOyxPWQspPmifYUrArgdS7qDF/KE3Epg
	 2BUEw/zvG45ZdL48qvY+NCsZrmr8xlX4rYmlBMsmuES6dS+KQufph/lqrWyAiDY+/gbtI
	 ebU2+XID2hyXJKNjYVl1i4X5xirFMe6bo3FMj6aIrX0JbVSmGMKps0JtWwFeZsxDEJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798010084;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sTX+GXPgDhKluWg2rXvauFXRzLZH0Zy23/DxJ+tcZJI=;
	b=baD1S7ZcsKsj5oFpstiNZ96DOo5TXkVNk/xfgPW0rNgYEo4bsEkZgx+yTXrPQ/ARjZwP
	 5ArWm978K+oGufzd2fuXtS5gL8DUJtM8qG2Nj2HDLHjaPdpSBThI4l4bKUiuJsbb0tdfL
	 0u8Hj6dp3LaKL3w7/DBWRW6bTZo23Vc4nK3KkA4U/2PAUd3vcGkkGL6jk6Eb7wnKQ8M3c
	 bQXffDkqOoBxsQXx3OZaKW4GXh6ux+oZykzc28iZZ9i9mBmDCXru/mmuURey+GmOsC56O
	 9k3bcT7RmMf4st80T9freyUIErEyevGPwnYr0+g6xQRSL7sq+kq5iA7D3WwMSnYQM+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=bsnHcfWt;
	arc=none smtp.remote-ip=91.218.175.155
Received: from mta0.migadu.com (out-155.mta0.migadu.com [91.218.175.155])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E53F1606A31A
	for <ntfs@lists.linux.dev>; Wed, 23 Dec 2026 07:14:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E53F1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=bsnHcfWt
X-Envelope-To: ntfs@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=TODAuQYZwfVGf01c/hwzLov1+wmKAvrtvVq8ErbncBI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798010081; v=1; x=1798614881;
 b=bsnHcfWtgaG/aDcg6PBMO27Dc2RUHBvsPY2jdNfAARv3//rSchLXPkpzhxftIH5ufjpaLcoJ
 biHiSjdh/ypGWpAYkyqJcM7pU1krNeGJkkyBtNiBTiivlAIgnNDY1Y/mitHJASQyaqhyZDdlfd3
 WFPTL78jGcEMweBH0xQ2uZaY=
X-Envelope-To: ntfs@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 865e83848bb7d3ce;
	Wed, 23 Dec 2026 07:14:41 +0000
X-Mizu-Trace-ID: 865e83848bb7d3ce
X-Migadu-Flow: FLOW_OUT
From: baolin.liu@linux.dev
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v4 03/10] ntfs: allow vmalloc for large runlist backups
Date: Wed, 23 Dec 2026 15:14:17 +0800
Message-ID: <20261223071424.2567274-4-baolin.liu@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261223071424.2567274-1-baolin.liu@linux.dev>
References: <20261223071424.2567274-1-baolin.liu@linux.dev>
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
index ced5665ccc..6145d62531 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -5598,8 +5598,8 @@ int ntfs_attr_map_cluster(struct ntfs_inode *ni, s64 vcn_start, s64 *lcn_start,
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

