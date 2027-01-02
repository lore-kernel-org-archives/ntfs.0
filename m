Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798895661;
	b=wqXR6HfM2HRLLcwzlkESJ/0Scmh72jtNwP02E+SFkWNmJfR5SN/f4nkF7FHAgof5MqN9
	 4mgTVsBtPIGJ2uQhHvgRjqErGFcEjzCh0f9wjXGrDg9AhlJttO8O/JcoZt2oTKzQMSTjZ
	 6PlKZkLlI0Z5yhxpp+/JS+oACvKDUrxxHGzgNLQb4PIo8NkDC2n5OzgQPtF6HxatOtBaM
	 ii45dEKqr+wmhDRGb7KZc3Yb55HpiT+zC+50sBNKTx2QTtpldZj+jLba3w/0GV23y+8/e
	 XPrnNOJnW44ER5oxr0w5eh+FSwwmisHFJxV+knSEYuQ09duBYS2jlyfc6wOlCpbDiSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798895661;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=u9rfLjICa04eF0r+osWZHxkB7TXMImx7lfhk29aGh/M=;
	b=JfPA5IVzc1Nbp+QLM/W6RNa+QZ9RHVarAV4ihj2SZMDkcfGbhR8qcuJZE7txRwiJsLmr
	 s9pFVLIByaYZ7m2/DBe45cronBwWX7/gku3io/ZY7b+2p3xoONv/7aLR7k6RXAAJuZS0P
	 85fanPYtw4UOVxbzlqoA2up7nUA/9WPwScDAipvJKbD3MzxTQfYDuLx0caAlPvgyzqCKh
	 Uqkh45YBrG7gdM51vaaVVwRcW1NbI0SICTC5yxURpSI2zHWivy8QW1fZAtMhhoYanj4ts
	 +LmHbHBCHKXr9a/3lBeZrJsjHDwY/1wkSYY7W4QQKc5btZpQ+HPDozvqFFuToWgc1yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DgXfAasO;
	arc=none smtp.remote-ip=91.218.175.138
Received: from out-138.mta0.migadu.com (out-138.mta0.migadu.com [91.218.175.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E52EB606A31F
	for <ntfs@lists.linux.dev>; Sat,  2 Jan 2027 13:14:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E52EB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DgXfAasO
X-Envelope-To: ntfs@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=V/AgFEs4Smld4UQkBLo6e+sk6pyxE3BsHMRcMTMcGL8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798895659; v=1; x=1799500459;
 b=DgXfAasOzb9t47/6fPC4aUQwx6mSiWNYgk7fTdJ5AaUJFy9lgUpFoFZnGo3y16JADolwhi/y
 gN37rnK6Mg8QKXNGiMitoEEwYolj/kxyjTSTg5H6lCP/aQpDFMoHCMCCouByJhOh9Qik+gf6aEk
 2maQJPb39rB5YO2s6mkreXPI=
X-Envelope-To: ntfs@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 96e4b51a7e378ffc;
	Sat, 02 Jan 2027 13:14:19 +0000
X-Mizu-Trace-ID: 96e4b51a7e378ffc
X-Migadu-Flow: FLOW_OUT
From: baolin.liu@linux.dev
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v7 3/9] ntfs: reset the bitmap search origin when abandoning an allocation hint
Date: Sat,  2 Jan 2027 21:13:44 +0800
Message-ID: <20270102131350.4075350-4-baolin.liu@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102131350.4075350-1-baolin.liu@linux.dev>
References: <20270102131350.4075350-1-baolin.liu@linux.dev>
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

