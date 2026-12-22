Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797943181;
	b=RWe0LM2V+rUBUIz+14CBwrCzKdynYrSTA9RFTzdO9Re4gWWBiQ1pJtCoXAMj8n0RZ/Lf
	 c8AZlzd8ZFnHSuqZhKWVkZJgMTG4zK7aqAntjE8ojvxGk6Qu2MI1s8hI26gHUYcvxJ4jV
	 BUCfdb45PVMdtRVqMSV/5lbAOlnsGttnA/YFTCA8i8nTCt47ims+lBFZa0iQ+WRpuCYaN
	 YhBjRs4na5yPruhNExr5wjj9hFuMGht8UWC+FqpKyRmQN5CPnSxKaBOQZklbdM/a6PToQ
	 DAk5AlsfeFsaKrDDmbsArKhyAriedLmMny2PPrzBiJTjgMQpy6PN1/f+nNQxyX/L+FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797943181;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MFwHcGWlD5BD9i1jLf3LMS6tRb+C6ksistjXuJtxD9E=;
	b=wzPSzZOkCHuI55E3JfqhQX+VQJTclBYgOdhJnZg1ms1Rg1FmV8S62BqsCVPYSt5hUTUv
	 XZIsg2W8cuiIPMsHQ3CJUbKRc3xHi4BQxlpxjQLyrBVYUrMr587W3kvN1Idb+e3+Ef4ty
	 1TtumGLVSTurmfFBFNYOyN4uTG0zOUTV8weXLKF2CmzacbiRBUGSRFalfqwcXQXlBwmzp
	 X8/EFeYSJpR46rcvu5H77LUEWlrH4TAJXyitTYoqt4Qp1lbN11jEGJR7YEjdr4aVrxrVc
	 gv4UzP8BIVqIh/fsbcB1TmMpuNGGw12qXY+gaNdHz1Rricn3puAwUJtmiksMuyI7UEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zINFl3Ue;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1897606A31A
	for <ntfs@lists.linux.dev>; Tue, 22 Dec 2026 12:39:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1897606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zINFl3Ue
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-387486ad5abso1420739eec.0
        for <ntfs@lists.linux.dev>; Tue, 22 Dec 2026 04:39:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797943180; x=1798547980; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MFwHcGWlD5BD9i1jLf3LMS6tRb+C6ksistjXuJtxD9E=;
        b=zINFl3UeRAGw0JWAN89RVVI8EiR/0XfIDQFVLbpb4CswQ+y5aCykzcwvDrRILiVtpQ
         fFSRMwl1UEd9CNfujsx8ahf8FOGMyGVQZJM9MwDsd8aYXtElpeashphEqkVYWxqBjmBv
         +hwCpqwSCxDNHOD4B39UEJXVO0BVXsFAToVWogQHEXWt4E9mhgCohFKuq/jcvqil5bs4
         qfGb0lIGwo/D/ohn07WKKeS74Tmm38QVpoZvhR0m4hpS+0AsYfWbbPk6NKANuUk8DVSE
         ltSEUG0E0zk7n5f5qWjM559m4evUFIO6HMrFWnD0Tc5TY68cIqLYylo/IkEBMPRbW3g+
         jRqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797943180; x=1798547980;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MFwHcGWlD5BD9i1jLf3LMS6tRb+C6ksistjXuJtxD9E=;
        b=DU/qbm8paw3d2QAoTD6jbvNf9wev2L7FbXiWq12+yrXDETmV1Fk4A5tb1HwhTOc5OR
         lLh/QUlr0dTMMKaJKNvUoCpnscpchqDGAOqDAA4wH8V2abNRTaeVWaelE7S7BNctLIUw
         abHI6JGNHXzJJTRi3MbetlwrysUYl0cdZ5fKuV2q2/2M18ZjvKAAmpMKOTy7aG30dw4B
         V0U/C5Y9HdkJKjdzjT7MgWOE8u0BnITelMCUs46eHyOOM+c2g0smRQ9wu5DbpzQG1ifP
         YCcci2Lg8clFA+AjDxkM8awwRkPR9hBiikaJnRtuqDsp9jIO+xx05BchEKv2Q03oY9e9
         ZJvg==
X-Forwarded-Encrypted: i=1; AL+hErHflbOHTmwcbZgchSbuOjdsqkAk1Befe2DPKnwW8PZ7jQ/w02fp67bxpAA7pkdfrybxELx/@lists.linux.dev
X-Gm-Message-State: AB4q+uFyrqFrTU+yddw+d4uij4RKCtmt97KR3bSo+52+8nEmwrh2orM4
	NmlvjWKjhcoW4cYue0LYumL5YcUFo0KLdzkclEQlpRdeLTM6/tQ7a60m
X-Gm-Gg: AZFdTZd/gwcJZucaqBVaHzthtDpCr0biODz0pwMZ0ZOHi8rAChsiHir+7iHVe7w9F9d
	MvQ2xBhk8NccdgZUlEa+wgmhxTpwcTupmYWpFQkOSgr2I5OADI8R8VyxGRrFlZzmXp+4h3PSjti
	wttFZpuC3kYXZMGM3eyDdgO2q5U9e/xCluBHc202l13waztBg9VYimUbR6+e84SgJaCToXB/gM9
	6DmVmcmyfsRNWzOcJYsYmLDg/g5pg6VvB1kMnDHDcpd9SbgnKJqqQsg7bMPYj+DLQ8qP7aefrec
	fXk8FLK3PQvHaTVr0Ojg1rpMrW5FZLnotK7cGXTOcxM+baaJKWZ4m1vBQ3oy4/WIVZNhk21/g0P
	e7RnMEJsRyMjZAZyBG+wCD1XxIoex4t7CPr9qnXFChfaoYO4xQRhYHCx3w1HoTKSyDA6hxiyh1L
	+FOijAWmd7eGzFDhLEhYtWs8vzh3RSTFsNjdOXfxXGkx2IEIZpRaNdU/ZhgA5sPRc7vsaC85gPn
	B8YXQCJ61b/yG4eRH9W4gotRzIrRVwznFXrv4oCwqrYP0BqYcVzwxSS16REYKOeSQzN2TOwsC5G
	dHR0gXIMTFqPugow+Z3aiF86CPfRCs8m/KhH2bFZ3Pmmn0m5Luwl1NUCFXy+rNAQwumj7q7OwGg
	FTdCfl3ZfG0eHw0I+Wsxot9lxTbezKzk2uvrzDXLWh3LgLMuYGVy2Mtn1LYCwjw==
X-Received: by 2002:a05:7300:4308:b0:38a:7bcb:a89f with SMTP id 5a478bee46e88-38b277e8ca0mr2465389eec.16.1797943179634;
        Tue, 22 Dec 2026 04:39:39 -0800 (PST)
Received: from Soun.skbroadband ([211.176.214.155])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36374fsm32899032eec.16.2026.12.22.04.39.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:39:39 -0800 (PST)
From: Kyungjae Lee <holyting07@gmail.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: liubaolin12138@163.com,
	liubaolin@kylinos.cn,
	ntfs@lists.linux.dev
Subject: [PATCH] ntfs: write back the old mapping pairs when attribute expansion fails
Date: Tue, 22 Dec 2026 21:39:27 +0900
Message-ID: <20261222123928.3102831-1-holyting07@gmail.com>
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

When updating the mapping pairs for the new size fails,
ntfs_non_resident_attr_expand() frees the new clusters, truncates the
runlist and restores the old mapping pairs with
__ntfs_attr_update_mapping_pairs(ni, 0, ni, true). The update fails with
-ENOSPC on a full volume, for example when no MFT record is left for a
new attribute extent.

With defer_attrlist set, __ntfs_attr_update_mapping_pairs() returns
-ENOSPC for an attribute of an inode that has an attribute list, but only
after ntfs_attr_update_meta() has changed the attribute record. If the
failed update had made the attribute sparse, the restore clears the
sparse flag and moves name_offset and mapping_pairs_offset back by 8
bytes, then returns without writing the mapping pairs.
mapping_pairs_offset is left pointing at stale bytes, which are decoded
as runs the next time the attribute is read from disk, so the attribute
can claim clusters that belong to other files. If the attribute did not
become sparse, the record keeps the mapping pairs that the failed update
wrote.

defer_attrlist was added while this restore ran under the read side of
the runlist lock. Since commit 768c6f5fab58 ("ntfs: hold the runlist
lock while expanding a non-resident attribute") the rollback holds the
runlist lock for writing, and ntfs_attr_map_cluster() restores its
mapping pairs with ntfs_attr_update_mapping_pairs_locked() under that
lock. Do the same here, so the old mapping pairs are written back in
full, and mark the volume as having errors if the restore still fails.
The deferred check skips an $ATTRIBUTE_LIST attribute, and with
locked_ni == ni an update that would have to grow it returns -ENOSPC
either way, so its restore works as before.

The problem was found with an AI assistant using a fuzzing harness, and
the fix and this changelog were written with the same assistant. Tested
under QEMU on x86_64 with KASAN and lockdep: with the change, the
reproducer and an ENOSPC stress run of writes, truncation, allocating
fallocate and named-stream writes leave no cross-linked clusters and no
invalid mapping pairs.

Fixes: 91709ba5d6d7 ("ntfs: protect runlist updates with the runlist lock")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Kyungjae Lee <holyting07@gmail.com>
---
Based on ntfs-next 2b1076d09098 (tags/ntfs-for-7.5-rc1); attrib.c is
the same at d2faffaa16da. It also applies to v7.4 and to 7.3.4 and
later 7.3.y releases with offsets. 7.3.0-7.3.3 and 7.2.8-7.2.15 run
this restore under the read side of the runlist lock and need
768c6f5fab58 first (in 7.3.4 as bebc7db05867), which does not apply
cleanly to 7.2.15. I can send a backport.

It changes the same lines as "ntfs: report attribute resize and
relocation recovery failures" (v7 15/31) on the list. "ntfs: keep the
allocation of a named stream on the stream inode" (v13 15/22) and "ntfs:
update the in-memory sizes under the size lock" (v13 3/6) change the
lines right after it. I can rebase on any of them.

After this change no caller passes defer_attrlist = true; the parameter
and its branches can be removed in a follow-up.

Tested on x86_64 with KASAN, lockdep and DEBUG_LIST:
 - with the reproducer, the attribute is written back with its old
   mapping pairs, the file reads back its own data after a remount, and
   an offline check of the volume finds no cross-linked clusters and no
   invalid mapping pairs;
 - an ENOSPC stress run (buffered, direct and mmap writes, truncation,
   allocating fallocate, named-stream writes, xattrs, links and renames)
   on volumes with 4K and 512-byte clusters: no cross-linked clusters,
   no invalid mapping pairs, no lockdep or KASAN reports.
checkpatch.pl --strict reports only the Assisted-by line and the
existing NVolSetErrors() name; a W=1 build of fs/ntfs/attrib.o gives no
warnings.
A reproducer will be sent privately to the maintainers.

 fs/ntfs/attrib.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index 6ab27cc1dc78..3b1cf1e98808 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -4991,9 +4991,16 @@ static int ntfs_non_resident_attr_expand(struct ntfs_inode *ni, const s64 newsiz
 		ni->runlist.rl = NULL;
 		ntfs_error(sb, "Couldn't truncate runlist. Rollback failed");
 	} else {
-		/* Restore mapping pairs. */
-		if (__ntfs_attr_update_mapping_pairs(ni, 0, ni, true))
+		/*
+		 * Restore mapping pairs.  Do not defer the attribute list
+		 * update: a deferred update can give up after the attribute
+		 * header was rewritten, which leaves mapping_pairs_offset
+		 * pointing at bytes that are not mapping pairs.
+		 */
+		if (ntfs_attr_update_mapping_pairs_locked(ni, 0, ni)) {
 			ntfs_error(sb, "Failed to restore old mapping pairs");
+			NVolSetErrors(vol);
+		}
 
 		if (NInoSparse(ni) || NInoCompressed(ni)) {
 			ni->itype.compressed.size =  org_compressed_size;
base-commit: 2b1076d090983d56320f6054f2b6c2141997429a
-- 
2.47.1
