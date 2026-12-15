Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797319572;
	b=jP+U6MVmkYp6SaxBxQm5Qz9AyCHZ1QKa8XLeDaD3O5ztJXWxErlM2jjv86wFGnWkTZIO
	 fTpVg/ryyciPFxx4+Ta7Rk6MMRsZCKEiVFNI639BNHWtKphPqHzQc9HLpj/dt9hXn5P5C
	 CbZf5NBfpM1bxWWdusfd1aIkIAghdgui2S+LtFbSV0cKsHd27NVPXU9CoI+a77BpuQzOj
	 yB8gljguIg6Amjjkmr4oAooNneVjE696UrwQVey8xzNipI4nMpAuQC9GVDVNYx8j1HqQa
	 HvdGGszQkU6qlonzZsMd8Ac1SwqR5QHHCbrIUFeyVYNjtLr4dWClTUz40mEncFfqdZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797319572;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RFqVO+psRMlyDDXPvl1qR78SZTqFPUEKZ5To118VyHk=;
	b=ITWPlm3TscpubFj+nyFbDX2fQvTeUiOBDPnc6vmQXM1bMTPOVRJBpFJhkkwrX1KArAcZ
	 tKB2fcoG4icAwKi+g2fpmMwgvdouZUs+Y8w/YM48muGB0F0ucczfys5UbYCDV6lu74z3F
	 3ayyF5emnxXlO3ibfec9/io/SSPRHVuAR4CTIpNFwN+d5RDm7O5GBM2kHb9j8Cei0ZpS2
	 RVsdYfPtBz9XbADtEXrqzc7xDulpSDTOwWK75Ivq9XZeXQ5TQasRkVL838SIs8MUK6Hbh
	 s7bpFhmE1ovT1Iq9+hNTYrMEdJKuSOYuN7iKMQ7GECreTbuOjjKhNmMzXebIkWIsmkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oOOrBu8E;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A34B9606A31F
	for <ntfs@lists.linux.dev>; Tue, 15 Dec 2026 07:26:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A34B9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oOOrBu8E
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-cc4be0e5351so228381a12.0
        for <ntfs@lists.linux.dev>; Mon, 14 Dec 2026 23:26:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797319571; x=1797924371; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RFqVO+psRMlyDDXPvl1qR78SZTqFPUEKZ5To118VyHk=;
        b=oOOrBu8EqNC7xTlQuZT5L0uPojjfKN1cEUVNUKByYiKNXJiLcdwNO0r+Ok+5MggUt5
         tly7tpmZdzhZdcxpmXdawUCirSrvPoza7kbEJplsro1EKxXBpm6WKvpjKz2JULCH83p6
         bjDcH+wQeHX9LWZ43jqtGT4li2shFOfP2WeKUSHocq4yVeCotEn0fw9aaYTZe+E9V7wb
         V8778u4R7inC8xzvjnEwFfxB9VewJdfCndaSK3f7ZFkL/eX267ut8fWE2vGQ2IBnoX0X
         /MX0RFk7gC0FYCYGk0YFMY4tzeo8gLqQWLOgjIkQjryOihfjCOPul4lMArBd8dxsFeq1
         EWlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797319571; x=1797924371;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RFqVO+psRMlyDDXPvl1qR78SZTqFPUEKZ5To118VyHk=;
        b=NnCAsmkzJhuU8q0zvilDgojL3Mg0bHPwrUoH7CcGX7deO4NlfxTR2fNhBnarUQ1BKh
         10HihTb5qKIbOb1R7rVzZZ4i9yZMh9XOQf8cci7x94uxKbXa+Zk6d5v4JUyE7iDrR6TJ
         SArMO649t03K6eH0diUPufOG0JXG+NpBO4y9OLQcUHPymO6FxMOg5qbTiN7pbzOEZoIH
         l99a6GrIfjnSXISeRyJOqI8qDZxlPqFpPhbfSA37nU55upIl63OuEQaJyVJPdVUOSCgf
         cXD5vitw7hy/Ej2eynVvKuyYNfmhK1TdofCulKSL+TiN3/S6E7ePRxqGI/YDsNJHyLT/
         RRwQ==
X-Forwarded-Encrypted: i=1; AL+hErF1x6h6fB1Ryq/kJwCOq6N3ZcjY6YID2pofQR+OnfNBk8T7M+oHoAwapL781Ex5v+pDdv1u@lists.linux.dev
X-Gm-Message-State: AB4q+uGQawHqA8BSXEpdvLA1U7KDD+KX0FUsQXQeFp+3SzfrK0FKL75V
	WZ2X4q4C9xPw6/DbzfxFOczJji1dHwHTt6nRaHBB6ToV8l/Xwfcb6YgC
X-Gm-Gg: AZFdTZc4ZPnOTUgKbUPy7WApbxjATyv6uspfN7QcGNL/AiWZ9CUG2N8d6TC+EIzw+Q8
	7o7WS1XDXRRmD1p7s0pdZIXCD92ZlXaBhQwfdAP3gPSV7H5BjTCIKK0EUFnk/s4AjS7Mmypwl7J
	73IxhXhlsuSBm4iBFG+bcz7jwKd986AlZerqV1P/AA/iMaV8mS4MWlu6ByoHSllTaRxK+wriMU6
	LYpOKn2Kz5qXNpnnjE2hZ+agWGXtINzKsEN+ClLkkoUmx4+Lvy72Hi1tuRoeOn7dIvV2v4D0592
	3ts4QUcoO2InTjLFup814VHqdb2yBp9e5ibzBFC7S7TsnZo5ZIQivA5gWVQGH6iFNhjjjR7A4Ei
	PQnwcernlaWmDpa4IKjK4bHwtsepDaAcUlUhZq5jTD/QDeyDqQzYpHeSBDaqHbwwA4OCT5DWvXm
	jOmxOrkeBIqXoHZPIHSvoxL5lRn256lr8J3ornI8nTiA/uKDK4MXNvr4hsuJZWUh5iN21IWmJ/X
	Mx9CxI/qxBecIqmPEZNj93bvri4tQYNLcDtlvQZ2Rq3ra09GsCdQS93cwVH+M1MKllu6/C01dWj
	HQ/upXQIPeEKP4EenPNMje0U08WPYGp7J0Pk0xkkx+E8gW7Pdk8ctR27/mjRCMN1txo=
X-Received: by 2002:a17:903:2a85:b0:2e9:460e:ca57 with SMTP id d9443c01a7336-2f4a929a2e4mr70921635ad.15.1797319570804;
        Mon, 14 Dec 2026 23:26:10 -0800 (PST)
Received: from osman.mioffice.cn ([43.224.245.178])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cfd1d0sm9392995ad.76.2026.12.14.23.26.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 23:26:10 -0800 (PST)
From: Zhan Xusheng <zhanxusheng1024@gmail.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: liubaolin12138@163.com,
	ernest.borowski.git@proton.me,
	ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	zhanxusheng@xiaomi.com
Subject: [PATCH v9 0/2] ntfs: zero up to a page that a shared mapping makes writable
Date: Tue, 15 Dec 2026 15:26:03 +0800
Message-ID: <20261215072605.3052861-1-zhanxusheng1024@gmail.com>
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

A write fault through a shared mapping can move the initialized size of
a file over clusters that were never zeroed, so they read back old disk
contents.  Patch 1 fixes that: the fault zeroes the gap first, as a
write does.

Patch 2 covers what patch 1 leaves open because a fault does not hold
i_rwsem: an O_DIRECT read that races with the zeroing, and a failed
write-back of the zeroes.  It writes the zeroes back in the fault, which
costs time for stores that skip ahead in a file.

Patch 1 does not depend on patch 2.

Changes since v8, which was one patch:
- Split into the zeroing and the write-back.
- Do not move the initialized size into a cluster that is not
  allocated yet; the fault allocates and zeroes it after the runlist
  shows it (Sashiko).
- Compare the fault with the end of the file using <, and take
  sb_start_pagefault() in mmap() and skip it on a read-only volume
  (Sashiko).

Patch 2 conflicts with patch 17 of Ernest's delayed allocation v10 in
the iomap_zero_range() call of __ntfs_extend_initialized_size(): keep
its length and pass &did_zero.

v8: https://lore.kernel.org/all/20261214080449.2666374-1-zhanxusheng1024@gmail.com/
v7: https://lore.kernel.org/all/20261212090157.2034968-1-zhanxusheng1024@gmail.com/
v6: https://lore.kernel.org/all/20261211072853.1659836-1-zhanxusheng1024@gmail.com/
v5: https://lore.kernel.org/all/20261208034021.349671-1-zhanxusheng1024@gmail.com/

Tested in a VM on ntfs-next b327e561ac1e with the free space filled
with a pattern first, 64K clusters, bytes of old disk contents read
back after a remount:

                                       base    1      1+2
  the example                          61440   0      0
  store at 300K, 4K file grown         61440   0      0
  resident file grown, store at 512K   61440   0      0
  store into a hole at 68K             0       0      0
  Baolin's failed direct reads,        2 of 4  2 of 4 0 of 4
  runs with old contents
  63 stores 1M apart into 64M          16 ms   321 ms 383 ms

With 4K clusters every case reads 0.  The truncate race leaves 65536,
200 gapped writes do no write I/O, and mmap, fsx, insert and collapse
range, aio, partial O_DIRECT and the short write cases match the base.
No lockdep or KASAN reports.


Zhan Xusheng (2):
  ntfs: zero up to a page that a shared mapping makes writable
  ntfs: write back the zeroes before a fault initializes them

 fs/ntfs/file.c  | 65 +++++++++++++++++++++++++++++++--
 fs/ntfs/inode.c | 97 +++++++++++++++++++++++++++++++++++++++++++++----
 fs/ntfs/inode.h |  5 ++-
 3 files changed, 154 insertions(+), 13 deletions(-)


base-commit: b327e561ac1e6a63d6a718ea05534089d68a1534
-- 
2.43.0

