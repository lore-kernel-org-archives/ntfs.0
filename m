Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797315385;
	b=pLqe25BJ5c1QqNQOkOP0mHihgYERlkBIKVoa++Nd7AIL5tmygUHxY5PBG/2LmNl+5bZ1
	 4VuFzL5wCjD6KZtLIrds/PnuM9kIRrFsKN9Q/1/R0XppGbNntT9GGA01jl+VAeoWi1Ipt
	 S2L7f9UMIbAMtMnHDL2xlo1+xc72FY4weD7CfFSmGB9Rd7esklxLzl7F0/roiuhB6On3c
	 fIAtAaVYDuS9vgn9H+nBX71pCeUmvFkxw5guIZ51pWwweDzfD6gulVFER8BWNuDo3cYt7
	 1JYZkCKBNbJmTIEBiYycSk+izb1+PFZkMK3O5igBoG8vw6tFOlyyiu+o9YDwAInPlvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797315385;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XnfhfyUFRbIGuPOXhAFq7lPENLKurus5a/Y7VKF6YDY=;
	b=UuEBDjQm424sJ1vE4SGFn/PDvwWG70d4O5TAbsgI4IQwq+WixZwfZTgy57/zaqrbVccT
	 3SUhXpnzzKIfNBci2bRz9Rm5FCC3EM3S5rovM8A6mj0Hb1T4KaRzjHwMszhzO2s7sCEUL
	 1vZx9Rh8eldTUNc9Kx7tD3hQz4A4ziVpH2dJMbDTu+wqJ7mlaKDAxyyv5wzBztyI39S1s
	 7ZgnqjKeYSySq/VQgPUxmmaKah6zgzT15rrUNHgRWNjCfUHMSwaH+zfegtaYhxVxuqXpN
	 1GGbTE0vZs+FlLS/Dxqys4nPQD0GWgFX926jOgFdZ0rAu1OyTXflyWfgeTnA44am1Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UJM1c5KC;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20AA2606A31D
	for <ntfs@lists.linux.dev>; Tue, 15 Dec 2026 06:16:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20AA2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UJM1c5KC
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2efddf749e5so3946665ad.1
        for <ntfs@lists.linux.dev>; Mon, 14 Dec 2026 22:16:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797315384; x=1797920184; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XnfhfyUFRbIGuPOXhAFq7lPENLKurus5a/Y7VKF6YDY=;
        b=UJM1c5KCIhy4kXoNtN0w/E/++2gYeVmn7xOcT0vseMhSZh2pqaSKG8BhBEkxrDjT21
         dViJAXSbEnkY7mI2eT8Vbj1E4FRhP7xT+KTk/qcQxcC5LAqW6uro812i8EdpESXyKB4v
         Y5LsC8nQ9Mo6SCmufLyGKouA3sy0TrgnmPxlmGSPgbbxOMaIZuB/7yq/KvZNusvq+huf
         s1z7NI0tVOWzbPxnDmvZHEI12xg+8CQjqt8e+iYIgcUcoMQaQEzpQDqeX8QRH7dEimmi
         oN3ys5A21fWDzoQr4qpfWh1xCRXu0f4os3cOFnZYXSjwI72gKcWyrO22VWKkEKNtF7sD
         W/9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797315384; x=1797920184;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XnfhfyUFRbIGuPOXhAFq7lPENLKurus5a/Y7VKF6YDY=;
        b=aLdGsB15+njqZjZfPAeNwNk6bkdOAvuaIcTttHYq8MR8oxFPmOv9RmtdC6R6Cbulj+
         RLUxQYCpTxsJtHwmtjsYtQ9f3zdAUfUMPKAbtq31no5UsntW1jBa3eCFmcKoGAPXswDK
         j2U7I2Nv7TScS4E52HELTkT05d5Fo1sC6hUtZjO148LirDDnBTqz7IXkN4sGgkY1FmyK
         yHzOWakONvwx/thpa3JWAxbYaVESJgZ4ZdnHfR/a0r/V3lTDOIbkIPh5PunNlnfi5em9
         sK1lXUMZO8H+omelqZcKnXkbMHK4XkNHoF9zuoCAvMBy3Rxak9/k0iAlUHBF32QkVJVA
         1kjg==
X-Forwarded-Encrypted: i=1; AL+hErErGi2WhsnU8fAf50dOUEFY1uB2JfWubjQTeKuf4iBgi3DrclPNpQp1yEeE6C8ES71ksKLL@lists.linux.dev
X-Gm-Message-State: AB4q+uGAaEn9itIk3y9mmIufIRoF3s6dnbyf9mA/X7QMdX+waic+SnlH
	KtpkJpkCIGGBwvXHeEqhQzK8Mm/vE1S2tN27myGUWOt4Jvrzr0vfzNxP
X-Gm-Gg: AZFdTZdQCsf9uHoZsK0bNTEpTubXH5p+HKjxg2ZwllNT0XsQNjnFh2zT9R3MLSWlJyF
	v/DKMdQlv1Sqt94lPuZaNLn4LcQMJuLc460cBmQg2ZLFST6N5FPWXa/hzDWJonx199rZTVr0EKG
	AtRSxagocbdM+xz/TbTWHgIVHy4DADx8sKKX35AqXBNCHH22JdcBkI+7Pna2pXZHwQ7csjHYtcJ
	iqLtag1ru8+qq46IoDtmFUbHPqmyY9do9at/zBv8yKSXxBuszOJvBQ01nti3F4JFYCy9TP5pjcr
	010QSUU9QYrL8l8bVWTuvXr4IEQiPbk1AMNooKLSBmz07VOyxSTMnC5hAyE6tKVEbl9sFnvNH0M
	XDUse1bI6CXjUXEaG975VcpGxLH4M1sMihDYcEuJaYcx8GbXu37ApyPbQHSBF4TuurORG9AErFR
	+fM8GqgF1JLmbXVRbEWouHZikbS5L65qSqrVQmO+I+PVQ/+9dqDvWWL1htdwnsNYymWSXV3Qnqw
	WLlFegMqtBIamQ3EcCwWHwhDVKQ2B20UkZ4tRksWFM/b7i/BbwE4J7Z2RR+kR2jKhF3h/P8VNz/
	sxyUSq/hyFdM8VNtXvh+8wLTkZdviF0Xx7Ov19mCsW5mj1Qx6uzgj5+BCbhqkFeI6a7RunfZxQO
	2VejBWnGaiEDT
X-Received: by 2002:a17:902:db05:b0:2f0:68e1:ffbd with SMTP id d9443c01a7336-2f504136236mr9313765ad.19.1797315384258;
        Mon, 14 Dec 2026 22:16:24 -0800 (PST)
Received: from hyunchul-PC01.tail461a24.ts.net ([211.173.3.137])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509baeff3sm7388685ad.54.2026.12.14.22.16.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 22:16:23 -0800 (PST)
From: Hyunchul Lee <hyc.lee@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Hyunchul Lee <hyc.lee@gmail.com>,
	Baolin Liu <liubaolin@kylinos.cn>,
	ntfs@lists.linux.dev
Subject: [PATCH] ntfs: insert a hole directly into the runlist
Date: Tue, 15 Dec 2026 15:16:15 +0900
Message-ID: <20261215061615.798860-1-hyc.lee@gmail.com>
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

FALLOC_FL_INSERT_RANGE always inserts a single hole. The attribute
code allocates two temporary runlist elements and looks up the
insertion point before ntfs_rl_insert_range() looks it up again.
Splitting a run also adds the split offset to the right half's LCN
even when the LCN is a delayed allocation marker.

Pass the VCN and length directly to ntfs_rl_insert_hole(). Locate the
insertion point while validating the mapped runs and terminator under
the runlist write lock. Extend an existing hole in place when possible.
Otherwise allocate one replacement array, copy the prefix and suffix
and adjust only physical LCNs when splitting a run. This keeps the
original mappings intact if allocation fails.

Shift the trailing VCNs including the terminator and invalidate the
lookup hint before returning to the attribute code.

Signed-off-by: Hyunchul Lee <hyc.lee@gmail.com>
---
 fs/ntfs/attrib.c  |  32 +--------
 fs/ntfs/runlist.c | 177 ++++++++++++++++------------------------------
 fs/ntfs/runlist.h |   3 +-
 3 files changed, 65 insertions(+), 147 deletions(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index 33ce9b81ffcd..ced5665ccc0f 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -5885,51 +5885,23 @@ int ntfs_non_resident_attr_insert_range(struct ntfs_inode *ni, s64 start_vcn, s6
 {
 	struct ntfs_inode *base_ni = ntfs_base_inode(ni);
 	struct ntfs_volume *vol = ni->vol;
-	struct runlist_element *hole_rl, *rl;
 	struct ntfs_attr_search_ctx *ctx;
 	int ret;
-	size_t new_rl_count;
 
 	if (ni->type != AT_DATA)
 		return -EOPNOTSUPP;
 	if (start_vcn > ntfs_bytes_to_cluster(vol, ni->allocated_size))
 		return -EINVAL;
 
-	hole_rl = kmalloc(sizeof(*hole_rl) * 2, GFP_NOFS);
-	if (!hole_rl)
-		return -ENOMEM;
-	hole_rl[0].vcn = start_vcn;
-	hole_rl[0].lcn = LCN_HOLE;
-	hole_rl[0].length = len;
-	hole_rl[1].vcn = start_vcn + len;
-	hole_rl[1].lcn = LCN_ENOENT;
-	hole_rl[1].length = 0;
-
 	down_write(&ni->runlist.lock);
 	ret = ntfs_attr_map_whole_runlist(ni);
+	if (!ret)
+		ret = ntfs_rl_insert_hole(&ni->runlist, start_vcn, len);
 	if (ret) {
 		up_write(&ni->runlist.lock);
-		kfree(hole_rl);
 		return ret;
 	}
 
-	rl = ntfs_rl_find_vcn_nolock(ni->runlist.rl, start_vcn);
-	if (!rl) {
-		up_write(&ni->runlist.lock);
-		kfree(hole_rl);
-		return -EIO;
-	}
-
-	rl = ntfs_rl_insert_range(ni->runlist.rl, (int)ni->runlist.count,
-				  hole_rl, 1, &new_rl_count);
-	if (IS_ERR(rl)) {
-		up_write(&ni->runlist.lock);
-		kfree(hole_rl);
-		return PTR_ERR(rl);
-	}
-	ni->runlist.rl =  rl;
-	ni->runlist.count = new_rl_count;
-
 	ni->allocated_size += ntfs_cluster_to_bytes(vol, len);
 	ni->data_size += ntfs_cluster_to_bytes(vol, len);
 	if (ntfs_cluster_to_bytes(vol, start_vcn) < ni->initialized_size)
diff --git a/fs/ntfs/runlist.c b/fs/ntfs/runlist.c
index 4815246a27fc..2399f4b08532 100644
--- a/fs/ntfs/runlist.c
+++ b/fs/ntfs/runlist.c
@@ -1788,127 +1788,74 @@ static inline bool ntfs_rle_contain(struct runlist_element *rle, s64 vcn)
 		return false;
 }
 
-struct runlist_element *ntfs_rl_insert_range(struct runlist_element *dst_rl, int dst_cnt,
-				      struct runlist_element *src_rl, int src_cnt,
-				      size_t *new_rl_cnt)
+/*
+ * Insert a hole into a fully mapped runlist under its write lock.
+ * On error the caller retains the original runlist and count.
+ */
+int ntfs_rl_insert_hole(struct runlist *runlist, s64 vcn, s64 len)
 {
-	struct runlist_element *i_rl, *new_rl, *src_rl_origin = src_rl;
-	struct runlist_element dst_rl_split;
-	s64 merge_left = 0, merge_right = 0;
-	s64 start_vcn;
-	int new_1st_cnt, new_2nd_cnt, new_3rd_cnt, new_cnt;
-
-	if (!dst_rl || !src_rl || !new_rl_cnt)
-		return ERR_PTR(-EINVAL);
-	if (dst_cnt <= 0 || src_cnt <= 0)
-		return ERR_PTR(-EINVAL);
-	if (!(dst_rl[dst_cnt - 1].lcn == LCN_ENOENT &&
-	      dst_rl[dst_cnt - 1].length == 0) ||
-	    src_rl[src_cnt - 1].lcn < LCN_HOLE)
-		return ERR_PTR(-EINVAL);
-
-	start_vcn = src_rl[0].vcn;
-
-	i_rl = ntfs_rl_find_vcn_nolock(dst_rl, start_vcn);
-	if (!i_rl ||
-	    (i_rl->lcn == LCN_ENOENT && i_rl->vcn != start_vcn) ||
-	    (i_rl->lcn != LCN_ENOENT && !ntfs_rle_contain(i_rl, start_vcn)))
-		return ERR_PTR(-EINVAL);
-
-	new_1st_cnt = (int)(i_rl - dst_rl);
-	if (new_1st_cnt > dst_cnt)
-		return ERR_PTR(-EINVAL);
-	new_3rd_cnt = dst_cnt - new_1st_cnt;
-	if (new_3rd_cnt < 1)
-		return ERR_PTR(-EINVAL);
-
-	if (i_rl[0].vcn != start_vcn) {
-		if (i_rl[0].lcn == LCN_HOLE && src_rl[0].lcn == LCN_HOLE)
-			goto merge_src_rle;
-
-		/* split @i_rl[0] and create @dst_rl_split */
-		dst_rl_split.vcn = i_rl[0].vcn;
-		dst_rl_split.length = start_vcn - i_rl[0].vcn;
-		dst_rl_split.lcn = i_rl[0].lcn;
-	} else {
-		struct runlist_element *dst_rle, *src_rle;
-merge_src_rle:
-
-		/* not split @i_rl[0] */
-		dst_rl_split.lcn = LCN_ENOENT;
-
-		/* merge @src_rl's first run and @i_rl[0]'s left run if possible */
-		dst_rle = &dst_rl[new_1st_cnt - 1];
-		src_rle = &src_rl[0];
-		if (new_1st_cnt > 0 && ntfs_rle_lcn_contiguous(dst_rle, src_rle)) {
-			WARN_ON(dst_rle->vcn + dst_rle->length != src_rle->vcn);
-			merge_left = src_rle->length;
-			src_rl++;
-			src_cnt--;
-		} else {
-			/* merge @src_rl's last run and @i_rl[0]'s right if possible */
-			dst_rle = &dst_rl[new_1st_cnt];
-			src_rle = &src_rl[src_cnt - 1];
-
-			if (ntfs_rle_lcn_contiguous(dst_rle, src_rle)) {
-				merge_right = src_rle->length;
-				src_cnt--;
-			}
-		}
+	struct runlist_element *rl = runlist->rl;
+	size_t count = runlist->count, pos = 0, i;
+	s64 end = 0;
+
+	if (!rl || !count)
+		return -EIO;
+
+	/* Locate the insertion point and validate before extending a hole. */
+	for (i = 0; i < count - 1; i++) {
+		if (rl[i].vcn != end || rl[i].length <= 0 ||
+		    rl[i].lcn < LCN_HOLE ||
+		    check_add_overflow(end, rl[i].length, &end))
+			return -EIO;
+		if (end <= vcn)
+			pos = i + 1;
 	}
+	if (rl[i].vcn != end || rl[i].length || rl[i].lcn != LCN_ENOENT)
+		return -EIO;
+	if (vcn < 0 || vcn > end || len <= 0 || end > S64_MAX - len)
+		return -EINVAL;
 
-	new_2nd_cnt = src_cnt;
-	new_cnt = new_1st_cnt + new_2nd_cnt + new_3rd_cnt;
-	new_cnt += dst_rl_split.lcn >= LCN_HOLE ? 1 : 0;
-	new_rl = kvzalloc_objs(*new_rl, new_cnt, GFP_NOFS);
-	if (!new_rl)
-		return ERR_PTR(-ENOMEM);
-
-	/* Copy the @dst_rl's first half to @new_rl */
-	ntfs_rl_mc(new_rl, 0, dst_rl, 0, new_1st_cnt);
-	if (merge_left)
-		new_rl[new_1st_cnt - 1].length += merge_left;
-	if (dst_rl_split.lcn >= LCN_HOLE) {
-		ntfs_rl_mc(new_rl, new_1st_cnt, &dst_rl_split, 0, 1);
-		new_1st_cnt++;
-	}
-	/* Copy the @src_rl to @new_rl */
-	ntfs_rl_mc(new_rl, new_1st_cnt, src_rl, 0, new_2nd_cnt);
-	/* Copy the @dst_rl's second half to @new_rl */
-	if (new_3rd_cnt >= 1) {
-		struct runlist_element *rl, *rl_3rd;
-		int dst_1st_cnt = dst_rl_split.lcn >= LCN_HOLE ?
-			new_1st_cnt - 1 : new_1st_cnt;
-
-		ntfs_rl_mc(new_rl, new_1st_cnt + new_2nd_cnt,
-			   dst_rl, dst_1st_cnt, new_3rd_cnt);
-		rl_3rd = &new_rl[new_1st_cnt + new_2nd_cnt];
-		if (dst_rl_split.lcn >= LCN_HOLE) {
-			rl_3rd->length -= dst_rl_split.length;
-			rl_3rd->lcn += dst_rl_split.length;
-		} else if (merge_right) {
-			rl_3rd->length += merge_right;
+	if (pos && rl[pos].vcn == vcn && rl[pos - 1].lcn == LCN_HOLE)
+		pos--;
+	if (rl[pos].lcn == LCN_HOLE) {
+		rl[pos].length += len;
+	} else {
+		struct runlist_element *new_rl, *tail;
+		s64 offset = vcn - rl[pos].vcn;
+		size_t extra = offset ? 2 : 1;
+
+		if (rl[pos].lcn > S64_MAX - offset)
+			return -EIO;
+		new_rl = kvmalloc_objs(*new_rl, size_add(count, extra), GFP_NOFS);
+		if (!new_rl)
+			return -ENOMEM;
+
+		tail = new_rl + pos + extra;
+		memcpy(new_rl, rl, pos * sizeof(*rl));
+		memcpy(tail, rl + pos, (count - pos) * sizeof(*rl));
+		if (offset) {
+			new_rl[pos] = rl[pos];
+			new_rl[pos].length = offset;
+			pos++;
+			tail->vcn = vcn;
+			tail->length -= offset;
+			if (tail->lcn >= 0)
+				tail->lcn += offset;
 		}
-		/* Update vcn of the @dst_rl's second half runs to reflect
-		 * appended @src_rl.
-		 */
-		if (new_1st_cnt + new_2nd_cnt == 0)
-			rl = rl_3rd++;
-		else
-			rl = rl_3rd - 1;
-		do {
-			rl_3rd->vcn = rl->vcn + rl->length;
-			if (rl_3rd->length <= 0)
-				break;
-			rl = rl_3rd;
-			rl_3rd++;
-		} while (1);
+		new_rl[pos].vcn = vcn;
+		new_rl[pos].lcn = LCN_HOLE;
+		new_rl[pos].length = len;
+		kvfree(rl);
+		rl = new_rl;
+		runlist->rl = rl;
+		runlist->count += extra;
 	}
-	*new_rl_cnt = new_1st_cnt + new_2nd_cnt + new_3rd_cnt;
 
-	kvfree(dst_rl);
-	kvfree(src_rl_origin);
-	return new_rl;
+	/* Shift the following runs, including the terminator. */
+	for (i = pos + 1; i < runlist->count; i++)
+		rl[i].vcn += len;
+	runlist->rl_hint = -1;
+	return 0;
 }
 
 struct runlist_element *ntfs_rl_punch_hole(struct runlist_element *dst_rl, int dst_cnt,
diff --git a/fs/ntfs/runlist.h b/fs/ntfs/runlist.h
index 0d4c32b1a338..a61b73d736b3 100644
--- a/fs/ntfs/runlist.h
+++ b/fs/ntfs/runlist.h
@@ -87,8 +87,7 @@ int ntfs_rl_truncate_nolock(const struct ntfs_volume *vol,
 		struct runlist *const runlist, const s64 new_length);
 int ntfs_rl_sparse(struct runlist_element *rl);
 s64 ntfs_rl_get_compressed_size(struct ntfs_volume *vol, struct runlist_element *rl);
-struct runlist_element *ntfs_rl_insert_range(struct runlist_element *dst_rl, int dst_cnt,
-		struct runlist_element *src_rl, int src_cnt, size_t *new_cnt);
+int ntfs_rl_insert_hole(struct runlist *runlist, s64 vcn, s64 len);
 struct runlist_element *ntfs_rl_punch_hole(struct runlist_element *dst_rl, int dst_cnt,
 		s64 start_vcn, s64 len, struct runlist_element **punch_rl,
 		size_t *new_rl_cnt);
-- 
2.43.0

