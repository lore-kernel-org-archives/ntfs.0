Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796275833;
	b=PLbBICjJFnshQGFKRq0BVCkeKiMHaZbxwxgsncUjWhAQdSuyM/T31kCWJcdlOkP81pSi
	 d3DhpkEhyyma6uFf4zvX2zBf0k0voluR8W/FGiYH5xlsy6p7M7dj+VeUMN50KdTIPAa3+
	 83ePjf+rYK3CyEffxc2yD0PNnamCd0f1zqbwACPi+HlveJlFfKRmeOIe+l67mBUD1L9hu
	 nyJcNPWfupiinpKt/aoB2UT4T2CbyDfK0fSsfGGMws5cKPzUcpBw+tFJvyJZopjUPyvaJ
	 Ps5KPIrcwKoJLuoAdDPYbdxsTCgZniUsnvNzvbKxjtzuw1SeB8TtUFou2rM4sn3C9vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796275833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3dcVMgOx/s0sJWW2kOo4szLNoVxTlxhskpC7TrGyYuY=;
	b=PX45IY65yY1P8EtkvN5jE0RIdt00I65rzbtuGJDjpEJz+ZtZ3s8IroU3Rit7X8V9XKG7
	 5JgV0ZONe5C5kjN7pqKEOf0WQqJqct+O2iF7AJX6BbDaVvxRGrFnUc1tivnU5pPvOb9gM
	 jr1nDON38mkGkb1RsOx0uqEcJ+dqqjkLOjXLf8IZ1tQ+aRt023ZqxsRNxlRL0F98v6x9D
	 iJoFYa2UPCotePkjQEq52zB+/JS3acfoo0xYPsye7VnlAYEkaZSEX5UsYVn4E12+ETyka
	 tuIYwPEo7MH3mMhQY+1IaQdDVlPEGaO8tBvRasnU5cueXyil0+2RqwDrgmV8ZXc4gPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eVsu7Mru;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56FAE606A322
	for <ntfs@lists.linux.dev>; Thu,  3 Dec 2026 05:30:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56FAE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eVsu7Mru
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f04fab527eso104759815ad.0
        for <ntfs@lists.linux.dev>; Wed, 02 Dec 2026 21:30:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796275832; x=1796880632; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3dcVMgOx/s0sJWW2kOo4szLNoVxTlxhskpC7TrGyYuY=;
        b=eVsu7MrumWTo8qPBEPuleWVC+I6voSF1XmyFJIkzU4Pkvt1MmwVeW9Fftjrj2fOeAY
         hStDUG6oD7sBKpBtFPAmGPIG23Xba/bUA/HT89q5bdU3LT/oXidaQ+0HOdhUu6Mk8Swv
         tqTZegetlgeNP37TJVqCAI9jy2IbATzxg8v0MNK/WmhszxX2y9LFLKm+6hVWKXQjRsgU
         iccsAslYbHY9Rd1xSB/DbLT3E4U1F2NwIU65B0mwOa0FhQ25bOTKIpALBCA1nm+QL9kB
         m6GTDAG4yDmEYog5Gd6h9HZKx7RuReRW5/lZf4OOyGyJq08WWwTfW8M2D666RwqPvc22
         ld6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796275832; x=1796880632;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3dcVMgOx/s0sJWW2kOo4szLNoVxTlxhskpC7TrGyYuY=;
        b=RcW/FNjjjrYy0VTo+fpq+o2OguFOdQ8jlcRicYPe/bGhEZTeF9obe2875Oqw5JEZ0h
         aqvweTS/qNEanhpnI8RxcFfEJZCDwegarIUVg2vyhHbScTP2lKjmCpFTwFT/K/Mqi1hl
         FXqIXsbYJQ2S/Gb7aDo4Xqq7HKFq4mPzQr/YjxPzOWeakue+hHCW+DvDByHi4iC2RwAv
         cl/X7qPLwv5ad13Hdnw1LmkZYMpU8dzVmYmaPCOInNsvvX1MlR9GFOlsqEaxCECMV4N/
         hMEtWPEMMeSJkrHNkfb5yxe7PrH+RwCDHh+OIVCUtHiifhAVxvddvHnO8thty2DG3kSM
         N9tw==
X-Forwarded-Encrypted: i=1; AL+hErH4rwGpr6SGfdnbYyu2+CMn5APolC9W0eBKWo3lEUjUCuJTMQ1E/HfAU4dVb8CHz7C4YD1W@lists.linux.dev
X-Gm-Message-State: APuU4Z+F7UvQEHxSVIyWAtDA+8oTsjos1Ip2IxM2Nac68fSC724JMayU
	OcCIzg8Cmax8Z35ZBv/fPEtBc6oAdXgd/UXEea+QoCC8cQmZNXXSww4H
X-Gm-Gg: AZFdTZfcTsl7ky+FSQN5Q2cpPSSEgPWlgyasefMkhuZ6gZcnhUFpUY5W+O7Q5nfdk8B
	P8C5V+NjT5wsepcsJIujprs34kRsqkBE17i9fcLCTvEnS5wWojo/1h316A6Hb2JO/EaaTpN/AJD
	qsUGAaIgxxhCLFurIad1PDFvnfEvqF4QTMv+eiAA9KENUDvViHREJJBeNFM9ngGjvT4eF7otH3w
	lm0m5Xb/rbDVBHvpa+VsNfbE0RpHfebhM3d1j0G4e0GesRDRq0W1ROP74F+S35TeF44wTJrYJfC
	Anh5t6XG0UKurBwMsA+yYbcze8pIKLVk+zwaqyTloMCzk9hxHd5qxYledLo3QvSwkwz8oBx6Ln7
	/J1QF0L4/I7EnZYoAolJDOVDj9JpFfRXB3UCxwTjDAujZu5Cb45uZZ4IWlCjW1oWFu6kGd98YXm
	Yc9/kWrr5nOWZXgf3y7i6rqr7WPaqY3S1QTYgmE7ptO55v7/fTanY3+4nBq3JLtnVL6kW5KCr9E
	JZRHcJnKc52uYnit5O2mb6uncKSEAKkjN+Gi9WS+dZnNxZf1JBQXxkOrVqreeEAvK0kpdp8Azrl
	q7k54a3I/t4yL0fqbhfOwPbBlcJP4u2dl9U=
X-Received: by 2002:a17:902:ec8a:b0:2e7:4a2f:68e6 with SMTP id d9443c01a7336-2f03f2160bbmr498560335ad.39.1796275832537;
        Wed, 02 Dec 2026 21:30:32 -0800 (PST)
Received: from hyunchul-PC02.lge.net ([27.122.242.71])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f04913a77csm205731015ad.34.2026.12.02.21.30.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 21:30:31 -0800 (PST)
From: Hyunchul Lee <hyc.lee@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Hyunchul Lee <hyc.lee@gmail.com>,
	Baolin Liu <liubaolin@kylinos.cn>,
	ntfs@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH 1/3] ntfs: bound LZNT1 input to the bytes actually filled
Date: Thu,  3 Dec 2026 14:30:07 +0900
Message-ID: <20261203053010.1836576-1-hyc.lee@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The decompressor is handed the full cb_size although only the filled
data plus the two-byte terminator is valid, so a corrupted sub-block
length can make it consume stale bytes from the shared compression
buffer into the page cache. Bound the input to the bytes actually
filled, including the terminator when present.

Fixes: 1e9ea7e04472 ("Revert "fs: Remove NTFS classic"")
Cc: stable@vger.kernel.org
Signed-off-by: Hyunchul Lee <hyc.lee@gmail.com>
---
 fs/ntfs/compress.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/fs/ntfs/compress.c b/fs/ntfs/compress.c
index c7c520d31c53..d08abde85f58 100644
--- a/fs/ntfs/compress.c
+++ b/fs/ntfs/compress.c
@@ -477,6 +477,7 @@ int ntfs_read_compressed_block(struct folio *folio)
 	struct runlist_element *rl;
 	unsigned long flags;
 	u8 *cb, *cb_pos, *cb_end;
+	u32 cb_filled;
 	unsigned long offset, index = folio->index;
 	u32 cb_size = ni->itype.compressed.block_size;
 	u64 cb_size_mask = cb_size - 1UL;
@@ -670,6 +671,11 @@ int ntfs_read_compressed_block(struct folio *folio)
 	if (cb_pos + 2 <= cb + cb_size)
 		*(u16 *)cb_pos = 0;
 
+	/* Valid input is only the filled data plus the terminator, if any. */
+	cb_filled = cb_pos - cb;
+	if (cb_pos + 2 <= cb + cb_size)
+		cb_filled += 2;
+
 	/* Reset cb_pos back to the beginning. */
 	cb_pos = cb;
 
@@ -782,7 +788,7 @@ int ntfs_read_compressed_block(struct folio *folio)
 		ntfs_debug("Found compressed compression block.");
 		err = ntfs_lznt1_codec_ops.decompress_pages(pages, completed_pages, &cur_page,
 				&cur_ofs, cb_max_page, cb_max_ofs, xpage,
-				&xpage_done, cb_pos, cb_size - (cb_pos - cb),
+				&xpage_done, cb_pos, cb_filled,
 				i_size, initialized_size);
 		/*
 		 * We can sleep from now on, lock already dropped by
-- 
2.43.0

