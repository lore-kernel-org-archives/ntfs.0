Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797507340;
	b=NsNfSv1+UOgpQJgMrk9+NH5FccO19oKZ/eV61U9KJ7Q553ESmIo7xBKka/W3pqA5xLAD
	 jMX8+FnKggEZ0g4oNMlolic1iRaxZDnsogahaxyL/vl8DuGGmgnMDpoXC8/VoIVCyzW1v
	 jLKYDonZzzmiq67Dtm81AaMqiQu7NJseKQKM6JnMh5E8+bC+a0jeTVDCUWT+zBt/9K4No
	 5MyV4y5ly+RKRRBdd1JJqg92/cyDrj6JeI5aWuMctwG86QJZigGvPbZQPrkQtyyx7gIX0
	 Rf146N4Baaxn11h2XvPi7Z5i1G2Cgjspa7ELQKV+dq6v/rQ5OD0eOwcQBRgRCx5sOaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507340;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=CUgE8jMeuilU5Dbg0pxLmbAPTTZQ315HyqThYo5Pr24=;
	b=fO+/9NbvXfhga4mCdgCVeGc8e3EP6YJD1wJafnpO60mAvAlCnUWD/gmjAa33fAWiAw9b
	 H7UoxEhYtauYUmZQbFpviFDP2gpbgImPH4jROCMKqt8e30Zl5srTO6f5pJwe/maAR3KOs
	 K8xjfhaAQiEzsIHQYWTfl7si+SFU3qYv8A6aBFpFrM/35IBbWAsFEiNatXSVbi+qvaFuA
	 WfdruvxGIoGoODPFSFlwRC2rArwPagrfvH9Gwq9WdoEGaVpQnvkYURCW6RSficRwtQI4i
	 tR0Hr5Yojc83vMRx8ANv6F/4XWJEcaO40Vxp5DosXRi63jM11ze9mno+d5ycOsTKOXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Eu9HRMdx;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C996606A329
	for <ntfs@lists.linux.dev>; Thu, 17 Dec 2026 11:35:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C996606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Eu9HRMdx
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1a2761c69fbso1574947c88.0
        for <ntfs@lists.linux.dev>; Thu, 17 Dec 2026 03:35:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797507339; x=1798112139; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CUgE8jMeuilU5Dbg0pxLmbAPTTZQ315HyqThYo5Pr24=;
        b=Eu9HRMdxA/MHwtQUYS+L7kQ+uQAKwYVFMnlyYnGJBj9EbnLXI0AAGdQBuxfPX0k8w7
         sPFaQFSGIr7up5MP+QPvOyPuLzjp66qk5tH7JhgSbAZOHI0wp3rmiOcmaixR9fcgqxm1
         agtKoWA9NBhsPtpyjJtejB4kGQcUOZHf3Chn/f+Cr324IEsrACgFQWDklkXtVuoas4a5
         EAnH0qgPF7Y46oO+ZvABGdus7FqRgRRgskzaOLDlcirxkx4nr8l4gcDFKlGkV2EGFCrF
         aXng3CagrKxC8Pta5FMVk3aY9gfz/q4/CoYqO4tGBBcIjWEAar7E9lgMrVuQs/KbrK22
         Kzww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797507339; x=1798112139;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CUgE8jMeuilU5Dbg0pxLmbAPTTZQ315HyqThYo5Pr24=;
        b=NwW2YOyv1sFoD3yl9l45foJIeFNfU6AmV7tUaIPKCMWtHgcRkmVHZiRn2w2+hCSplW
         ef84m0i+4nkm8jyy5rpt3p/ht+79Jsrh4jB57ocZmGskDGFhp9+OfjcdEcSPCThopmp1
         KK+4XFGZ7tMlrWo9Fyt9zKJGzSkbw8Y2xrBRUQZF89VAnuchiA1eCs1xObGTrqBlFWEM
         KPohOaIX3+mGgBzxPCMjU8O/FpJk/LEm4NPlhrBG03H9F9GklNMx54/At4f2A+4SsOGm
         5Q3SI3x9a5xfroqGV4LVRnCK/CIHdeaV+EpcEoUhRhdxFqGwqw3DlkxHa1CN2d4X6zcc
         Dlfg==
X-Gm-Message-State: AB4q+uF9i2idfRoiWRD1SobwhI6mwhm4q5bWpKyYjpuW0l97enOcmfjg
	9LeENkBDnmAdEY8eO/HOkslkxf/JgIlLjjm/h3aMTPwoKLIRkJcviIcE
X-Gm-Gg: AZFdTZf9Sfek81ONjtAV1aQDbMOJVmfSHSMq21ibjUUuJzcQdvuyMjT36zTwV8oYJbF
	ZaBINUs/G1TA0Rd7w0hGhUj/NcOTVX+VQxc7TWe+q+cj69WPuXPa3cfPN1zyvy1OZPRd73UkgGU
	uZVtjcUqSd13lC/kkdbi96TuDbsO9rNHUPgP+urbIdTFrAiyf56NCPeO5U495df1/Cf+0ziPAKr
	/OjwQBxqUfeDnzxJAJ3tKveZCC607rrUHgQ3Kv8NndaWza4Estw3fZZ8gekCWDe1RE7rZO1Obrk
	pArrRfhWEuS95+S2Lx9FIrGv2ehpwQ63JcJsPABtylaSX4jJ7zMJG7czTBW4U15K0Ndbm2Jw2Xk
	sBOkyFhlaTmE8W5odI2R04OuWvu3fdALWPv7XFIMN94MmltGWjHDSUVQA6XxQPnIygbnOX9TvOn
	/hq2phco+EGHc9nE563aw5NmzXWr7MUps5ZM5D//gCFcQCvujImx17YaIKMiR5VPNlfqzXDNf1R
	wgy/zz7Ql08kTaR1hA7C4eP6pCGCB6yVXwIYN8CUaMk8WHlkVB4iWUu1gayOW88Vn/eH1O6pUgl
	Jx9+3TkdcRSa86QAvCUOr7NKRsp8ZAPaP+bs7BL5TN1CZAWE5K1zXKKU1F6Tzce+DPs1nMznZoV
	noqNLEJkZ3ZK+8deMBYwKpaQSH9PIsMMhEAINwSqJ
X-Received: by 2002:a05:701b:54:10b0:15a:2b63:a0cb with SMTP id a92af1059eb24-1bc0acc8113mr1559640c88.13.1797507338472;
        Thu, 17 Dec 2026 03:35:38 -0800 (PST)
Received: from Soun.skbroadband ([211.176.214.155])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b783dc76c5sm16668460c88.0.2026.12.17.03.35.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 03:35:37 -0800 (PST)
From: Kyungjae Lee <holyting07@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>
Cc: ntfs@lists.linux.dev
Subject: [PATCH] ntfs: fix bio sector and length for unaligned synchronous attribute writes
Date: Thu, 17 Dec 2026 20:35:13 +0900
Message-ID: <20261217113513.568-1-holyting07@gmail.com>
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

ntfs_inode_attr_pwrite() can write an attribute range synchronously.
ntfs_ib_write() uses this for directory index (INDX) blocks when
icx->sync_write is set, which ntfs_icx_ib_sync_write() does when
ntfs_inode_sync_filename() updates the parent directory entry during
inode writeback.

The synchronous path builds the bio from the start of the folio and
ignores the offset of the data inside it:

 - the VCN is taken from folio->index, and lcn_folio_off is only set
   when the cluster is larger than a page, so the bio is aimed at the
   cluster holding the start of the folio instead of the one holding
   the data;
 - the bio length is min(run bytes, folio_size(folio)) while the data
   starts at 'offset', so bio_add_folio(bio, folio, length, offset) can
   cover up to 'offset' bytes past the end of the folio.

An index block that does not start at a folio boundary (index records
smaller than the folio, e.g. 2048-byte records with 4K pages, or the
default 4096-byte records with 16K pages) is therefore written to the
wrong place on disk, which corrupts the directory index. When the run
extends past the folio, the write also reads memory beyond the folio
and stores it on disk:

  BUG: KASAN: use-after-free in copy_folio_from_iter_atomic+0xa10/0x1920
  Read of size 2048 at addr ffff8880192b8000 by task kworker/u8:0/13

Use the byte position folio_pos(folio) + offset: derive the VCN and the
offset inside the cluster from it, include that offset when counting the
clusters to write, limit the first bio to the rest of the run and of the
folio, and start following runs at offset 0 of their first cluster.

The problem was found by code review with an AI assistant and confirmed
under QEMU on x86_64 with KASAN and on arm64 with 16K pages.

Fixes: af0db57d4293 ("ntfs: update inode operations")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-4-8
Signed-off-by: Kyungjae Lee <holyting07@gmail.com>
---
Based on ntfs-next; applies unchanged to mainline db76e4b3b62c.
Tested on v7.4-rc7, where this function is identical:
 - arm64 with 16K pages, volumes made by mkntfs with 4K and 64K
   clusters: the directory index is no longer corrupted and no bio
   crosses the end of the folio.
 - x86_64 with KASAN and 2048-byte index records: no KASAN report and
   all index blocks stay in place.
Builds without warnings with W=1 on ntfs-next. A reproducer has been
sent privately to the maintainers.

 fs/ntfs/inode.c | 18 ++++++++----------
 1 file changed, 8 insertions(+), 10 deletions(-)

diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
index 9ce6d028ebe0..1e9405683657 100644
--- a/fs/ntfs/inode.c
+++ b/fs/ntfs/inode.c
@@ -4022,7 +4022,8 @@ static s64 __ntfs_inode_non_resident_attr_pwrite(struct inode *vi,
 		if (sync) {
 			struct ntfs_volume *vol = ni->vol;
 			s64 lcn, lcn_count;
-			unsigned int lcn_folio_off = 0;
+			u64 wpos = folio_pos(folio) + offset;
+			unsigned int lcn_folio_off = wpos & vol->cluster_size_mask;
 			struct bio *bio;
 			u64 rl_length = 0;
 			s64 vcn;
@@ -4030,9 +4031,9 @@ static s64 __ntfs_inode_non_resident_attr_pwrite(struct inode *vi,
 			int bio_err;
 
 			lcn_count = max_t(s64, 1,
-					  ntfs_bytes_to_cluster(vol, attr_len +
+					  ntfs_bytes_to_cluster(vol, lcn_folio_off + attr_len +
 								vol->cluster_size - 1));
-			vcn = ntfs_pidx_to_cluster(vol, folio->index);
+			vcn = ntfs_bytes_to_cluster(vol, wpos);
 
 			do {
 				down_write(&ni->runlist.lock);
@@ -4052,11 +4053,6 @@ static s64 __ntfs_inode_non_resident_attr_pwrite(struct inode *vi,
 				}
 				up_write(&ni->runlist.lock);
 
-				if (vol->cluster_size_bits > PAGE_SHIFT) {
-					lcn_folio_off = folio->index << PAGE_SHIFT;
-					lcn_folio_off &= vol->cluster_size_mask;
-				}
-
 				bio = bio_alloc(vol->sb->s_bdev, 1, REQ_OP_WRITE,
 						GFP_NOIO);
 				bio->bi_iter.bi_sector =
@@ -4064,8 +4060,10 @@ static s64 __ntfs_inode_non_resident_attr_pwrite(struct inode *vi,
 							lcn_folio_off);
 
 				length = min_t(unsigned long,
-					       ntfs_cluster_to_bytes(vol, rl_length),
-					       folio_size(folio));
+					       ntfs_cluster_to_bytes(vol, rl_length) -
+					       lcn_folio_off,
+					       folio_size(folio) - offset);
+				lcn_folio_off = 0;
 				if (!bio_add_folio(bio, folio, length, offset)) {
 					ret = -EIO;
 					bio_put(bio);

base-commit: 28362f5590aa5c10ec016da6e61c3b3ce6827aea
-- 
2.52.0.windows.1

