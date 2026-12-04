Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796363715;
	b=Bu/Ni907a5V4xHSbDkRYKuIa9JgWmOOxOTr/5eftLgid1T6e8GqjJcCMq/ZzmZjSVo2Z
	 CTPM2VRjETUzcpc8/gHcfkycs8sV685OAk++4FvLGNKIUgaDhyMCR3hFI4fFuNCiF5Pyq
	 kvfwkhepc56//W0t/Qqx9Ris2FAxe3cEYhL1RG8S/BF6dLbxigvMXhsXg5Q+/rJeI+eUr
	 YY4+FhLrs+xAki9YvFgj52EnH+SG+A3uT6/hzp8QyLVZBUa5bi7UbeYJnfx8ZggoUBrpo
	 u7ehu7ow0NaY8BNMRZONSw5VNXogdcuJFoSEamcY2qd874ITxwnjAMo76fliRHum3cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796363715;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CdKD52Tji8NKNvh/ye2izToehYW4tXxsr+fKelJWwkg=;
	b=EWQw3qg+pg6yp7RSHbE1mG0ygpaBJLtomaNqDiz8Cg5LRMCDdhvat/z9pL1mch/ufgTV
	 E82fZmEck5WzdR0vUUyxwxBXk+B4lDPaV1r9MMBUROS/AyY6eo5wJvuOoEbqxhDazqBei
	 W4CElC3iXFT+0DGsV53hs7S4ydZGSC0eha2J4v07MaLyv+zchAYCBennlFLlLQ2iMag9w
	 ZtwrehIcuW/0yiZk8VXurEZijrrHq1+jbJ0pnOT7SY3kUbfXu0vG5IYoUqWg5pjoGwZVV
	 PttjZ3MupPP9CPvO0FBtHC42Tk5JLHwYYl1y/T41InPXXnwC003tjT3dCXzZ2zlPxWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kNvbli8B;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F13C0606A330
	for <ntfs@lists.linux.dev>; Fri,  4 Dec 2026 05:55:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F13C0606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kNvbli8B
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ccca948203aso366950a12.3
        for <ntfs@lists.linux.dev>; Thu, 03 Dec 2026 21:55:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796363714; x=1796968514; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CdKD52Tji8NKNvh/ye2izToehYW4tXxsr+fKelJWwkg=;
        b=kNvbli8BU3ETDmzA75Igt8YME/nH5RZiCfnnj70r5Tk30kNA5QhYW6MGCu/5KaNZtD
         92uWepHKJArWwa4HmZkP5cIPZTXvchVWhRIOqd22we3EFM0peDRqXZ10Z5QRu2nYxtDv
         MoxSIYJN5ctiZtNggax65CJLx58iqFV2XBzSptzWoFIxfJadPh9b/vHyig1xYL0jRs1p
         ofDD2j/kMH6B6zD2zV5LtZXjGDcwB5FW3WQCWi33AqGhp+kUM29d10toVznoJxuCHgKg
         o+J3rSrHWiVS9NpB1Vz4xpLxDwOH/OrQCSFc8qNWU/97qZxvMjCSu2kjbf5ulU2xxXfy
         FROg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796363714; x=1796968514;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CdKD52Tji8NKNvh/ye2izToehYW4tXxsr+fKelJWwkg=;
        b=gqIYegpVfUXWECFFOsFE0PKo3xmhWnsSEsJN3tB/hUr67DNGhb5vLIAoDli66SmmbJ
         U9jaof7iYdJ/wG1bpxEYVnsCJJxFHTNnqvkkF3ZlVnvy+SYBPQlqnyjMRgZrtL1snda1
         xKVEc0QcjpY2oJXYKvuh+vy7PcQxUnXEpwEwPTAprQ7bfzOTfynokJaME0T025xXJZnk
         Q5nZL2vuincPh2yibZihhwDnHUhizZlBKcy1O4/57QQMFCotEUooCduzFUx6KGdbQf3B
         FjfUDFuAjzDH11JBUiiNidzhgUOC2VjuBlfzeZUp63tKboEh1FPfCbfQuQWV7EyzDxyZ
         fkCw==
X-Forwarded-Encrypted: i=1; AL+hErEB/E6BA/6Y6iG51YbFs3uRWkhm4f/Fq8CSyBCxpfD7eJU0MgPxRNTJmzVj4Pit0dXuQN0Q@lists.linux.dev
X-Gm-Message-State: APuU4Z98fh0drrUTOGHcoxBz7GrMHg12DGQiym3WLUd97spQyVv/FqsC
	o5MvKaZnkuOdSWvYKYG20F7cQkUqW++55ENB8P5McHX8XH/FzXmCEavbreZxuq19Uk0=
X-Gm-Gg: AZFdTZeQe0tpc/z8BwdG5tm9x8OpSLBRFZjP+TsgUshHY3LcPTGzJYgAx6vJonm7sDm
	KD+3wbbejtVlVyCUIsyEs4hVr4T42rfq7Eju4jQGIy0GoF6K1T01Mu1VDQoiUDgDUH+aGuGRIUi
	AsOEZo6+HXFsH4YfogmywkId9gjp9aOMUzvRWrhBQn6ZfBmwpTmaH8o5HvKNwh/W5CmGlmUtRdD
	Oam3P7e3V3cX2AEreKl/7DPC1+dI7RPAvWgCKR40W/28YppLGOB+9BlH36PR22+aFD62Rwa4HQk
	qOEzZnr1DeiW4PeTnIhshUt4GzTdLZOC8wr3Hd5JeerZH1jZpHnk6BA4jCjm0MmyrQAY87/0tRK
	Qtcqlfsf97xdft7xKHuM/9IHV5Lou9gZ0ezlMj1MzIwHwUinzm9z13LUd2FEFxS+u6YajqtO3Uh
	LMtIVPx2eb7PGKyNx6t42SpK9icXJVjDtXLhHrgISED9bcyZz4HOoHMPbtvPJ5YoGkxTuq/22HO
	FVDq9djsows09gcLc6peudO7+3uP5yas0XNEZIzkaVTDdF/7pfIya5g3JaGN7jmRk6M1XG/yGKx
	8Q1AkGUXdJ625gT8FNBvdOpgYmGgO+c+vKcLirvkqp9aeHJFjWitcbUBtygZ5+DKowcbGRlwM/a
	u5o/ENT+0aHx/qGlf
X-Received: by 2002:a17:90b:28cd:b0:3b4:f23:43f8 with SMTP id 98e67ed59e1d1-3b5e063db66mr703104a91.20.1796363714250;
        Thu, 03 Dec 2026 21:55:14 -0800 (PST)
Received: from hyunchul-PC02.lge.net ([27.122.242.71])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc16c86sm2094802a91.4.2026.12.03.21.55.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 21:55:13 -0800 (PST)
From: Hyunchul Lee <hyc.lee@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Hyunchul Lee <hyc.lee@gmail.com>,
	Baolin Liu <liubaolin@kylinos.cn>,
	ntfs@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH 1/4] ntfs: validate phrase output before advancing
Date: Fri,  4 Dec 2026 14:54:39 +0900
Message-ID: <20261204055442.3619912-1-hyc.lee@gmail.com>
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

The LZNT1 phrase-token path advanced *dest_ofs before checking that the
result fit in the current sub-block. On malformed input,
ntfs_decompress() therefore returned with the caller's cur_ofs beyond
the failed sub-block even though no phrase bytes had been copied.

Check the phrase length against the sub-block bound first, copy it, and
update *dest_ofs only after the copy succeeds, so a failure never leaves
the destination position past the failed sub-block.

Fixes: 1e9ea7e04472 ("Revert "fs: Remove NTFS classic"")
Cc: stable@vger.kernel.org
Signed-off-by: Hyunchul Lee <hyc.lee@gmail.com>
---
 fs/ntfs/compress.c | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/fs/ntfs/compress.c b/fs/ntfs/compress.c
index 2f11206b7428..86381ca2b878 100644
--- a/fs/ntfs/compress.c
+++ b/fs/ntfs/compress.c
@@ -408,9 +408,8 @@ static int ntfs_decompress(struct page *dest_pages[], int completed_pages[],
 		/* Now calculate the length of the byte sequence. */
 		length = (pt & (0xfff >> lg)) + 3;
 
-		/* Advance destination position and verify it is in range. */
-		*dest_ofs += length;
-		if (*dest_ofs > do_sb_end)
+		/* Verify destination is in range. */
+		if (*dest_ofs + length > do_sb_end)
 			goto return_overflow;
 
 		/* The number of non-overlapping bytes. */
@@ -432,11 +431,14 @@ static int ntfs_decompress(struct page *dest_pages[], int completed_pages[],
 			memcpy(dp_addr, dp_back_addr, max_non_overlap);
 			dp_addr += max_non_overlap;
 			dp_back_addr += max_non_overlap;
-			length -= max_non_overlap;
-			while (length--)
+			i = length - max_non_overlap;
+			while (i--)
 				*dp_addr++ = *dp_back_addr++;
 		}
 
+		/* Advance destination offset after the copy succeeds. */
+		*dest_ofs += length;
+
 		/* Advance source position and continue with the next token. */
 		cb += 2;
 	}
-- 
2.43.0

