Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.90
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797233341;
	b=cNfTlPRFYcNiDPNcFisCDod0veyUn4pdP7eAJRrqjaclrfdP4HGn3QE62vQ74dy/KQvY
	 8ujYnExxRKZ0AzYvFiPJCvZQJkC4GGcpLuM2vmCFMad6pm+LwV8u3MZkmFHbb3DQmYSKE
	 IfGmpeP9zIjOOzsTmYsyFRtRqgZhvUcUmaNAibrsfu4KxdHUW6xkGsERP4CFTAUs3tp9E
	 0ahOzTZIZKF6w+2BzjyNK5mYn6zI+13CQ/6jI/9BeSGkFiTCb01KwXJQv2sOEpUWqIdho
	 0E4huuHiieGDgc+6bzg58bvjgkkQm6vp41piXS60a6w44WAeDx3xJvLVfdNDQuXYmiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233341;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RCgG1qbYKzAVDY0Vv3rOvQNImDEKXOHBprHQhgY1q7M=;
	b=ftW+8E3+5bDHCYv91HougYiBr6vjn8XLbNfa7MZcPTsEP9m6Hjv1xH0Ed1NlCF1ePqDe
	 jtuyTBvqI2p/KJP38cphyEdWlwfU0KU3RTw6zUseWLZsDU+a2jAFKBuGv4hp+5R4EjSwo
	 HxquvFdl/CJYcoxmn+i9J9OLdYbd5gW6LfTHWp2KapjH0ts9ef+MVwdDgWXVoUdUkabWX
	 Ly9ZdIMbdDMDwF2S/keBPWti0+Cev/oRwlBFs1GB3w6suBMCefnmaGfNcnMLoGm0AGT0J
	 fNdal3PPw9tP53w/oewxmBfa2b+3oaJv3AT9BVI4Si0BhglYkpC/qbaQCtnuCOO1A3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rF+DURm0;
	arc=none smtp.remote-ip=95.215.58.90
Received: from mta1.migadu.com (out-90.mta1.migadu.com [95.215.58.90])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE02560A2602
	for <ntfs@lists.linux.dev>; Mon, 14 Dec 2026 07:29:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE02560A2602
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rF+DURm0
X-Envelope-To: ntfs@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=qyvw7ohQLTOKq5fYqC5bnhTb3RwgwZysRSBq20vPsOQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797233338; v=1; x=1797838138;
 b=rF+DURm0d6R1l35TFr7QTZxf/mL4Yq2H6BgmL68owtAKYcRJ+aNvRftnp57jNcaCdWWbbZnU
 6WPfl+LUJnHW1zzuhSnDU3dObNo6Xm3iIzGZ1Rlnv8AW3ieAqxvidgD+EIo2h1i4s/GHWRjcRJ5
 pw3wytz39nyYkLN6IBLhfIDc=
X-Envelope-To: ntfs@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id f2342d5c188dc79b;
	Mon, 14 Dec 2026 07:28:58 +0000
X-Mizu-Trace-ID: f2342d5c188dc79b
X-Migadu-Flow: FLOW_OUT
From: baolin.liu@linux.dev
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v2 4/9] ntfs: reset the bitmap search origin when abandoning an allocation hint
Date: Mon, 14 Dec 2026 15:28:13 +0800
Message-ID: <20261214072818.1026045-5-baolin.liu@linux.dev>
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

When an allocation hint is exhausted, restart the bitmap scan from the
zone cursor with a matching bmp_initial_pos. Leaving the old hint there
can prevent the zone cursor from advancing after the restarted search
wraps, causing later allocations to rescan exhausted regions.

Fixes: 11ccc9107dc4 ("ntfs: update runlist handling and cluster allocator")
Link: https://sashiko.dev/#/bug/linux-307af4d3-d8a7-4fea-98ec-7e5382fd3e91
Signed-off-by: Baolin Liu <liubaolin@kylinos.cn>
---
 fs/ntfs/lcnalloc.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/ntfs/lcnalloc.c b/fs/ntfs/lcnalloc.c
index 7e00016f42..fb2dc76577 100644
--- a/fs/ntfs/lcnalloc.c
+++ b/fs/ntfs/lcnalloc.c
@@ -547,6 +547,7 @@ struct runlist_element *ntfs_cluster_alloc(struct ntfs_volume *vol, const s64 st
 			    zone_start == vol->mft_zone_end)
 				pass = 2;
 			bmp_pos = zone_start;
+			bmp_initial_pos = zone_start;
 		} else {
 next_bmp_pos:
 			bmp_pos += buf_size;
-- 
2.53.0

