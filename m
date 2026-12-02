Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796196292;
	b=3toqvntysH1zphJ6pfrJN2Bc33bB5SexaAKLx9GFiqn2jXMUTKROTPa1duDgCANOE9Pb
	 c5KISFlwCGVF6nU1bJH+H/Bq0YoPpklxQjRrqIVVYzTIL1e3iJWRxqT5eYsD8SFMs1S1M
	 MbF/wVgQ9DNX7EdkVBViRHr5Ylc0VqFx7zPkEuu/q1bwFvErugUoLaU7FjM6l3OyzhnLw
	 hy0Li+rxp4GrczKMosYXiR/pxenOnLSQAjU/b+Z7CwIl1qPsZAHGkGibwv7r38BKTyxnz
	 KiveE4CfaIr+TKlCASUUFqIapuZKfs7KmaUS9t6YT1OGt5Kdf3uDLcOUwrC9fXyh4Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796196292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XlM3yYUEGkgzIdcvRCkjsu8EAe1ks6nIspB62+s7HL0=;
	b=Gp7HoMavMeyAdIoObKUK8cJONoCVv00gMA6QiyQoZHz3EODeFquBgGiJ9xB189JJRY97
	 gNHGq4K9gVVFe3Uz9Ckq+MQbtOdb2t08NRbgkuGRZlXXxxBpCkitoCubcVHWquR1Fd7g/
	 3U3gkqAC/BB8U8Aan9PSe5Hc9p1WgqKYRDWMQbSamKd+8BaejmilIY8euslqceeq/F1bf
	 j2tZiS90fnHnaNnJwpJMXwKqGm7NbLdiLMPmiGq9SAOQGYTt97scqt2IvDZrd3O+aBp8Y
	 nBwAeVHgrEgQgKNH1QF8CjEuVYcgi+tgD57enJ3acNz76D3Cfduu3QejdGuBzRY7qRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HwzHoRdi;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D43E3606A327
	for <ntfs@lists.linux.dev>; Wed,  2 Dec 2026 07:24:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D43E3606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HwzHoRdi
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8c6c06b3321so10071644b3a.3
        for <ntfs@lists.linux.dev>; Tue, 01 Dec 2026 23:24:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796196291; x=1796801091; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XlM3yYUEGkgzIdcvRCkjsu8EAe1ks6nIspB62+s7HL0=;
        b=HwzHoRdiQQTZPbUBIzCOtEiDLv/0m7rMUZuGv4dzTwcbIlLJxu6LaHRO9td79SBd+S
         k1JQFMJUTCO+Mq/3xF+8ikrAq2ATWsnt0p5JJxRSLlFCVZm2c6YUiGeZKs+1PlImvQB2
         pAd5taKI40vxlBK/H65bwca04jgkTAPDt0A2xaP7+v1JDBGxvF44ZdSMw3hojqbpMim4
         /RZbqWeG7WMc/PfN23eCBXyVaKVzlo3OKt5R5Aaff7UWWrtb6IqCB5rtR1uhkN1DSXQV
         wSw0Ctl10dMrrQqC39E24mtRRkWc8bWgp6PsyuFfNJQ63sSr2T/6duq44bkCz5ZYD37n
         u/BA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796196291; x=1796801091;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XlM3yYUEGkgzIdcvRCkjsu8EAe1ks6nIspB62+s7HL0=;
        b=geoHLDHxM67zdGIbHen6lQoj/7VeTB/AIcIBG6vQkj8hfBGWfMwMnLsnEANogqf73S
         r5jd9uss3MzoLFmTU60P4bjEOKFisjsfbMQ8NCyy2ramv2wxZGjKYLzIta+LmRP6nEMJ
         FniM5FVfu5k9h1Qx08pgjLML+C2I2OUbmvd0p1z+s5Y3mh5uO9SQYr2O3l9t/xru+UcT
         2J8qqQTNLi74Nv7GiUXgNllpgJ2x0XNOgkVjrZoieeDitfewSLpdnIYcUQcH6BflLQXK
         9feqia+8a+Eo79uHqXP3Jw+cFTqkfhjfTe6gaJ1XZTKM+GUjoAD3VR9CD62qpBPiNqz6
         Thlg==
X-Forwarded-Encrypted: i=1; AL+hErEjIG/Nhv+MtX5FvGENUvXtPYm7FiKaMBQM9+BhfX/H5YxAkz9/L3fxaKIqEi1zmY8GQ1su@lists.linux.dev
X-Gm-Message-State: APuU4Z9xuiVgeFltSWIKcE4ghdH4hD6gwY9D2nGlkCx9P3BEcL3yJa8A
	+SWmZHRMJCLqs/YPf+C74dqkrd4e2qZ1rlQ/mRQy48VxAArDaeiEL/2L
X-Gm-Gg: AZFdTZd6TQ+hbNSfHfsWa/tIJkS+a+gwHHzppBYt64Yq90/xQfWqI41PGmabY2kuLl/
	5WjY6fIo6POdZ76vGjFIFi5tHtEaeh0J3kluc1rPf5OCLYf645wttIuwzTBnw4BujQR0cRcpyIb
	9dfgW1AYDBtP3umnhpjxlxymh+mxPZnzj8j0bsgFOejlcsItIZGjlq3iKrdqdzVQtnYlmnUg0qY
	NKc7AArJ0s96vd3I+f+7SCJkw99dHcEwlQD3awMDEm9480TMmvaEcf+ooPdX4rqoZkjrVfunVAg
	XH8Lhx22tJaM8KsdNAcIA0nAHQoi1Aizft3bN6YdqVpvdAWwOmMIlud+9ZF3QXv6+TRFWmEMSLc
	x1Y/ihjs8XKYbgaW+dkev6f4tsoEMNSp2sO2sP7Eur7mgDMOCpKpM/nHqcq3tdSnxLyF0++5cIP
	Fjuf7rFBBBJctxY1m6nmFPJ8X+JV6KHfskFtBY6u43/DEgC2EuTWPAWsBA0ttKg38LnYPxBa1DY
	jtXyr7PGzBYHEeNcBxoBm3lNmCBzaomZqt345kX8lp57tBLa6ldLpwXIkrbKHvXZh7HiRe2+/6/
	zV0Nse9fPzGNlIY21FxX6p0nYCUTr6ICEC39+jtRQwhIaqGGBaQUPtTKoRjNo70zduU=
X-Received: by 2002:a05:6a00:a01:b0:886:ac28:3bd0 with SMTP id d2e1a72fcca58-8c87ce3298bmr38220244b3a.40.1796196290873;
        Tue, 01 Dec 2026 23:24:50 -0800 (PST)
Received: from osman.mioffice.cn ([43.224.245.178])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c8707792e8sm21706602b3a.7.2026.12.01.23.24.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 23:24:50 -0800 (PST)
From: Zhan Xusheng <zhanxusheng1024@gmail.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: liubaolin12138@163.com,
	ernest.borowski.git@proton.me,
	ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	zhanxusheng@xiaomi.com,
	syzbot@syzkaller.appspotmail.com,
	stable@vger.kernel.org
Subject: [PATCH] ntfs: map a read past the end of the runlist as a hole
Date: Wed,  2 Dec 2026 15:24:45 +0800
Message-ID: <20261202072445.1975205-1-zhanxusheng1024@gmail.com>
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

From: Zhan Xusheng <zhanxusheng@xiaomi.com>

ntfs_read_iomap_begin_non_resident() maps at most the rest of the run
holding the offset.  At or past the allocated size,
ntfs_attr_vcn_to_rl() returns the end of the runlist, whose length is 0,
so the rest of the run comes out negative and is returned as the length
of the mapping:

  WARNING: fs/iomap/iter.c:39 at iomap_iter
   iomap_readahead
   ntfs_readahead
   read_pages
   page_cache_ra_unbounded
   do_page_cache_ra
   page_cache_ra_order
   filemap_fault

Readahead gets there when the file shrinks after the readahead window
was sized from i_size.  "ntfs: trim the sizes after a short write"
makes that easy to hit: a write that runs out of space is rolled back
to what it wrote while a MAP_POPULATE mmap() of the file faults it in.

Map the range past the end of the runlist as a hole.

Fixes: b041ca562526 ("ntfs: update iomap and address space operations")
Tested-by: syzbot@syzkaller.appspotmail.com
Cc: stable@vger.kernel.org
Signed-off-by: Zhan Xusheng <zhanxusheng@xiaomi.com>
---
Found by syzbot ci on "ntfs: trim the sizes after a short write":
https://ci.syzbot.org/series/9c5fb049-3646-4d3b-8f57-43553c5c1bb0

Tested in a VM on ntfs-next 329758f9d73b with the reproducer's image,
the reproducer's mmap() and write() in a loop of 30 runs: the WARNING
fires within 12 runs without the patch, in 5 of 5 boots, and not in 4
boots of 30 runs with it.  The read mapping of 19cc08c1a6a6, the base
syzbot ci tested, has the same code.  fsx (buffered and O_DIRECT), mmap,
partial O_DIRECT, insert/collapse range and the short write cases give
the same results with and without the patch.  No lockdep or KASAN
reports.

 fs/ntfs/iomap.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
index ce916707f69b..8124c5f62700 100644
--- a/fs/ntfs/iomap.c
+++ b/fs/ntfs/iomap.c
@@ -248,7 +248,12 @@ static int ntfs_read_iomap_begin_non_resident(struct inode *inode, loff_t offset
 		return -EIO;
 	}
 
-	if (rl_length && length > rl_length - vcn_ofs)
+	/*
+	 * At or past the allocated size, ntfs_attr_vcn_to_rl() returns the
+	 * end of the runlist and rl_length is not positive: map the rest as a
+	 * hole.
+	 */
+	if (rl_length > 0 && length > rl_length - vcn_ofs)
 		iomap->length = rl_length - vcn_ofs;
 	else
 		iomap->length = length;
-- 
2.43.0

