Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797519143;
	b=FcrMQ+zFoZAS5ofYKR3UW8mLdpHn5j96y7dsX6h+WmMPdHmq5B53i3Lzgj3jnMTkwlm2
	 jkAxv+2E7yypGA9/NEHTBUTNuKRAFbQAN93H94eBH8xzYAvg/MqCPM82rhAOA6Zmc9mWF
	 oQGsjl7mX7YmOVTCDJGMTwk+9HAk7KpA1P5bnb2CUMy+m674yjewJa963Do586CJ3kGE3
	 Nj9ZqWDjVbyiZWwWyr707pA1L3GuoR+WhRU1bwA8hqNN7fnevT3Zz8mTMgnmZ8ICkWJeM
	 RX35PjSVOapNS8c+jnkf7H+yKsu4ytdqMDQVgTKiqKZyxc9OxHQ0Z42l0NO4Ma1aqfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519143;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zZMiV511f+YQjx/CuREolCGKIOnBUXQOslepWJs87o8=;
	b=wlsKhfEKSAX7+kjSfQtx35r4v/SZ7t3F1lgdMppIgnwkVEAjmfMs3lFb/xQinEwmZu+O
	 8OfJrx5mqSDXcMe1RUrkHioiISTN0/vyjZSV7balPFYm+TwU9I7tN6/x2hWx+H0jCKz/c
	 jX2mPOWiksbHzbIDUgGc5k6b0Ym8QKGM8JwAUQ8dN2X+3H2bus+DB7/qK2O3sgbiYuDzj
	 gVUb6Lp6A/mZ2djxEqz4dH4fVFrhdXqi1XTgBh91G85ijUL0rBbsE8ERZAvQNoG9fpemO
	 964Mk1W7Sw0lPwyR/h8Wj2VCxxpRbaP+AjYuIwcxIJv0iaNRjVs9G2xE+KP8B6pRGAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i7XemBko;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A99A8606A31D
	for <ntfs@lists.linux.dev>; Thu, 17 Dec 2026 14:52:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A99A8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i7XemBko
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38a456f1491so2216765eec.1
        for <ntfs@lists.linux.dev>; Thu, 17 Dec 2026 06:52:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797519142; x=1798123942; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zZMiV511f+YQjx/CuREolCGKIOnBUXQOslepWJs87o8=;
        b=i7XemBkofHRn9yir4hEFt84aPoqCosp5Fy/kvP4DsEe5A6DLg1lsEtBYxvF7gPc6XR
         nc9ZNV0zBfc7rYaZFZpRDA+zqzKjxIWINxmQpeWhkPe8sNr4zhRSXo4/gLOeLi1pTs9+
         gj3hD7Ew663/GLdvetl0tXQ644tKBOfzWFL99o7OUfR+cQVA7QH5alkP6BMv2vB3XxF9
         XBN+H2i1bxRHhpLvbQEPx0r99UXNNNMMlClhGH6QYwsdFnZDkv9ldRhDGOKrvGXX9O8t
         QIABeTgFgHVavvu66nGtLh17fEUXsS0I6ompIXYXVf/laJw7QmfY6nhkz3eI6dyXiPH8
         EZIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797519142; x=1798123942;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zZMiV511f+YQjx/CuREolCGKIOnBUXQOslepWJs87o8=;
        b=rSnYSlsv1Fqp/y2Q9E5xy8WUr/oAUmNld7OfLMDVXJ5Y2UJmDxvDVRfrgUyi9HBuky
         F3R5EDa6hj1OeglkF8JZEPPkSARN379COvb4eWLkQ/IeUkDsWtGZTzXk5HdD1FUxFiA3
         7n95XN+mYQHDeFhd2MtGIsqVi48Dlc9MAr4SP99y7i0VUQ432+kyVA6iDK2tzRHG6Gy6
         DQLCejNLhWndNLs0JGbQ5SY80qGeIC5VVpMCNwHXbjVY41CZMtzuiPF7FC1JhLKYbkQB
         dl3a4KXZDjl89fcwHTLU4hFtKHbcp6fHS9qLUnrxHyQdT0rixP8VzU+2Ym54Lq2bYxBx
         BDmQ==
X-Gm-Message-State: AB4q+uEhQbEohQQR08uaOYj4UndY2D0fAkoHcnVm3b5GB+BGHR6+P8Ug
	hKSoQhTF/FKywMx4ogfxU+qVs6nW54IizjGGheDHK9We0QEt+S/DXoXt
X-Gm-Gg: AZFdTZecoz/hKGQcOOQOcQ7jBOKrGeR2QsElAtYlN2N6WzIZHSJAERqg/SgeSD124br
	ImLOE0PxWqhvprr9cqr8VnrsSxqUJ9a5ngXq5P7dTLhFNoeEDjde6nx9dOiBSMpktirvURZffql
	iJ5gW2+R07/8z091z9cfRL9cckO5MaXKA+Bj4zVU6/kY4TreKEjaA/1/NYmlzNT8RhHqqCUWD6u
	kyht4a0HwJeJ/cnQWknAGfWHuITnlmD9XCVaMMNN8thX4Kfhq9roJbwW3d9DQlQYi7No+VyAzpK
	AzA9iw9n3mTyfYrYIBi+rhX+6VfnfF9WYv+L6i3PB+50L49GWvfHEz6YW3eFuhmsZPElcJ4tlXM
	OT5Q1V3RNfoWs6VPxbA2Q4KrX6USqHO/Ff0e3fzg5gXv4k4a25tQes6t5uYdOYu9HU5dD7ri2Vf
	hAHUKP/Cj+W3bnauspD8Pex6ZLf6pzgcFlZYjOtgh/aniUl6bpp/2a/x53yCkjQxZifjgQng9Po
	nprqASdJSCRcVIcCKVhr8pOIlRs+ih9aNREUOiLLC2fb3HIXPjJmJRCX8YcKs/2r2l6piWfKP70
	KB+vFOvXmHH3IFkMUcdP/TjdlvMK3g5wkQU/K9Jq6tSrTcURGDrnfpB6kvfn6u/kA46lF8GC0L5
	nx63xOhxnR++d/esJvbG9Sjk1NxRz26qDrYCl9VWV
X-Received: by 2002:a05:7300:1143:20b0:389:ade8:b005 with SMTP id 5a478bee46e88-38a72598bc4mr1900686eec.9.1797519141502;
        Thu, 17 Dec 2026 06:52:21 -0800 (PST)
Received: from Soun.skbroadband ([211.176.214.155])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a4d8e370csm22599966eec.24.2026.12.17.06.52.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:52:20 -0800 (PST)
From: Kyungjae Lee <holyting07@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>
Cc: ntfs@lists.linux.dev
Subject: [PATCH v2] ntfs: fix bio sector and length for unaligned synchronous attribute writes
Date: Thu, 17 Dec 2026 23:52:11 +0900
Message-ID: <20261217145211.213495-1-holyting07@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217113513.568-1-holyting07@gmail.com>
References: <20261217113513.568-1-holyting07@gmail.com>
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
inode writeback.  ntfs_inode_attr_pwrite() also forces a synchronous
write for attribute inodes whose base inode has no link left.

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

Write the sectors that hold the copied range instead: round the start
of the range down and its end up to the volume sector size, derive the
VCN and the offset inside the cluster from the byte position of that
start, count the clusters from it, limit each bio to the rest of the
run and of the range, and start following runs at offset 0 of their
first cluster.  The volume sector size is a multiple of the logical
block size, so bi_sector and bi_size stay aligned also for writes that
do not start on a sector boundary, such as the 1-byte $BITMAP updates.
The rest of those sectors is uptodate in the folio, which is either
filled completely or read before the copy.

The problem was found by code review with an AI assistant and confirmed
under QEMU on x86_64 with KASAN and on arm64 with 16K pages.

Fixes: af0db57d4293 ("ntfs: update inode operations")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-4-8
Signed-off-by: Kyungjae Lee <holyting07@gmail.com>
---
v2:
 - Round the written range to the volume sector size, so that bi_sector
   and bi_size stay aligned to the logical block size when the range
   does not start or end on a sector boundary (Sashiko review of v1).
 - Write only the sectors holding the range instead of the rest of the
   folio.
v1: https://lore.kernel.org/all/20261217113513.568-1-holyting07@gmail.com/

Tested on ntfs-next 5d353714fb45 with KASAN:
 - x86_64, 2048-byte index records: without the patch the directory
   index is corrupted after an append and sync; with it all index
   blocks stay in place.
 - x86_64, loop devices with 512-byte and 4096-byte logical blocks
   (mkntfs -s 512 / -s 4096, 4K and 64K clusters): create, append,
   rename and unlink in a directory with sync, and an O_TMPFILE file
   with large xattrs linked afterwards. Everything matches after a
   remount and with ntfsls/ntfscat, and every bio built by the
   synchronous path is aligned to the logical block size.
 - arm64 with 16K pages, 4K and 64K clusters: the directory index is
   no longer corrupted.
Builds without warnings with W=1. A reproducer has been sent privately
to the maintainers.

 fs/ntfs/inode.c | 28 ++++++++++++++++++----------
 1 file changed, 18 insertions(+), 10 deletions(-)

diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
index 9ce6d028ebe0..e2618ef8426a 100644
--- a/fs/ntfs/inode.c
+++ b/fs/ntfs/inode.c
@@ -4022,17 +4022,28 @@ static s64 __ntfs_inode_non_resident_attr_pwrite(struct inode *vi,
 		if (sync) {
 			struct ntfs_volume *vol = ni->vol;
 			s64 lcn, lcn_count;
-			unsigned int lcn_folio_off = 0;
+			unsigned long end;
+			unsigned int lcn_folio_off;
 			struct bio *bio;
 			u64 rl_length = 0;
 			s64 vcn;
 			struct runlist_element *rl;
 			int bio_err;
 
+			/*
+			 * The bio must be aligned to the logical block size.
+			 * Write the whole sectors holding the copied range; the
+			 * rest of them is uptodate in the folio.
+			 */
+			end = round_up(offset + attr_len, vol->sector_size);
+			offset = round_down(offset, vol->sector_size);
+			lcn_folio_off = (folio_pos(folio) + offset) &
+					vol->cluster_size_mask;
 			lcn_count = max_t(s64, 1,
-					  ntfs_bytes_to_cluster(vol, attr_len +
+					  ntfs_bytes_to_cluster(vol, lcn_folio_off +
+								end - offset +
 								vol->cluster_size - 1));
-			vcn = ntfs_pidx_to_cluster(vol, folio->index);
+			vcn = ntfs_bytes_to_cluster(vol, folio_pos(folio) + offset);
 
 			do {
 				down_write(&ni->runlist.lock);
@@ -4052,11 +4063,6 @@ static s64 __ntfs_inode_non_resident_attr_pwrite(struct inode *vi,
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
@@ -4064,8 +4070,10 @@ static s64 __ntfs_inode_non_resident_attr_pwrite(struct inode *vi,
 							lcn_folio_off);
 
 				length = min_t(unsigned long,
-					       ntfs_cluster_to_bytes(vol, rl_length),
-					       folio_size(folio));
+					       ntfs_cluster_to_bytes(vol, rl_length) -
+					       lcn_folio_off,
+					       end - offset);
+				lcn_folio_off = 0;
 				if (!bio_add_folio(bio, folio, length, offset)) {
 					ret = -EIO;
 					bio_put(bio);

base-commit: 5d353714fb45847a841faf7b95bc21eec347249f
-- 
2.43.0

