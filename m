Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798799699;
	b=qmwtYCvGquD069RAYS9/CIpZKINHlofPZ/DchxOAy0UtrZbsuCK95jNScpOz2uf4D6Vm
	 pkw4oBDcEdWN37w5OWtNYPJo5X9n2QcMeQctfSnUxaVTZ2Q/xHokAve3xeXC+TeoZr9I2
	 dh631jAk57+qBCjyaJp8DYq3QpxmNJ0H7XWobKpiAOefu/NItsLzTGOw3QVo7JMZKpR7y
	 X53kfDhd1vyklp1I9fwR8FaJIlrx6qyOeSeqZg0Dckzz2qzu7c/8ISOqLRej/atbKjaUO
	 7Xv8/mJPekq1o39VNKrpqmKZtbPbJde5UekyZLv9dqft8jvFYB8JDDL7wn0rO14CwKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798799699;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=u9rfLjICa04eF0r+osWZHxkB7TXMImx7lfhk29aGh/M=;
	b=A4dpENR3jWC3KlZKGobUXM0pwZe1U+cJWUqDoOXWD8lDPOUZHkh25/y8qFtlLYs+Taam
	 3BZ6a/2kxa9/xaSHEPJIQc/KSUb2gV+Oa75n1SWY4JkW9BJclRwxNMoaAMcBfLokbRBsa
	 FIQA/XRmKt2UY7QA9ywMix5Vs1nOcqm6BPoekQYU3a+B5H2gbkP0VyFA/F+3p2avjs62j
	 nx97tZn83UbMbWgwQKm5/LXw9+Pb0qr33pEzbdGGe5V+Mluc6hyUcl4oLxGbfzFmSbS5R
	 7KDOCo6/RlRIZldKq5mvLwQ0AevDWtPgMtK04dqbD2icPdBDjvIwmiryiAmOUMZjIHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=c5Kiw89E;
	arc=none smtp.remote-ip=95.215.58.211
Received: from out-211.mta1.migadu.com (out-211.mta1.migadu.com [95.215.58.211])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96BC3606A31F
	for <ntfs@lists.linux.dev>; Fri,  1 Jan 2027 10:34:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96BC3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=c5Kiw89E
X-Envelope-To: ntfs@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=V/AgFEs4Smld4UQkBLo6e+sk6pyxE3BsHMRcMTMcGL8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798799696; v=1; x=1799404496;
 b=c5Kiw89Ep/GB/86otktLjYnRVVPET28d17aenz1Qehc/hb2UFtBcOxzcns4XowSsq+4lBSsC
 4SZbgTZVJcb8DRwdlyN8f6y9y9Eh+XnR/QJNxsrA3+y+dct2TG+XL2F7OEHt1s/mADDtJAcmfqO
 Ng7wvYjXeBhBTxu1BD0GfRd0=
X-Envelope-To: ntfs@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 71847d8086d0b2eb;
	Fri, 01 Jan 2027 10:34:56 +0000
X-Mizu-Trace-ID: 71847d8086d0b2eb
X-Migadu-Flow: FLOW_OUT
From: baolin.liu@linux.dev
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v6 04/10] ntfs: reset the bitmap search origin when abandoning an allocation hint
Date: Fri,  1 Jan 2027 18:34:21 +0800
Message-ID: <20270101103427.3388463-5-baolin.liu@linux.dev>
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

When an allocation hint is used up, the bitmap search restarts at the
zone cursor, but bmp_initial_pos was left at the position of the hint.
After the restarted search wrapped around, the zone cursor could stop
advancing, and later allocations kept rescanning the same exhausted area.

Set bmp_initial_pos to the zone cursor as well.

Fixes: 11ccc9107dc4 ("ntfs: update runlist handling and cluster allocator")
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

