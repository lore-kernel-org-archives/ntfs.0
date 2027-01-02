Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798890624;
	b=tfqxs8jZPjUb1J6MUQhIp05ihievR6AFunG6dhY9mu1gVAuxM6C4e3Jngtir2bbAEjfk
	 5XALIijJ/iq6xJolLueu0eoH18pE9JjhH0pb3UJFd1aUANWivzybNwrNoAfJ+Y4ajko77
	 bxPFqlMRrzhmawS/Kca40HWKpU3hr5ERscB34w6tE3YZlq1x2l/HBlNqXceQU3P6wYDSN
	 Jp9ziFtP25iTE3ikq5emwuWTeh8Yp4GeWS7knQ6HLQDvyZ27o+90RGxDi9d38V4XRRLEc
	 fMSqInOmpOKqtEoq1m6Wny0dy7RKRxcpJj8y8sqzaQ3qFhkRwAhaAoK4T2eZ0HHI1tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798890624;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3IJmWmZ0zIU9wZbnfSISFXzkFQfZbpQebKNl0n+DQuo=;
	b=3MKFlstIPzVU4TRriGvr8rYRLJSNkTJpezQbniGV/0KdlDVHvF6VhP7wIs+kEjlL72r9
	 yVVZsPSKWV1pVnue/xG08Sq7Knh1JzwC5mLjQjybEkAuaWEpqUka4rF7mnl6rY9vh64ZQ
	 o5CzuwZkIg4qmEewZ3OvwMlREo7uThqQSyXHR2vaO4q6BZzbVdb1vmUe1zKcdo/Fq4cGj
	 fgyrR3M8YAKDVHMaAhhqJtxx0yNg7y9gqCI9cL66hOuJSEINL0Vsud4ISaBBRbhxt1H/E
	 JpNgEL61pAXCzvZYjgCwe+qUBJZ8ayKnDWNe4dZZTG6TUrK/GJIvMNj6y0e5pV59xhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iZDUZoWm;
	arc=none smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEA54606A683
	for <ntfs@lists.linux.dev>; Sat,  2 Jan 2027 11:50:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEA54606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iZDUZoWm
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-5608e3fb9f5so116413331cf.1
        for <ntfs@lists.linux.dev>; Sat, 02 Jan 2027 03:50:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798890623; x=1799495423; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3IJmWmZ0zIU9wZbnfSISFXzkFQfZbpQebKNl0n+DQuo=;
        b=iZDUZoWmdB8EL0+QDc7hgMxBAG+ZRlPfVqO0BRu/sTk3SkGZeDIqMRzRYV4cnWpSZq
         O4IDRZxjX4GUIyVzPKeCMOPvphpgMJzHY4Tt3ugSQ/gR3qModRWp43ZSyjVUsQBoc+CG
         v43/JVqj+qw3K65yj33dbXPZOKAIqZ/3zVmPLnEeHI4wLby9jxAPrDCb9411YGM3b9vk
         /ABCthyVytx8DWVhm09OqxvyCA8nogAieJKewNuo7OY3AIfRg96/ntCCSMWJcSYdIEIl
         8XRrAvF16jSX6oAUct4f1ujn0ZJCZFLikJyuvC31t7C+P6mgIlbSi74lDynoSxYCe3Nx
         VjIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798890623; x=1799495423;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3IJmWmZ0zIU9wZbnfSISFXzkFQfZbpQebKNl0n+DQuo=;
        b=hLEuzQcdUedvGIdW4gRag6t0Bd/oeFt7CXNjrw3RjT7zouNA1ikh8BbrF1xnje7vo8
         pB2itbofT4JQ93K5GoySGimByBIe0jodd8arlUQaBLbv/b7LBMT0WQgrKhA+A4rC4kiZ
         vEANRCqvfZgwng/p1UDv0GN5jr2z9FVL/8ILoE32AKJwcGQoBp3nCTWenvWA1XnZm5Nj
         MxERnH1sXvPqqcIr47Gw59+1B4m3GH8JZ300bdvZhgag7BgDiFIdfcqyNectAK4QiI59
         4Ne/mV3GZW3x7/O1jeKl1cKRVEgaDm8s5wUIk8KD2GwRxcXAuLdQHef316Jq4pkbbwVT
         VXYA==
X-Forwarded-Encrypted: i=1; AL+hErG7AsGhzl8sROORKaqB77nhWA8DAGo693PrWS446pj0fjrfnURHBjur/1rcKw62FpROjuf1@lists.linux.dev
X-Gm-Message-State: AB4q+uH5yIWkduPtC1guXF81IMVa9SZtpghPDxdHkC0aNlraWL6LK6st
	MQUS4Tkh9xVm/gFaiMM9thyy9N3pnrguX9pcf/qfMDVESRQLt1LGrwbA
X-Gm-Gg: AZFdTZcogDlOMlA8NPiQyijEcnQ43EwxW7i7mtQa4lD99qNhpdjJYUxoZbSBdSWGH+Z
	kUhc3b5Z14MB0FGy0dNbgejnAbGhf/pFOxtZYXJKJy9mU8qjF+pKuN5QUdV7F+GXEk28vEKu2jR
	t8Mn+9HPXkEZW/ddyL//FMeg4Ra9A3pUMuUzgUpXrv311JVaTuQLLPaj56WDCf7FlgGX6hIDVG8
	aFFBAvKgLZLes1wR9tFevjt9J3ygLa30W4hf2LINEycQf8SgHF10efzAc8zda/AumywtX4os/P0
	VKlosjUU3wgKXUsrkBi3dqmIXBeofaCFHJS40UXLvwH7IWCjoK+5+b9WawtAoh/uUYbO4q2LtSF
	6NSSGvNsaYe/6LzeR9ufaKLyubtJYc5Cje33qCTWSUGLTVhqX4Dafvnb7P8XsWuEZ4HHQiwTrra
	AtaeT3+RfxCu/+aEcRZffPfxSoKX6WUjX93+a7nmtVUDIQFRi5db29Ii766w6J35vzrUxp5NQ7U
	DSFeCh/mquc4SQM85wbhr8L7D/rcVjObPW6xLb7iqnYBr/pBPF2f0nTKtgVsdwTViejVfL39cE9
	5r5bmRwAJs5ANh8+nGIqbpT1PGiWUW/xC6H6SdPACPcFBmEIyJUw/88ZvTP/oeMx0V7qhQtHj7m
	zuq1ajTad0trsve1nQ7Dm4voSwr6YmpndQkjPNoan4lNQe3/jt+wZf17chC6nv/aV7IZZMIlSBd
	twa0AWiGk7cHbuRC36HdrLongLcep0
X-Received: by 2002:a05:622a:1789:b0:560:71d3:da90 with SMTP id d75a77b69052e-5608f46fd2emr614013071cf.53.1798890622754;
        Sat, 02 Jan 2027 03:50:22 -0800 (PST)
Received: from battlestation.varone.cloud (pool-100-38-106-31.nycmny.fios.verizon.net. [100.38.106.31])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a63b11dsm335777591cf.7.2027.01.02.03.50.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 03:50:22 -0800 (PST)
From: Richard Varone <rich.varone271@gmail.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: liubaolin12138@163.com,
	liubaolin@kylinos.cn,
	ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/3] ntfs: lose fewer old files if the power fails while a folder grows
Date: Sat,  2 Jan 2027 06:50:16 -0500
Message-ID: <20270102115019.3681656-1-rich.varone271@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAKYAXd8orJfSG4-Snmk-YjRzUrrZeDTB_GmYkJUZfYDGvDQaiA@mail.gmail.com>
References: <CAKYAXd8orJfSG4-Snmk-YjRzUrrZeDTB_GmYkJUZfYDGvDQaiA@mail.gmail.com>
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

Hi Namjae, this is the patch you asked for, in three parts. You and
Hyunchul have had the script since 2 January. If the power fails before
all of an index split is on disk, old, synced files can be lost.
Patch 1 writes a new index block before anything leads to it.
Patch 2 writes the mft record before the blocks of a split index.
Patch 3 makes fsync() return write errors of the parent folder. If that
has extent mft records, it also needs my separate patch (see patch 3).

My questions:
1. A create now waits for its own new index block. Is that acceptable?
2. If that write fails, the create, link, rename or delete that needed it
   fails. Is that right? A delete can then lose another name, a rename the
   file it replaces.
3. Patch 2 is over the 100 lines for stable. Do you want the series there?
4. In place of patch 2 I tried writing the mft record and the parent block
   at each split. For it: while a normal folder grew, no old file was lost
   in 5356 disk states (one run). Against it: 20,000 creates at 5 ms per
   write took 13.5 to 13.6 s, with this series 4.7 to 4.8 s. With a
   non-resident attribute list all 5000 old files were missing for 24 s
   (one run), with this series or none for 0.02 s. Which do you want?
5. I send no flush between the steps, and have not tried one. Do you want
   it? If a drive loses a random half of its cache, 28 and 32 % of the
   tries were bad, unpatched 67 and 64 %, the other way (4.) 26 %.

I recorded all writes (dm-log-writes, disk images in RAM). A program then
looked for 600 old files on the disk after each write. "Bad": some were
missing. 4K clusters; rows 1 and 2: two runs each, totals rounded.
                                 bad states (of)     longest  most lost
  1 2500 files,       unpatched  3352, 3421 (5067)     26 s       600
                      patched     115, 117 (5370)    0.05 s        87
  2 mkdir+fsync,      unpatched  994, 2431 (12800)      8 s       600
                      patched      39, 23 (12900)    0.05 s        87
  3 blocks reused,    unpatched     10184 (12636)      26 s       448
                      patched         630 (13440)    0.07 s       433
  4 row 1 with 30     unpatched      3824 (5145)       52 s       600
    writes per second patched         155 (5832)      0.5 s        75
A second test, with another recorder and ntfscat as the checker, gave 4995
bad states of 6698 for a load like row 1, up to 26 s, and 46 of 6894 with
the patches, up to 0.5 ms. But one of these 46 had lost 438 of the 600
files.

Worse with fsync() while a split waits (by reading, see patch 2): a delete
can lose an old name for good, and a folder can be unreadable for a while.
Without fsync() both could happen before, too, but by chance; now the
record goes first each time. A refused record holds back the index blocks.
Still as bad: some splits into a freed block, names that a delete moves,
new names after fsync() of their folder, and a very large folder (all 5000
old files missing for up to 1.1 s; other settings than in question 4). And
a file that a rename replaces without fsync(): for up to 31 s neither the
old nor the new one could be read, with and without the patches.

Cost at 5 ms per write (simulated): 20,000 creates do 868 synchronous
writes and take 4.7 to 4.8 s, unpatched none and 0.2 to 0.3 s. Moves into
a growing folder take 4 to 7 % longer. While a large index goes to a 5
MB/s disk, a create elsewhere took up to 4.0 s, unpatched 0.1 s.
Tested only in virtual machines. xfstests: 277 passed, 66 failed, 3 timed
out, 360 skipped; unpatched 276, 67, 3, 360 (generic/411 differs; alone it
passes there, too). Patch 2 names one lockdep report.

An AI assistant (Claude) found the problem and wrote the code, the tests
and this mail. I asked it to find out why old files are lost, to port the
fix from my own copy of the driver, and to test and review it.
Thanks, Richard

Richard Varone (3):
  ntfs: write a new index block before anything leads to it
  ntfs: write the mft record before the blocks of a split index
  ntfs: return errors of the parent folder from fsync()

 fs/ntfs/aops.c  | 96 ++++++++++++++++++++++++++++++++++++++++++++++++-
 fs/ntfs/dir.c   | 14 +++++---
 fs/ntfs/file.c  |  8 +++--
 fs/ntfs/index.c | 32 +++++++++++++++--
 fs/ntfs/inode.c | 29 +++++++++++++--
 fs/ntfs/inode.h |  5 +++
 6 files changed, 173 insertions(+), 11 deletions(-)


base-commit: 22555a08b7658197ef03882a1425aeb61142468b
-- 
2.56.1

