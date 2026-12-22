Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797938159;
	b=i0JT4i9t3leXPrtYvhcWdmzJ0aaMl9ueSfXIUealuU1WYVN/Ldo3M37XOOHltQeDhjlE
	 iXmK/0BVjGYiA0g02VKudlPNWwEy0hEf7hssILPBPVtuUjl0VUFF7WJry1hj1SOxIPGWq
	 ul2fekhnGSbWMrvUJ1azogvR6bLLYl4sz+mTt0WU5Gn415k8+qCaI9bUlua9bKC0tOldY
	 z9hurBXlJUpBUvRP4F+RwXEnMQgV3KWN6ai1H4UaqdaDETWau/7o2O2SPVGTiVOCZDImE
	 cA4jq+/rcTecMLh7eQqVWSGGGZowhYiUVF2X2rnXEDcYJmlYlKy2Phnn4pTjT+i49Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797938159;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=V/nTKedNvJ1piDytopU0uH3FcMkY/3S6gzDgtevh480=;
	b=xx2X7cuUYkTXqf4G77TG0EGPfW5fVwjfeU+pFQq3WAYLataaexoqxW9Qy/CnzGLZNBY0
	 4jMH/1dPYttgP46v3aRDxyK/OznCoZxuSJBNmhXlxSdmTTEy54VjhINZNnYuOddd/6/n1
	 DT+CqPZt+Hv3Rtx7llZhVjRm6dfLQm+3aJ1risWJ8PuewN8HCglVOHOfYEkF7yUp0AFox
	 DYlA1Ra2avfLQ0SsjxzaOfhzhqLXN5JwTTQcpwPXuoxEzP0JiBQ0O1pgg8xiLBMiN5iVe
	 FEIUGlEwFcLqk11m6aNefsI8TwCzfTdllIGVUK2hJRLI0R6FDWyxjIs6uiITjq+Y0rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="W/qhGplD";
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E50A3606A333
	for <ntfs@lists.linux.dev>; Tue, 22 Dec 2026 11:15:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E50A3606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W/qhGplD
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f7656669f6so4425005ad.3
        for <ntfs@lists.linux.dev>; Tue, 22 Dec 2026 03:15:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797938158; x=1798542958; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=V/nTKedNvJ1piDytopU0uH3FcMkY/3S6gzDgtevh480=;
        b=W/qhGplDLqAxxDtpOKo5XWdR1TQ0woHJe3+CVIAM45uPKQQcLvKygO3S0JLu5ZbVTZ
         OxRqxRy+odvjL2E60IYaovnlXPV+ZB2UlWY5CM6TfTobhVU4SBg+T48BnRXJvhnufjYh
         dLIuNM+nC1qsLKWJaUFFlzKvUBfy/OJ7/oF+lqGHjQh46jJR4EotbD+GHbEQeF0SbOPZ
         PK79cxPl+FFzBINITdS1vj1AHqyO7ytLIkPUq8UKp9Z6PMZRPSlLfRmXoaVfmBfpOqJq
         s9U8IMbOCLXR+A/bibBHGVmRme7+la1ODXHC45zkLgjovuBybolZZ+8gqNLf10hCqKui
         bXCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797938158; x=1798542958;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V/nTKedNvJ1piDytopU0uH3FcMkY/3S6gzDgtevh480=;
        b=zJUsf1fb1/L1SB0hcccFGsm1R2TkXkm3ULmSJtIGbQL1ZyGibUaz6BhdvdEzhtoVoL
         VSc4OElifc+x7cJkWEBG0YO9olI3LUegBmRkjMv/HFjrgp+FBH/K6u9tZCwYrFO2ozVe
         ZzLxLigrqiORtx5cnP6S8lZR2vVIoEmFT45kMfHCqvro+aNAoxhy4gvWGBE1oQVaD/QE
         4EQkVZtcRZSqtBJRDczdm8LI9swZ1Vplo6LEOn9zkcrsZCSioBQ2CutcKVilxSqKDe/c
         iDg6nUsx7WDeIVotU0g05cM9GKxeJSUfYC2njl07Wwn6gd55j2+y0GIhlAVzRlTNu9yA
         ZBQQ==
X-Forwarded-Encrypted: i=1; AL+hErGLeWt+mfhTc+Fri0oh5rZXnnC8icnmc+2PYYWGVEpbgbc+RikWYkBmJNbShaziSCMA19zO@lists.linux.dev
X-Gm-Message-State: AB4q+uEnKe6dvitmTHKk68rTqkFNEwXyKmg3rY+902878gyJM55t+jWo
	LCXf31XtFjUsS3uFWeFeyYoXpSinPDMFd0+0vJpumzaE+8ItsntvwDl3
X-Gm-Gg: AZFdTZcs+G6eNV7KWXm6SWs9vZb5GJcHiQBvjxG+gLwhY22OLo1zApnoVOLKvtU0Pga
	3MEJ1jSCYCZj5URWlCMMV1kEhTBki/5SHt5qhZ2WxJ6fby/YOSeYQzsRILBFzLXsE3FwoMA/7wE
	uHyyHBKYd8CHADaVNFA4Jfo+ygp1oF387YQaIw2B8K9RJ5XT1Mmh7EyDP137iMXLTOOdgcjgVTN
	cCBhxQdFeFemN42Faup0XbbKIR9f5hylO8/cKACARqPnidhFIw7Byh9S0yHxoUiQm9qIJ4OLYVP
	NGOeFYihk9LKQiB6sisQE3nsW4rNWZiDDFU9Gvo6Wp1cmJe4DHlE2jg7vAc62P6EyCEugPxZwsa
	vG9MXS1hG2aQ6x+j4TdObDl6OPkhVNwN1dMO3uhGA/oARMa/9UT0Vwj8G83/ZTkZCYNOF9XocY+
	vQk8Rezi0YTk8sASXQ8Si/Ign6xqqw4mGUVmePNbuAhwa/+Nf5KLAxyhy5SY2ZWhUX2YQ7zLFOS
	E06JYP2D0egf7sR7l4pGovpequfSGJhiUNlU70CnradC2rG5IRJ260VOnnwXUqoIKeOU/OS0zPC
	XFYutAjg2Ey/4CobnUX7VagRsj8dgJCmTkjjr3oUtK1MW+U4iuefrbIZdeCCd7sfaEDyb4Ohi25
	ITFWFWGd1MT6SP71qRgSmrj1aU8yQlVGoZghkTdjC
X-Received: by 2002:a17:903:98d:b0:2f7:16ab:1272 with SMTP id d9443c01a7336-2f77239266amr15214045ad.27.1797938158019;
        Tue, 22 Dec 2026 03:15:58 -0800 (PST)
Received: from Soun.skbroadband ([211.176.214.155])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a52ac57sm65497665ad.71.2026.12.22.03.15.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 03:15:57 -0800 (PST)
From: Kyungjae Lee <holyting07@gmail.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: liubaolin12138@163.com,
	liubaolin@kylinos.cn,
	ntfs@lists.linux.dev
Subject: [PATCH] ntfs: remove the extents when collapse range frees all clusters
Date: Tue, 22 Dec 2026 20:15:40 +0900
Message-ID: <20261222111540.3098627-1-holyting07@gmail.com>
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

When FALLOC_FL_COLLAPSE_RANGE removes every cluster of a non-resident
attribute, ntfs_non_resident_attr_collapse_range() skips the mapping
pairs update because allocated_size is 0, makes the first extent
resident with ntfs_attr_make_resident() and frees the collapsed
clusters. ntfs_attr_make_resident() converts only that record. If the
attribute has more than one extent, the other extent records and their
attribute list entries stay, with mapping pairs that still describe
the freed clusters. Once those clusters are allocated again, two
records claim them, and deleting the file frees them while they are
in use.

Write the mapping pairs also when no clusters are left, as
ntfs_non_resident_attr_shrink() does before it makes an attribute
truncated to zero resident. This removes the extent records that are
no longer needed.

The problem was found with an AI assistant using a stress test, and
the fix and this changelog were written with the same assistant.
Tested under QEMU on x86_64 with KASAN and lockdep: with the change,
collapsing a whole file with five extents leaves only the first
extent, now resident, and no clusters mapped by a record but free in
$Bitmap; collapses of part of a file, of a sparse file and of a file
with one extent give the same results as before.

Fixes: 495e90fa3348 ("ntfs: update attrib operations")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Kyungjae Lee <holyting07@gmail.com>
---
Based on ntfs-next 2b1076d09098 (tags/ntfs-for-7.5-rc1); attrib.c is
the same at d2faffaa16da. It also applies with offsets to v7.4, v7.3,
7.3.10 and 7.2.15. v7.1 and v7.2 call
ntfs_attr_update_mapping_pairs(ni, 0) under the same check; the same
change applies there by hand.

ext4 and xfs refuse a collapse range that reaches the end of the file.
ntfs accepts it, and this patch does not change that.

If writing the mapping pairs fails, the function returns before it
writes the new data_size, as it already does when only part of the file
is collapsed. The clusters then stay allocated.

Writing the empty mapping pairs also sets i_dealloc_clusters to 0. If a
failed writeback left delalloc clusters in the file, their reservation is
then lost until unmount, as already happens when part of a file is
collapsed. "ntfs: release delalloc reservations of a punched or collapsed
range" (v13 22/22) fixes that for both cases.

"ntfs: update the in-memory sizes under the size lock" (v13 3/6)
changes the same check to use a local copy of allocated_size, which
nothing else uses; if it goes in first, the copy goes away with the
check. I can rebase on it.

Tested on x86_64 with KASAN, lockdep and DEBUG_LIST, 4K clusters:
 - collapsing a whole file with five extents: before the change, the
   four other extent records stay in the attribute list and map 663
   clusters that are free in $Bitmap; with it, the attribute list keeps
   only the first extent and the offline check finds nothing;
 - collapsing a whole single-extent file, clusters 100-299 of a
   five-extent file, clusters 400 to the end of another one, and a
   whole sparse file: the same sizes and contents as before the
   change; writing 300 clusters to the emptied file afterwards reads
   back correctly.
checkpatch.pl --strict reports only the Assisted-by line.
A reproducer will be sent privately to the maintainers.

 fs/ntfs/attrib.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index 6ab27cc1dc78..12a08bb9dc59 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -5991,12 +5991,14 @@ int ntfs_non_resident_attr_collapse_range(struct ntfs_inode *ni, s64 start_vcn,
 			ni->initialized_size = ntfs_cluster_to_bytes(vol, start_vcn);
 	}
 
-	if (ni->allocated_size > 0) {
-		ret = ntfs_attr_update_mapping_pairs_locked(ni, 0, ni);
-		if (ret) {
-			up_write(&ni->runlist.lock);
-			goto out_rl;
-		}
+	/*
+	 * Do this even if no clusters are left: it removes the other extents
+	 * of the attribute, which ntfs_attr_make_resident() below does not.
+	 */
+	ret = ntfs_attr_update_mapping_pairs_locked(ni, 0, ni);
+	if (ret) {
+		up_write(&ni->runlist.lock);
+		goto out_rl;
 	}
 	up_write(&ni->runlist.lock);
 
base-commit: 2b1076d090983d56320f6054f2b6c2141997429a
-- 
2.47.1
