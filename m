Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797938722;
	b=IXppYIgh/3KOcexH0F6M7szRMRrXxJ8oheWTWXBH7GiAL35eSP6sizw95BeOaT/tk6ZL
	 GZRXSid72+lkoWRgBLsrgAI3gTMLLTsWiRA/AebkpiC/oT/ZRSZhliTbgI21yN7t07Am5
	 Nj6OPnhpru3wR8SxNySaEqvUG8CopCSywL2FiQ1EdjcJf1Lc211M9IodSSSFGBRIXmNd1
	 3sH38e5Jp5kltCDqeLfNzLgJm6Q1ux4zcoRG+92QVQxpYh+6ZDSWuNZXzFx2nZPnTJsD4
	 EJAXF6eQ56HQjgwuvogv+Gqz0Tp9Nw+4ZNECfKRyDJLYbrY1pUA500uRbJQHB/HCvXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797938722;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ql8V2Jio07c7U2Kvx/te0M9AH1mk71T1NP91RzZ2VJo=;
	b=gc3m4hTUKKl2DCLfIVfZeW4NZM2Vo9Tsuz4fa1ZSC0NMm6c2hpkIYoPy+Rd85aJru2Qf
	 iL05E+C17wEvQJHkUSCUhh1BjT6g5ZF3SR+PH8Uq2EtKhBNZQpRYw1Udpq3jgNJ7kW5yw
	 RQ9tmby+W7aQNrP2Mof8KkvHk44oYqIIjN/ABpH5BrD5c7zA0euode2+BZQB+wnPaHRmK
	 hbitt68RmGMpqLWUGDKUerbxiALVb/kyrURlYhVHD2cznUm/PQQlo0jLYINTfxBGg9QgX
	 9md9HB+3VWbaBNAVImTqgZpIkqxW+nAiGUqWUhh83nbxcUc3yvsKN6KYywehVaHCntQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QCD8EMxj;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1410606A685
	for <ntfs@lists.linux.dev>; Tue, 22 Dec 2026 11:25:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1410606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QCD8EMxj
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-3869f03af6aso773144eec.1
        for <ntfs@lists.linux.dev>; Tue, 22 Dec 2026 03:25:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797938720; x=1798543520; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ql8V2Jio07c7U2Kvx/te0M9AH1mk71T1NP91RzZ2VJo=;
        b=QCD8EMxj6w/JIWOXu0OOXUxy3tBiD3YF/9+FYlxSsr5YTsY87wDl+DeWHz6bvRuXEM
         7DCKftNawKsBz+ewkAW+SysgVBkEVUbnclCbAueV6TlkYqizDHR5475R+7It6oJUTXUZ
         TlRMyZs4HT52xRZTdyDnYMQbAdfKO1shGIxavuGdNiMIf/99YPCLFgswG72p4Nl0vm5l
         BjMtPZcuj+HL7k0eDPay864Lew3gpFOVOh+K5KntmU0yXgZFph8GyuH+4bMfFubmbC/f
         jzaJAd2GRdjPVdyI4JDkSHOTmlH/WfVxwf2KyLOANAG2f3CEYSLsehFUc/9j+W+QlOMl
         xKyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797938720; x=1798543520;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ql8V2Jio07c7U2Kvx/te0M9AH1mk71T1NP91RzZ2VJo=;
        b=AGbFIgjlryukna0RDxQ/gHIRAtW4CqxJ/UgI9pKznFBfy4jXpExKcrC9DSNE8g/9Y6
         /MOx6cOkCJjJ655ZSXXtK1MYscKxeEdZts3IUB+8yjmReZaeVqobY146qp1l9O4nsviy
         ushxfnAaAAsU+aK7PmQvs7mLd93UZPwZZvfXATMl49sJ97MqFERcHs2wY2IRZY7aXccu
         5y4qfmJB5PVyGYK8noDf2C2hKweycCCcT2nmIjWqkLhtYXByjwTcUvPcve/xQwc6x8jM
         LTi8LSCxeELINQ1z40WN6h5CMwAjzP92oLCmnlailQ8xfeFrbn3uitu7/ftUfG6ygTkT
         xh5w==
X-Forwarded-Encrypted: i=1; AL+hErFFTMyzcnWTm90dyjmsxUikj3enIlhy6+T8wblwojeGPPBrQAyd7PjncsRte53IbIsFW1hu@lists.linux.dev
X-Gm-Message-State: AB4q+uFxF1A22KQT0n6vAgLZFpVsvzBThc5KoXuM4LXCq8YW9BxO5+rb
	TBgtI2ZZ3NXDl+2d6dsyFA7svy+JIM2JQHBjQEe8TYzxSi51hCddHGGS
X-Gm-Gg: AZFdTZeEjSPxqaE/MYbAbIfFBE1nY3NteOX/Ge841eFF7paSr/PgUvZmgWw1IZ4U9sB
	xbMujoCwCwxEpxwarePBbNj9EbK4CELSy92tHbCRuxfsKcs4U4nzM+SZPT8GtBl6VIbLHf2fiWZ
	/GTLyd9aSuH+TpY6zONfFP3uRrwiQO21/633cEM+UZ3ua0/5ApZRRkFAc3NgL8wEcdraVFqCThc
	6hr/ljNabheaS57StvGjQBWr1Pf61AfIFkE/HdzOGtQq2oYKi77cuEQB2rWhh0JfogDrM2u1DJG
	KHx0u+TvHdzLfhRHHiaUDJy2KvC1Qhjxw4jJkykDLMBkI9+Y3DHF1MmD2UZF/Ub05HdEB8P3WN0
	KDMy3wIN/cCUn5NWsMy7HnvqlZsGRkWnivTDafcsmFvkQP8phs+jDkWifzveUdlx/7SawvgYlOy
	bXvw+lFZYbaC28Rgu3riaqVkBOAUNiqGoPqZnggFpHnkZNOMH+xipGCba5lHP67Inv9lNyVmtqj
	8TeoKGS/pYPlEcWDP/p5s1sRzpw5N5qkQw2n+ZZVXeE6WZ5nwL1YXioUTl9yHmWqCSLwMHBPJ1z
	DOUVp+Mti0T5TNjYF/wh/wTQEYnO+tZ9bsO0a1FnLFr2V7NmphOETBxW3Ur0tt9QAcyXCFBMF8I
	6/dvSdEZYCQ0/FhLkhkEAR/fvNX1mYDNJEniFjnIE
X-Received: by 2002:a05:7300:6d22:b0:38a:cb9a:8a8a with SMTP id 5a478bee46e88-38b278ae65fmr2646219eec.3.1797938719595;
        Tue, 22 Dec 2026 03:25:19 -0800 (PST)
Received: from Soun.skbroadband ([211.176.214.155])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a394451sm34475922eec.26.2026.12.22.03.25.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 03:25:19 -0800 (PST)
From: Kyungjae Lee <holyting07@gmail.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: liubaolin12138@163.com,
	liubaolin@kylinos.cn,
	ntfs@lists.linux.dev
Subject: [PATCH] ntfs: make the attribute resident under the runlist lock in collapse range
Date: Tue, 22 Dec 2026 20:25:08 +0900
Message-ID: <20261222112508.3098685-1-holyting07@gmail.com>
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

When a collapse range removes all clusters of a non-resident attribute,
ntfs_non_resident_attr_collapse_range() drops ni->runlist.lock and then
calls ntfs_attr_make_resident(). ntfs_attr_make_resident() walks the
runlist in ntfs_cluster_free(), which expects it to be locked for
writing, and then frees ni->runlist.rl and clears it.

FIEMAP does not take the inode lock. ntfs_read_iomap_begin_non_resident()
takes only the runlist lock, and maps and merges runlist fragments under
it. FIEMAP on the same file while collapse range makes the attribute
resident therefore uses the runlist array after it was freed, frees it a
second time when it merges a fragment, or dereferences ni->runlist.rl
after it was cleared. It can also map the collapsed clusters back in
while the attribute record still holds the old mapping pairs.

Keep the runlist lock held from the runlist update until
ntfs_attr_make_resident() has returned.

The problem was found with an AI assistant, and the fix and this
changelog were written with the same assistant. Tested under QEMU on
x86_64: with the change, FIEMAP running against repeated whole-file
collapse ranges gives no KASAN or lockdep report.

Fixes: 495e90fa3348 ("ntfs: update attrib operations")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Kyungjae Lee <holyting07@gmail.com>
---
Based on ntfs-next 2b1076d09098 (tags/ntfs-for-7.5-rc1); attrib.c is
the same at d2faffaa16da. It does not apply as is to v7.4 or linus/master, where a failed
ntfs_attr_get_search_ctx() is checked with "if (!ctx)", nor to v7.1
through v7.3, where the code around both hunks differs. The unlocked
call is there in all of them; I can send backports. v7.1.y also lacks
91709ba5d6d7 ("ntfs: protect runlist updates with the runlist lock"),
so its ntfs_non_resident_attr_shrink() calls ntfs_attr_make_resident()
without the runlist lock as well.

ntfs_non_resident_attr_shrink() already calls ntfs_attr_get_search_ctx()
and writes the mapping pairs with the runlist lock held, so the lock
order is the same as there.

"ntfs: remove the extents when collapse range frees all clusters", which
I sent separately, changes the lines just above the first hunk. Either
patch applies to 2b1076d09098; the second one needs "git am -3".

Tested on x86_64 under QEMU, FIEMAP against whole-file collapse ranges:
- With KASAN and lockdep: before the change, KASAN reports
  use-after-free and double free of the runlist array; with it, a
  90-second run (87458 collapses, 8778677 FIEMAP calls) gave
  no KASAN or lockdep report.
- Without debug options: with the change, a 90-second run (335696
  collapses, 353859274 FIEMAP calls) gave no report.
- With the change, the free cluster count after a 90-second run matched
  the count read from $Bitmap after a remount, and an offline check of
  the image found no cross-linked clusters.

checkpatch.pl --strict reports only the Assisted-by line. A W=1 build of
fs/ntfs/attrib.o gives no warnings.

A reproducer will be sent privately to the maintainers.

 fs/ntfs/attrib.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index 6ab27cc1dc78..7bcae39a0715 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -5998,10 +5998,10 @@ int ntfs_non_resident_attr_collapse_range(struct ntfs_inode *ni, s64 start_vcn,
 			goto out_rl;
 		}
 	}
-	up_write(&ni->runlist.lock);
 
 	ctx = ntfs_attr_get_search_ctx(base_ni, NULL);
 	if (IS_ERR(ctx)) {
+		up_write(&ni->runlist.lock);
 		ret = PTR_ERR(ctx);
 		ctx = NULL;
 		goto out_rl;
@@ -6009,13 +6009,16 @@ int ntfs_non_resident_attr_collapse_range(struct ntfs_inode *ni, s64 start_vcn,
 
 	ret = ntfs_attr_lookup(ni->type, ni->name, ni->name_len,
 			       CASE_SENSITIVE, 0, NULL, 0, ctx);
-	if (ret)
+	if (ret) {
+		up_write(&ni->runlist.lock);
 		goto out_ctx;
+	}
 
 	ctx->attr->data.non_resident.data_size = cpu_to_le64(ni->data_size);
 	ctx->attr->data.non_resident.initialized_size = cpu_to_le64(ni->initialized_size);
 	if (ni->allocated_size == 0)
 		ntfs_attr_make_resident(ni, ctx);
+	up_write(&ni->runlist.lock);
 	mark_mft_record_dirty(ctx->ntfs_ino);
 
 	ret = ntfs_cluster_free_from_rl(vol, punch_rl);
base-commit: 2b1076d090983d56320f6054f2b6c2141997429a
-- 
2.47.1
