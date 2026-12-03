Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289270;
	b=VXZT/Bc7mgUnVBW70oP1Xl2wJe/jRfrG5j7th8+3fWuz07E1fEGubzuGvcBAOY7BUoRj
	 YdYSqjvrkVT5LnGdxjxiIwHNxVgvqQq78EnDjY2Z8UFLGyXA53tm9ZYyJtCIU4FeiWqy/
	 SnPrtUCeaAwSXgInxaAFr0Aftj4DpSspGP9lMAi2irrt49WFLqDWniikPzksryb3OWI5u
	 LkBvAcSYv/d69oTQLMmuni9wCTFgjsEHYomYFS3r9nja4+Wb/M+jInn/KbGVbUp9V/Fbe
	 sIWQAdOIFsue7W5v2nC31v2xJ9Es7dIYXmNWhxprb3i0b0/6o8zDWuJFegSSkaRrLzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289270;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GQYV2YsCADb3lXAU6QV+ktf6FliyAOs50PdAZPkmIvQ=;
	b=pyRsfqyPuAQyv3dxd9f7uKDuE0KoLiq1RQd0XAYAbiEwlDgVDM9nR+mdbXn2b8Ep3MF1
	 OmT0r229sgVijTZiDTmXPR8s+ZX2NA607SMDowJP0hzSZX34oYfs+23+8Mo7GTV7vjmBL
	 C1BbuYpgrSow84pzA1tNgGOdzejHrr13OJ670vlxVm0U1HvFMfxrNa7BrJug60KkFAcLH
	 wwL+ulzmxAt1OuykQiMy6YaPwf7JCjBkoRNbNcFfLPIYCmQwvP2et0Gjj9usTIJMNBfgz
	 prlFaCe9XCTEgNDPgTdaU3rnJ8iTkbsInt8F8/uEn8g0AfS+SoK1mI8ZRFWv6mecuTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="p/t5AA7x";
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6DBE606A322
	for <ntfs@lists.linux.dev>; Thu,  3 Dec 2026 09:14:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6DBE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p/t5AA7x
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4c84abcb549so2951001f8f.1
        for <ntfs@lists.linux.dev>; Thu, 03 Dec 2026 01:14:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796289268; x=1796894068; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GQYV2YsCADb3lXAU6QV+ktf6FliyAOs50PdAZPkmIvQ=;
        b=p/t5AA7xFj266faE+X6qHQybDT5IP1tDXVhiZXWpokXu76BQywjPDFuySRy4qn5JP/
         ha4AAhGm8wAtlQTTiKsxDQn5gW8AVHqhtyCoLzm3YP5z5eBwpNYRhcT1D5yjGCJtKJ0B
         u5zlzk7bkAZ2repFYK9kEemSPuetQMeHkudKH39ckR6IBlt3Ps4nAztQXTt9erKkD2qp
         7EioJfel3zn59j6bL6lhw4X7//r1zyN+1f7ss0gt09LMN1omUJGPDaOsZl/ZiVmEjQjy
         FmoKmwZNDgZA/wOB0q9OMwKXuevXlRv/FI4rx1LTfpaM+v8U5HHdAE+V4QcKhh67ty5C
         wboQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796289268; x=1796894068;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GQYV2YsCADb3lXAU6QV+ktf6FliyAOs50PdAZPkmIvQ=;
        b=PQHwSb7vHk0ZyZd8mE3GCLuwt0pcCKqnziOKwCq47Lvd/iEHB+BlJNbboScdCiEy6G
         U1BH7q+0nTK3DYuwmDbJGAceXzNewgJs4Xm6VWhMIolm8nm98eZ+ePUK9WRX+xJ61qw8
         fD6TQoxH7dSfHv57pPZB4g4jFR3gqSrGiOFV8dxVh9fcEQ1OD6HMndQkmLxgJy0hMagH
         7aUpspDj1h7lxPEYjPFNAqy894+MH2LDJNqffok7MXbj/wDG850YrG35AXW7OvP1kR23
         TGzBoQ/X0EheNfuOOlItxI02HL2K/tuDNnapLiYQ+6vxKLb00IMGJ1y821FowLOPQVq4
         xb/g==
X-Forwarded-Encrypted: i=1; AL+hErHZfLz8ORFlG3Y4EFCt0fMNl04YApcDpFG0YmL9buQBIUhjNRaYKWnz6ZHzpcVrS3r251Ht@lists.linux.dev
X-Gm-Message-State: APuU4Z+NV7XeasgH3OXRifzrXd4VcWQ7PKh3QMw5XfN6e1yCOWt0HG3T
	gaHW7lzyjvyy3xbMcSflsFQjSV74dsmYeduZt3POwJeNdp0fbhSDxryi
X-Gm-Gg: AZFdTZekCNOu1VmdttFuV29ieRrGTUUYBm5N+K5eO5rmj1LgMYqB0skdVqsdSoV46iw
	7asJrdRkPqJ7cLnG6nook5URF/Iv7/BH31HaR7FfHq6W2cdI+eoEw0bwhCSHHmK90vBIzqcMT2S
	uRMoxV9txCkGxKiYG2AlfnY60BQyXPkO1tnWDZ8Uzxcm0MgUwgMKla5Jde5MmDes+5VGHVNUtDs
	f2gW/f1qZTAAhZhcyjDwbxD4DVhNN4SSHM4Nlf6fFCjQtDYgHeruaQjgrdSAY9VgHPr9w7sOSPM
	dvGLgSBTdIvg+KNbpfrZ7iZWsn1mTeoegBeRz1Dlf6CJpFxt99ins46XxobZI3U1/bl5Cqge1+O
	lx8yKUhInDULhN7JeICQKRA1OXyDEXeXC8p+RiZ0EHw1f2UUIb/Em7RRoF2f5ltjR6JkwDRrCFB
	sEUh5MHVH2aWGv8NMcRM0+Z6fwCP9MiSbE4XXkgwzGkDUrhACWTbkkH0J3jTiz6qO/1+RkBEzMY
	OX1yhXtNinGaVE7rq7AhsMtfDTIeIMEzkgmGgiVV6kcf6G6f1RzpD70vq5F8KsKK5pjzO/X9nkl
	78iwm3xSamVjzEoJ0he4D2XzyQ==
X-Received: by 2002:a05:600c:6749:b0:4bb:5f95:c014 with SMTP id 5b1f17b1804b1-4bb8880f283mr840563745e9.19.1796289267311;
        Thu, 03 Dec 2026 01:14:27 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792c9sm60601285e9.3.2026.12.03.01.14.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:14:26 -0800 (PST)
From: koraynilay <koray.fra@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>
Cc: Baolin Liu <liubaolin12138@163.com>,
	ntfs@lists.linux.dev,
	koraynilay <koray.fra@gmail.com>
Subject: [PATCH] ntfs: fix negative timestamps corrupting stat output
Date: Thu,  3 Dec 2026 10:14:16 +0100
Message-ID: <20261203091416.158729-1-koray.fra@gmail.com>
X-Mailer: git-send-email 2.56.0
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

When reading a timestamp before epoch with sub-second precision, fs/ntfs
converts it from on-disk NT format to Unix format without normalizing
it, leading to the nanoseconds field being used as a negative number.
This leads to a garbled stat command output and violates a struct
timespec64 invariant, as documented in the set_normalized_timespec64()
kernel-doc:
[...]
 * Note: The tv_nsec part is always in the range of 0 <= tv_nsec < NSEC_PER_SEC.
 * For negative values only the tv_sec field is negative !
 */

To test, fstests' generic/815 can be used:

  --- [...]/generic/815.out
  +++ [...]/generic/815.out.bad
  @ -1,3 +1,3 @
   QA output created by 815
   1960-01-01 01:01:01.123456700 +0000
  -1960-01-01 01:01:01.123456700 +0000
  +1960-01-01 01:01:02.()*+,--00 +0000

Fix this by using set_normalized_timespec64() in ntfs2utc().

Fixes: 1e9ea7e04472 ("Revert "fs: Remove NTFS classic"")
Cc: stable@vger.kernel.org
Signed-off-by: koraynilay <koray.fra@gmail.com>
---
Small fix, which I forgot to do when I switched to fs/ntfs for the ptime
patch.

Note: generic/815 is currently in the patches-in-queue branch[1]

Thanks,
koraynilay

[1]: https://git.kernel.org/pub/scm/fs/xfs/xfstests-dev.git/commit/?h=patches-in-queue&id=32ca1b0b01931ae9ce35733bea8bae1144d1fac4

 fs/ntfs/time.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/ntfs/time.h b/fs/ntfs/time.h
index aeed195bdcda..99eceaf7b90e 100644
--- a/fs/ntfs/time.h
+++ b/fs/ntfs/time.h
@@ -82,6 +82,7 @@ static inline struct timespec64 ntfs2utc(const __le64 time)
 	 */
 	ts.tv_sec = div_s64_rem(t, 10000000, &t32);
 	ts.tv_nsec = t32 * 100;
+	set_normalized_timespec64(&ts, ts.tv_sec, ts.tv_nsec);
 	return ts;
 }
 #endif /* _LINUX_NTFS_TIME_H */

base-commit: 329758f9d73b0ec537302c23c0507bbb2d495263
-- 
2.56.0

