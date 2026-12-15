Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797312129;
	b=yvsfEZmTE8sxnOYJh0LWDMocu49SNfxzfuz3Lkk4/2aexGDhTcjFwLVW20oahrTeClMz
	 eLwgvfsSNUh2QgUBub5BoPQFjgnC2gEe9T25B9/+CpLlJ6U/dKw6r3bjQYxnh9W4xcUAC
	 YrLgEJp2om2knNooDf5I0ShomAJYgUR4XJI1XTOFS76Ch1SohwLWw7HiIrelSIHknt/89
	 LPC5S/ugqKf+6ALRCfnNC/9XKGLlt6dpy3+PXY3At7ksZInWpFV0a7KGkD2mIVQJgQc8U
	 TddWzjSmaQy5HKruPpoz8ys3lKzmQFd8YBh3kzLnLxScEbvJrlWzf0wEictT38Rbl7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797312129;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hrPR8JDJJqqTFMj87c7vwN4+xRTxKSNjbo2n2op5HgM=;
	b=4Fxcl1OR4GMmoTr3kwK0qmqwn2fMOQQh8HVNYkPiy3ldY9C21m7N+iLAHEaZdmBgt1kw
	 6WNR4RFGnTFhMpmCX5FralydvYYXr10h6BfDj1AFbj1hX2RA8jrTKNplb9t+OnBrFWIEO
	 0lckrQ0NaDfvxl3v7WPD50WJaKWIMEHGhwa15//4MXzaxw1zfinykseXrfPvj5UHO75fO
	 5/lEFBowL5ovmkDkRQAlXEClOxcpQ++4XsuHoEofa2HcuHVJdoZCNLmywZuoWI8cTv18x
	 6ULroXbY1A2ZJvhyY0WPu5uGZV4bEi+YGT8oSJ5FtJXFh8s0f+YwSMCG2lQDjJJtctQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gVwdUihO;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42033606A31D
	for <ntfs@lists.linux.dev>; Tue, 15 Dec 2026 05:22:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42033606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gVwdUihO
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b564fe29cfso165595a91.3
        for <ntfs@lists.linux.dev>; Mon, 14 Dec 2026 21:22:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797312128; x=1797916928; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hrPR8JDJJqqTFMj87c7vwN4+xRTxKSNjbo2n2op5HgM=;
        b=gVwdUihOQN0V5dRtSNNxYoDyhxLMIG/hcW0huXisrzNirBZyyilwZG9Xci3uhQ1qQv
         VgsIcbQ5JWE+VoCNzu2zaKnX4gD43VGRS+5Et7XgUr5CB82+f3WvDb+YClpweCYzGwgZ
         avREXmDCfsu/RA3x1Dz+0Gz8VKrLcevVVDhDrQXklyS4rYBf0yVqOrOOqBkWZIOHpmsk
         blxMHpTU6Yvp4H3vXejn6Ku0HBoMReRP4jIF8tI5E57+qJU3IVPVB6VfdM34KR3/3t2Z
         kselj/TKO9vksJbQ5qOzElS2kQh/WjHgCKTuWOehZvi+YzMQ/KE+hEHGzRkdSKzRkPzh
         ZqTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797312128; x=1797916928;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hrPR8JDJJqqTFMj87c7vwN4+xRTxKSNjbo2n2op5HgM=;
        b=pjKvHhAJIio92DEqMdEAymbHa3vImYQSxbotmCnj71C3loihyjWURJ8fpgbyB7Itv4
         hKYJ0NhTOLZ77JEtsbnSdbe6DwNnneuLZqeFmyeAg42EZyo/0k6rmGtbHcL+IKH8rtub
         pmlHaAup24GYmt7ZJ57DZ4/VlW/eT9S/3LUDbs4ZT612scvJvv9B+oz5xHoPe57gGyIt
         PzOaTsPUqaW4zVr36qjQE14eut0ZI2pINYAOWgGb+dPKPZHLWg3Knply2I1R0uu6+oSv
         wSUuUrJFox3RKyJicpPFpT68GoGitWxh1tQ7DcNTbCEqM7KefLFsMF5LSbzUtfhDs+St
         hH5A==
X-Forwarded-Encrypted: i=1; AL+hErHTTXuDW275SXJw8+axgqCbsdRAl+PGwFEtBzarnS0opIFw2my38HoTkkwl4BjOqLRVWO3E@lists.linux.dev
X-Gm-Message-State: AB4q+uEd8CBike1wnzDhLT0LlKkULB+KzbmeA0VK3dWBrjZOMJ+TPJEe
	+fGoO1NXX2wzuTXFs7gTphZiqC/6buDIxfIz7DskioDa/nuvBxQcHJ1K
X-Gm-Gg: AZFdTZek1w8Vv9IDZzao+c8CjTGfo34m2jO6YywBpviwQMtGv3T6l5l3At0TIMuVvC/
	y6WuW5k0cSqtZaklyagc/FHtpOIk+e3fpe2FacFm6ZPcI0ewip26esfw+V6eUakM+fsI8Nm7E8/
	qgSjKEyCjO15qEjrgGvYMGEOCDworVi1ugHhDyuu27FAGB7UwK0y7YuKNfH88UT7klAlwo+dpS3
	Yia99+fsQ3qr5JKSPYOFPmlquQgGfPQGEAd+wG+OQ+OfHBxoEuMZL5M0Hf+Imj+QXo4j5V+oWtK
	vvR9QU32tj0SPR3yh6Mpixk5aRhM+ffRtFpaRCdjYIZYdU4AFOlPm8pB8Cuuj91LeAf/5/R7b1O
	XKQDmFxla3VeuzWIU0DPK2hOumOy2faDuLAIN9ugnOXVu5v4sAhmAE7guEKcPXsr24UgniyV1hu
	i47jBY7f4+FuNthnU6BqkPKs/VzSolyYW3qNjxfWKEbfhlL8NzLsFlD7bUILo0NYgdzIOSBG3IG
	M4Bg0YwOUrlu9h0YNC6vlVfWAyZSJcArDlZytPkCyldJt2gGwtRqyClAvTgMC2fWyubQfwW1XyN
	2fNqWxNMct4GRpK3l10OEan77O+zfawWbI9jn2uxKpWPIopa31kp47uqWHFLbIKzqi04/KuWkzx
	Mo8IfQaBHuK7Z
X-Received: by 2002:a17:90a:d887:b0:3b3:b636:763c with SMTP id 98e67ed59e1d1-3b8ea00fa7cmr7047623a91.22.1797312128409;
        Mon, 14 Dec 2026 21:22:08 -0800 (PST)
Received: from hyunchul-PC01.tail461a24.ts.net ([211.173.3.137])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934e35153sm1352653a91.1.2026.12.14.21.22.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 21:22:07 -0800 (PST)
From: Hyunchul Lee <hyc.lee@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Hyunchul Lee <hyc.lee@gmail.com>,
	Baolin Liu <liubaolin@kylinos.cn>,
	ntfs@lists.linux.dev
Subject: [PATCH] ntfs: preserve the runlist on insert range allocation failure
Date: Tue, 15 Dec 2026 14:21:56 +0900
Message-ID: <20261215052156.581038-1-hyc.lee@gmail.com>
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

ntfs_rl_insert_range() splits a run or extends an adjacent run before
allocating the replacement runlist. If allocation fails, the caller
keeps the modified runlist, leaving a gap or overlap in the inode's
VCN mappings.

Record the merge lengths while sizing the replacement. Apply the split
and merge adjustments only to the copied runs, then let the existing
VCN update loop set the start of the trailing runs. This keeps the
original runlist intact on error without changing the allocation size.

Fixes: 11ccc9107dc4 ("ntfs: update runlist handling and cluster allocator")
Closes: https://sashiko.dev/#/bug/linux-7a64c565-8f09-42fb-94dc-65e2b64ffc2b
Signed-off-by: Hyunchul Lee <hyc.lee@gmail.com>
---
 fs/ntfs/runlist.c | 29 ++++++++++++++++-------------
 1 file changed, 16 insertions(+), 13 deletions(-)

diff --git a/fs/ntfs/runlist.c b/fs/ntfs/runlist.c
index 76ba6ab72b8a..4815246a27fc 100644
--- a/fs/ntfs/runlist.c
+++ b/fs/ntfs/runlist.c
@@ -1794,6 +1794,7 @@ struct runlist_element *ntfs_rl_insert_range(struct runlist_element *dst_rl, int
 {
 	struct runlist_element *i_rl, *new_rl, *src_rl_origin = src_rl;
 	struct runlist_element dst_rl_split;
+	s64 merge_left = 0, merge_right = 0;
 	s64 start_vcn;
 	int new_1st_cnt, new_2nd_cnt, new_3rd_cnt, new_cnt;
 
@@ -1829,10 +1830,6 @@ struct runlist_element *ntfs_rl_insert_range(struct runlist_element *dst_rl, int
 		dst_rl_split.vcn = i_rl[0].vcn;
 		dst_rl_split.length = start_vcn - i_rl[0].vcn;
 		dst_rl_split.lcn = i_rl[0].lcn;
-
-		i_rl[0].vcn = start_vcn;
-		i_rl[0].length -= dst_rl_split.length;
-		i_rl[0].lcn += dst_rl_split.length;
 	} else {
 		struct runlist_element *dst_rle, *src_rle;
 merge_src_rle:
@@ -1845,7 +1842,7 @@ struct runlist_element *ntfs_rl_insert_range(struct runlist_element *dst_rl, int
 		src_rle = &src_rl[0];
 		if (new_1st_cnt > 0 && ntfs_rle_lcn_contiguous(dst_rle, src_rle)) {
 			WARN_ON(dst_rle->vcn + dst_rle->length != src_rle->vcn);
-			dst_rle->length += src_rle->length;
+			merge_left = src_rle->length;
 			src_rl++;
 			src_cnt--;
 		} else {
@@ -1854,7 +1851,7 @@ struct runlist_element *ntfs_rl_insert_range(struct runlist_element *dst_rl, int
 			src_rle = &src_rl[src_cnt - 1];
 
 			if (ntfs_rle_lcn_contiguous(dst_rle, src_rle)) {
-				dst_rle->length += src_rle->length;
+				merge_right = src_rle->length;
 				src_cnt--;
 			}
 		}
@@ -1869,6 +1866,8 @@ struct runlist_element *ntfs_rl_insert_range(struct runlist_element *dst_rl, int
 
 	/* Copy the @dst_rl's first half to @new_rl */
 	ntfs_rl_mc(new_rl, 0, dst_rl, 0, new_1st_cnt);
+	if (merge_left)
+		new_rl[new_1st_cnt - 1].length += merge_left;
 	if (dst_rl_split.lcn >= LCN_HOLE) {
 		ntfs_rl_mc(new_rl, new_1st_cnt, &dst_rl_split, 0, 1);
 		new_1st_cnt++;
@@ -1883,16 +1882,20 @@ struct runlist_element *ntfs_rl_insert_range(struct runlist_element *dst_rl, int
 
 		ntfs_rl_mc(new_rl, new_1st_cnt + new_2nd_cnt,
 			   dst_rl, dst_1st_cnt, new_3rd_cnt);
+		rl_3rd = &new_rl[new_1st_cnt + new_2nd_cnt];
+		if (dst_rl_split.lcn >= LCN_HOLE) {
+			rl_3rd->length -= dst_rl_split.length;
+			rl_3rd->lcn += dst_rl_split.length;
+		} else if (merge_right) {
+			rl_3rd->length += merge_right;
+		}
 		/* Update vcn of the @dst_rl's second half runs to reflect
 		 * appended @src_rl.
 		 */
-		if (new_1st_cnt + new_2nd_cnt == 0) {
-			rl_3rd = &new_rl[new_1st_cnt + new_2nd_cnt + 1];
-			rl = &new_rl[new_1st_cnt + new_2nd_cnt];
-		} else {
-			rl_3rd = &new_rl[new_1st_cnt + new_2nd_cnt];
-			rl = &new_rl[new_1st_cnt + new_2nd_cnt - 1];
-		}
+		if (new_1st_cnt + new_2nd_cnt == 0)
+			rl = rl_3rd++;
+		else
+			rl = rl_3rd - 1;
 		do {
 			rl_3rd->vcn = rl->vcn + rl->length;
 			if (rl_3rd->length <= 0)
-- 
2.43.0

