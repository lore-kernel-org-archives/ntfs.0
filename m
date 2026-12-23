Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798031394;
	b=AoSdK5M/57vKnvpoCNPmXitoql6avhgns2JeGDNP48uRrlqFeQ6l8ddX2+p6otozIhAV
	 EewAMLshZY48GOEDdTndqa+9J6jOHarD7gNj+AdlznTJfbmtsWDAOXbV3MjqXs1lJRlZE
	 dQCykB4bJNrLp2sm1TDuHJdiYZpyZY+eXAeO/90xds1NrZcJCh+PPTed61SVtlsnBOZmw
	 rlEADC71ub7fpxWMk6zqsO0zToaRbFo9obu+JzZFKRqiVrBUJLq8fF8kUUodmtW6KQTF1
	 yjIn7aTzI1CoK9gzxhiB6y99qitvEoDBSps0k4PFILN4ucg7bEUJXD7Gcx47HLi7zww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031394;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QA3QU2XsVfG41rUvMzNVef8IWSHeFnAZd6MZ+0+87dQ=;
	b=SDhnsujKA2/K7Hb2M6mn9aDp32JEx/T/WisF8d+fKOEKp5ZJU/buIkfC/9W5ghvDmtdz
	 1Y/aEDHNAoNoY6Ewg4ZPvAmRAHP6qH8c7g7EEDhCF7G9+VqRhYYLnNixhgl7GGRZuO5i4
	 jd98o5zQrN4beZpADjWSxOHHx6URBQuYZV8ToRbgcpJ7hYTugXksoMEFi/6fl7XuzjaMp
	 v+44nE1DxKACdTj6izkj9WvKVf1AIgK1xSO7HJ9ODXWGhAPb3pTWDVgNxM+SOIN1bupQf
	 T/pHSJsB5VAXe2mGn5xqNwbiFPAOwtuGKMqyD28d095xuoMhHjWER2tRHQRgEd9W2ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HS1RQSAN;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C172B606A31A
	for <ntfs@lists.linux.dev>; Wed, 23 Dec 2026 13:09:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C172B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HS1RQSAN
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38ab58f2d41so4185553eec.0
        for <ntfs@lists.linux.dev>; Wed, 23 Dec 2026 05:09:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798031392; x=1798636192; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QA3QU2XsVfG41rUvMzNVef8IWSHeFnAZd6MZ+0+87dQ=;
        b=HS1RQSANhteqKl1uZI/yrqIZiTezbqzHhTB9YWoKvIwZptSIFuwppp+ipOAaplMDJX
         GAVAF33mvmOIxKH2mcpZnv2vp8No4xp3jIbLCnCAAKo/D2hd0V2FeEPRkqPI9CzNgPLu
         u1V9RNH9EiruC3tDCEzDFDPBwl/+ecK86l0Y3cifi+Oi6wDDjMLdsLiVR7+MoUR3+DoB
         MzJDVLqji4bMQEOTV4LWRdd/lrdABxIYHwSyxPj5L+MBSFz5DfFHVBxv03qZtA6mTePW
         qqxisBbl6ffw3QSUnJg7aRtKEB9mXD13yLNp18WZjk6FL/l3hUSJdt2yUjYgvi6wPbjA
         3IZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798031392; x=1798636192;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QA3QU2XsVfG41rUvMzNVef8IWSHeFnAZd6MZ+0+87dQ=;
        b=YzUxU9MkGiZyHCbUlkRmHlcsEvMQZSWZ6cBupfioJa/57ffGnHU3RrcOSIWYEHvOt+
         jIFn8RdbqczognH/GdzsrGw+ePIl+UBu5Xc7fS+RO6u78+gk9Iln5/whjj0IM/E2FhWu
         2vwmhdl9U3edFrNfx0uYYfH71rrcvxGw8p1XbcXmGTy8yj43/hQ5IgxBIVFcvoqqFlTI
         3hgC+GDJFCCUxamvZUH/XZSbpbrGG6rVA2EIHVhiAA6hjFnGNqTgh4QlkeokySIwZlNi
         /XXeBmdLXlgLRuBb7Lh9jpNp52g/ksLUJ7Cc7QADc6DWhMT7zKiTXOvJ4NOoh6J68h3V
         +7vg==
X-Forwarded-Encrypted: i=1; AL+hErEjFZw6omGSQ5LsP+LXkYF5pYoc34R3LLUwdrJiMpSVKOZh8RB6XXw9fqYH2bJXhD39/5xt@lists.linux.dev
X-Gm-Message-State: AB4q+uH9qB6clwf1UtlT9siFB4quXoEqKjgs2TmPG8FvDNAb5KoHoANz
	cWc0ZS5br37IrL8CFHwFmGsYaNFbb5tbGlbBp/psWf5ydo5pdh24c3UI
X-Gm-Gg: AZFdTZfdAHuaBefPMBEv3i1Uu5T8c7x67xPT1sfq4cKqqqwsr0bQKGseo/zSsSnD1Ty
	Byzmtr6qkZ1H5xpesF2yUIM445XoMeA+kIIKP26Y3Vq8y0t+56HRdXBM9vPN/QTHvLcO8ydPlmH
	AVTxfzax1hMTvke1TmCcRoInVT5IzyvYXx7l6pGm9Uw0lEIHq3S4zsYV0yfEdkrjnkRzwagdbDE
	cCLbgDGM6pKiaT+K5AnZ7NXgCCgkkYZLca7uaKMezNYJm3381Xo63Z0L/4h1m5dVN8e2YRBW3qg
	gGYYYmT94imGvyKd1Q13k36ORztrzVttNYCTK/yabB3RJmjECul4MOFlkBabtj57AN9h/AL+Wc9
	xT8YSFls/9IY3ct99s8vbiHXed3AVwwBlut+74XKQqlYNn/mO4jquArhJVRsIcWnAU1P9NNdAk5
	frPFKRh4g+myYa/gzT9KRpLA+HlwAv+CZ3UfFUYyvfykxFsrimhmv+m2J8Cp/bGiftMG5YAOmGh
	cP2Ov4Qv2d2YelHoBPV81g8Of5iAEy0ImMy/Dy/50fFsEYHluq/j8MBOKA7qxVZe5gj2n4iSKqs
	sz/WEVCJ0ppjWb9TW1iiRchP0EVMM4hws6Kq4WAPwxP6P6YekUbI2TEw4SWjnbK6eEfdUCDVCdE
	LgUsIfu9sDysvUtkXrA/Mt/x2Zg+FI3xkPJV/C92G
X-Received: by 2002:a05:7300:6ca8:b0:38a:7c33:acb0 with SMTP id 5a478bee46e88-38b27895efamr6618286eec.6.1798031392408;
        Wed, 23 Dec 2026 05:09:52 -0800 (PST)
Received: from Soun.skbroadband ([211.176.214.155])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d065532a6sm8339198eec.25.2026.12.23.05.09.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:09:52 -0800 (PST)
From: Kyungjae Lee <holyting07@gmail.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: liubaolin12138@163.com,
	liubaolin@kylinos.cn,
	ntfs@lists.linux.dev
Subject: [PATCH v2] ntfs: remove the extents when collapse range frees all clusters
Date: Wed, 23 Dec 2026 22:09:36 +0900
Message-ID: <20261223130936.350622-1-holyting07@gmail.com>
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

The mapping pairs update stores allocated_size first. If it fails after
that, data_size and initialized_size on disk are still the old ones and
above allocated_size, and the inode does not load after the next mount.
A collapse of part of a file already has this problem. Store the two
sizes before the update, as ntfs_non_resident_attr_shrink() does.

Once the update has succeeded, no record maps the collapsed clusters.
Making the attribute resident is optional then, so do not skip freeing
the clusters if the lookup for it fails.

The problem was found with an AI assistant using a stress test, and
the fix and this changelog were written with the same assistant.
Tested under QEMU on x86_64 with KASAN and lockdep.

Fixes: 495e90fa3348 ("ntfs: update attrib operations")
Cc: stable@vger.kernel.org
Suggested-by: Baolin Liu <liubaolin@kylinos.cn>
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Kyungjae Lee <holyting07@gmail.com>
---

Notes:
    v2:
     - store data_size and initialized_size before the mapping pairs update,
       as Baolin Liu suggested;
     - free the clusters also if the lookup for making the attribute
       resident fails;
     - rebased on "ntfs: make the attribute resident under the runlist lock in
       collapse range", which changes the same lines.
    v1: https://lore.kernel.org/ntfs/20261222111540.3098627-1-holyting07@gmail.com/
    
    Applies to ntfs-next at ac9b790b8ed2. v7.4 and older need a backport, which
    I can send. "ntfs: update the in-memory sizes under the size lock" (v2 2/5)
    changes lines in the same function; I can rebase on it.
    
    Allocation failure test: collapse a file with five extents, fail one slab
    allocation per run with fail-nth, remount, and look at the file. Files
    that do not load after the remount:
    
                                        v1             v2
      whole file                        13 EIO,        0 EIO,
                                        4 ENOENT       4 ENOENT
                                        (53 runs)      (54 runs)
      clusters 100-299                  9 EIO          0 (37 runs each)
      clusters 400 to the end           12 EIO,        0 EIO,
                                        3 ENOENT       3 ENOENT
                                                       (48 runs each)
    
    The ENOENT cases are left as they are. ftruncate(fd, 0) of the same file
    without this patch also ends in ENOENT in 4 of 55 runs.
    
    After a failed update of a partial collapse, extents of the same file can
    still overlap on disk, with v1 and with v2. With v2 the file loads and can
    be deleted; clusters that no record maps any more then stay allocated.
    
    Also tested, 4K clusters, KASAN and lockdep:
     - the case this patch is for: no clusters mapped by a record but free in
       $Bitmap, and no clusters shared with another file;
     - collapsing a whole file with one and with five extents, a sparse file,
       clusters 100-299 and clusters 400 to the end of a five-extent file,
       and writing to the emptied file again: sizes and contents as expected,
       offline check clean.

 fs/ntfs/attrib.c | 41 ++++++++++++++++++++++++++++++-----------
 1 file changed, 30 insertions(+), 11 deletions(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index 45c01b1..1de04f0 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -5998,14 +5998,6 @@ int ntfs_non_resident_attr_collapse_range(struct ntfs_inode *ni, s64 start_vcn,
 			ni->initialized_size = ntfs_cluster_to_bytes(vol, start_vcn);
 	}
 
-	if (ni->allocated_size > 0) {
-		ret = ntfs_attr_update_mapping_pairs_locked(ni, 0, ni);
-		if (ret) {
-			up_write(&ni->runlist.lock);
-			goto out_rl;
-		}
-	}
-
 	ctx = ntfs_attr_get_search_ctx(base_ni, NULL);
 	if (IS_ERR(ctx)) {
 		up_write(&ni->runlist.lock);
@@ -6021,12 +6013,39 @@ int ntfs_non_resident_attr_collapse_range(struct ntfs_inode *ni, s64 start_vcn,
 		goto out_ctx;
 	}
 
+	/*
+	 * Store the sizes before the mapping pairs update stores
+	 * allocated_size. If the update fails half way, they must not be
+	 * above allocated_size, or the inode does not load after a mount.
+	 */
 	ctx->attr->data.non_resident.data_size = cpu_to_le64(ni->data_size);
 	ctx->attr->data.non_resident.initialized_size = cpu_to_le64(ni->initialized_size);
-	if (ni->allocated_size == 0)
-		ntfs_attr_make_resident(ni, ctx);
-	up_write(&ni->runlist.lock);
 	mark_mft_record_dirty(ctx->ntfs_ino);
+	ntfs_attr_put_search_ctx(ctx);
+	ctx = NULL;
+
+	/*
+	 * Do this even if no clusters are left: it removes the other extents
+	 * of the attribute, which ntfs_attr_make_resident() below does not.
+	 */
+	ret = ntfs_attr_update_mapping_pairs_locked(ni, 0, ni);
+	if (ret) {
+		up_write(&ni->runlist.lock);
+		goto out_rl;
+	}
+
+	/* This is optional, so a failure leaves the attribute non-resident. */
+	if (ni->allocated_size == 0) {
+		ctx = ntfs_attr_get_search_ctx(base_ni, NULL);
+		if (IS_ERR(ctx)) {
+			ctx = NULL;
+		} else if (!ntfs_attr_lookup(ni->type, ni->name, ni->name_len,
+					     CASE_SENSITIVE, 0, NULL, 0, ctx)) {
+			ntfs_attr_make_resident(ni, ctx);
+			mark_mft_record_dirty(ctx->ntfs_ino);
+		}
+	}
+	up_write(&ni->runlist.lock);
 
 	ret = ntfs_cluster_free_from_rl(vol, punch_rl);
 	if (ret)
