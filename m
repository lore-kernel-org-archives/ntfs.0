Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798889450;
	b=3Sxu+g9qaB3+Vac9kcq4mIXfr3OpvimkvMFIXQVNZxyg6ghcqGEvrVQ41t3RXkPexwFa
	 JC7kipsOv9iWOflXh4o0rA31I231AuUyfFTeOtaAewYkr9KWeVbinHCttRcvxp98zLHEe
	 Q/BKidBDRGBcMNm5bsTr9aH9nDbhwW7MshhMbWrXoer9917MEA3WrJ+1/eB9umcnr9ioh
	 Skv1vr5DegA86CMIrxOMskPyYcTXctW9R0CyBFf6Mh+4OyppXdTREQzXTeR89uUjVr4b6
	 8TUEbN3NLUCGaku8AZZ2rr1MOtgpv8RbB2JdE64yX1K4zAsKcHVde+YEr2ZYiKtCWUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798889450;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ykkCqCaPMoCiFiAMXj9fW8MAKabaVtPDE2RyfqaGhGg=;
	b=kkmfHf4pDU5q5CatwbwcRxftB3NXCj6TsZmSLuTPIGDe8cgaWv7zK73Dn20VHEk+6Y+W
	 XGSMYzcaW4b2SPHiHlJysE8WjqoxH+8UBu0kvfWyPGXN7sTxE7YNd64zdKp4WFvddX+17
	 NupBMPZVscWA9ujjlZTXgiD2k5p8lYEKft6++YXAy2xI9KtKkXbhM0MQf6Z4Kbk4lDUtj
	 kHw7PTQCP9RsGr9jnwZBhTFZ8/ageudEKgX1A/H/zU9kPUYvgbprDjS6DZ+6UKnZkFkZ7
	 jO2VYehn5TAwQVrq91lsChch57hyd+JtTchrfa0sB+qbIl5NwqCrqcCS9UEcnqI7wmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=sfvEjbyR;
	arc=none smtp.remote-ip=95.215.58.101
Received: from out-101.mta1.migadu.com (out-101.mta1.migadu.com [95.215.58.101])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F20F606A31F
	for <ntfs@lists.linux.dev>; Sat,  2 Jan 2027 11:30:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F20F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=sfvEjbyR
X-Envelope-To: ntfs@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=aKciqKQOCkvfgX9XgrF1w/8kyByrb/nH2jI6RBrx8zo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798889447; v=1; x=1799494247;
 b=sfvEjbyRYJR7l0Koai7EFwXb6sRII4ALCuVCnhA56PfEja7uw1tswwmAW3gMzsbEsFlSGK9N
 7WuxhXv1EOkHc6gj6v0u/E8vkddq2FyvxnBab4udkLqmSveG3wynQeEZXhp6X2TfmnhXD2gRC4Y
 ubjA92+QxYEj6cnxVaW11gLA=
X-Envelope-To: ntfs@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 18be67ef390897ab;
	Sat, 02 Jan 2027 11:30:47 +0000
X-Mizu-Trace-ID: 18be67ef390897ab
X-Migadu-Flow: FLOW_OUT
From: baolin.liu@linux.dev
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: ntfs@lists.linux.dev,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: [PATCH v2 0/2] ntfs: enable cgroup-aware writeback
Date: Sat,  2 Jan 2027 19:30:40 +0800
Message-ID: <cover.1798888824.git.liubaolin@kylinos.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224151809.665945-1-baolin.liu@linux.dev>
References: <20261224151809.665945-1-baolin.liu@linux.dev>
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

Enable cgroup-aware writeback for ntfs, which fixes xfstests
generic/563.  Patch 1 adds a mapping flag to keep a mapping out of
cgroup writeback, which ntfs needs because it keeps its metadata in
inodes of its own superblock; patch 2 enables cgroup writeback and
marks the system files with it.

Changes since v1:
- Keep metadata writeback on the root bdi_writeback.  In v1 the
  metadata inodes were attached to the wb of the first cgroup that
  dirtied them, which let a cgroup throttled with io.max stall every
  fsync() of the volume and could pin an offline cgroup until unmount.
  For a volume mounted by the root cgroup this was rare in practice.
- Patch 1 is new.

Base: ntfs-next (8f2594c03330)
Link: https://lore.kernel.org/r/20261224151809.665945-1-baolin.liu@linux.dev

Baolin Liu (2):
  writeback: add a mapping flag to opt out of cgroup writeback
  ntfs: enable cgroup-aware writeback

 fs/ntfs/inode.c             | 37 ++++++++++++++++++++++++++++++++++---
 fs/ntfs/super.c             |  1 +
 include/linux/backing-dev.h |  7 ++++++-
 include/linux/pagemap.h     | 11 +++++++++++
 4 files changed, 52 insertions(+), 4 deletions(-)


base-commit: 8f2594c03330da34064cffa0a205336c72921feb
-- 
2.53.0

