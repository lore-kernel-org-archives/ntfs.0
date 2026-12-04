Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796363723;
	b=JrIiuebj6fCbyRBjYGkwrm/FMp6STXHSmIdlc0zP84FNng1ZP/7xDqNCHCd5kTSuqsIo
	 QvsRh8nvUyYdURCaWT/+Nr0xXHFCAfM76gfC7t1nQUeZq/mNXkoSiFVDNSFWRvGZKTinq
	 TeayVP8XZhKZD0t+vfwXt+eBQEGYlYDyK/1y+WJVYMVSZrYvhQwIf1hjEec/M4gWgjtKl
	 Yoods7o/4I2uih3pvtQHvglQJGKl0dOsHV03yAJwpHsNdwO3mbHFv7Z6mNQqJG6jL0BKO
	 f347m5+twnEIZtC8+TRleIhPPH2Qp3lf2SZ7eHSl6nfypk3DxFJlgmK9ZfV3+oxbrkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796363723;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BHzipXsDAamxgBGVWnPMNFOQckzRTuxQyxAWoxFcgXM=;
	b=3ydCxn3AIgItIwlNoXMJLAoIM+JFaCvEXrbrSAd2Ytt4f23v499eCwNd5h2M+u+xeYvZ
	 dICXnmvJUlwmwna4AykaC2jFy89qbX6b7zkK06WBKPOimb7uaoFI45v1I+1Fost6iymO7
	 ydiBSqcNPL9KaA3m062FTSBSFu/gtClG+u1u7hmYfDynChFZ0cWdosQP71tsVxx8pnmxk
	 TlifWYBii9yNhyJRkdF3kFw71mXRQm8yC5oj03Kgwv+5RMMNO6pGE2thTng4VxirHCa6h
	 p4KFnDHUY7StB7ubSuSrln23xl/2n1lym7G9XcIZGOZo+FTxA5hHRgX940RH6VISsTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jj7x7gNx;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDFAC606A32C
	for <ntfs@lists.linux.dev>; Fri,  4 Dec 2026 05:55:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDFAC606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jj7x7gNx
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-cddc597d062so346536a12.3
        for <ntfs@lists.linux.dev>; Thu, 03 Dec 2026 21:55:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796363722; x=1796968522; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BHzipXsDAamxgBGVWnPMNFOQckzRTuxQyxAWoxFcgXM=;
        b=jj7x7gNxcKsjezlzlXQ2dWVqirL0hmgEorIaeLMpGbr2eoWLAouL47PyJYj6oJhJpk
         pMDXR5FyAgwSWn+STyBc3nW9ANi3GZ/+xlGzIvbAudvZPikOjp22sk8/mHuByiIOdoto
         EQ53sP5DRAXVRBy6qiszlZTDIe80R0emNFgDEwDarMF4uXUdBZQb2PgsNejFRqtMr4wE
         rnak6fi8DljIhBFM8CxMopHKEeOx9T8LcZf+6qwzZJaaBGIVcanHvZkCu121XVxaE8QP
         q52KsG3OIDvSVDtJ1YeMuDWI50l3l0EeOtudqzz7LZApJOTgDe3SL0nDcHvq9CFp1blL
         8eZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796363722; x=1796968522;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BHzipXsDAamxgBGVWnPMNFOQckzRTuxQyxAWoxFcgXM=;
        b=ewAdoyX/vg8M19BXbZx+xeUstcqZy+TSsiY2piNd6Be7MX/Cfl2F9Scws727HwHM15
         C6AgdEc24S4oS0uypB0SYv6VKA/M+QnikE4K67JE6nH3ydbgViJrYCrkAB178Ojg6N/8
         lO6UOFbxKPXHuLwBMDBHlHTVjZYvRVjXKRRSingjtHkT9whZSjiij9KCm4H0LSam3ix3
         MsBUnf6l4RdB3envD51uoQ5I8vaMy6FsL/1zqygyiPsVyCBYXbVGn4bH70c5r7NiQ2yP
         fBC7LVKh3Yi3d9gx/Pz57tE+0GICbMtZNpvl+xNV1aaNnc5s+4fWFfJipphW6G7IXQ/a
         L+Ow==
X-Forwarded-Encrypted: i=1; AL+hErGDG0ANYsGEegIfEM6e+MiUpINrI++UEDo+IpNf3/dal2mAkeiJ1CWunJ9vkC4XDAhRvkPS@lists.linux.dev
X-Gm-Message-State: APuU4Z/d0rj7Vwft8sbsabLPGmlzFKIhQ/Z6k7++AIRo6if+cTNH6+Ed
	dRKuGewv98HiA/+4zaDA6b8eIDY/yVnldLaudYoVBdnzXAzDueVGXQMx
X-Gm-Gg: AZFdTZfSUirzJ9KBJf3uYvu+QRvKNJhMiI1iumo4AHIoE8uF4k3eFgSjo5Q6xB7uQ53
	ZHeq5g46t6fCJlYc+ZfJ/rMSIUsafJKdE5MyG37zY0Q/ff/dNh2p7z23xYhsU4fIsrVlgF95Vzy
	Gpxap/3kFqMwfAorWD4UK+NFQfeZxuW+u/iChqxf7m0GIS1teCFD5CPjUD/0Ky9o38NeVbfrtO6
	LP4WzBM6UluIjLBNupbtLHkFyl8rSzW2r49gY+tmaBvHsBCtISL9crcktxupI1u32gBNoAfL7Is
	6mCzLBSyvY37K/qYn6OhbYFLvV/LN2oZEmj54XtQj5jludfvncAfdAFZUT1A8pUL8TXipsX8DY/
	nJdaDFiaPgS22rMgHCXo0/4k4e/A/xytI9HHAHtkriRsX5Q60SXbaf8ZEAtJRUXuEx5aWIkTtFr
	y1xYT4vNnPMDeT+XihuxU7DjlW8UJJMf6490jGBnylIW1M8uh9eaAEqfmpVA5AZPmlSvn9cGGmV
	1sqF5yXuVVeP42l6Jf0pc3ux7Tdx/D+REvTSV7vgp17nqhrrwwPMvY/mYGQeRE3/BBhzfBcuL/b
	HjGzX46T8Jao8Uas6UIyy+eyZV2TcGfhpe5KjR7MTSJW6V1DAcoHOrNxjYLyPWTns900hrmOzaP
	/8UMpIh87uc4wnJC1
X-Received: by 2002:a17:90b:4c50:b0:3ad:ce24:acfa with SMTP id 98e67ed59e1d1-3b5e063eb70mr860972a91.20.1796363722236;
        Thu, 03 Dec 2026 21:55:22 -0800 (PST)
Received: from hyunchul-PC02.lge.net ([27.122.242.71])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc16c86sm2094802a91.4.2026.12.03.21.55.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 21:55:21 -0800 (PST)
From: Hyunchul Lee <hyc.lee@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Hyunchul Lee <hyc.lee@gmail.com>,
	Baolin Liu <liubaolin@kylinos.cn>,
	ntfs@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH 2/4] ntfs: stop processing after a decompression failure
Date: Fri,  4 Dec 2026 14:54:40 +0900
Message-ID: <20261204055442.3619912-2-hyc.lee@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204055442.3619912-1-hyc.lee@gmail.com>
References: <20261204055442.3619912-1-hyc.lee@gmail.com>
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

After a decompression failure, ntfs_read_compressed_block() logged
"Skipping this compression block." and continued to the next block
with "if (nr_cbs) goto do_next_cb;" using the callee-updated
cur_page/cur_ofs. These describe the failure point inside the failed
block, not the next block's own start, so every remaining block would
be processed shifted backward and the unwritten tail of the failed
block would never be filled.

With cb_size < PAGE_SIZE, the only case with more than one block, the
whole read covers the single page containing the failed block, so the
page can never complete and processing the rest is wasted work.

Stop the read (nr_cbs = 0), let the existing release loop free the
unfinished pages, and return the decompression error. This also
stops the read for any error exit that may be added to
ntfs_decompress() in the future.

Fixes: 1e9ea7e04472 ("Revert "fs: Remove NTFS classic"")
Cc: stable@vger.kernel.org
Signed-off-by: Hyunchul Lee <hyc.lee@gmail.com>
---
 fs/ntfs/compress.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/ntfs/compress.c b/fs/ntfs/compress.c
index 86381ca2b878..eb2538b4c713 100644
--- a/fs/ntfs/compress.c
+++ b/fs/ntfs/compress.c
@@ -804,7 +804,7 @@ int ntfs_read_compressed_block(struct folio *folio)
 		 */
 		if (err) {
 			ntfs_error(vol->sb,
-				"ntfs_decompress() failed in inode 0x%llx with error code %i. Skipping this compression block.",
+				"ntfs_decompress() failed in inode 0x%llx with error code %i.",
 				ni->mft_no, -err);
 			/* Release the unfinished pages. */
 			for (; prev_cur_page < cur_page; prev_cur_page++) {
@@ -817,6 +817,7 @@ int ntfs_read_compressed_block(struct folio *folio)
 					pages[prev_cur_page] = NULL;
 				}
 			}
+			nr_cbs = 0;
 		}
 	}
 
-- 
2.43.0

