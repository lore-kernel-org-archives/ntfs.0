Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798531178;
	b=ZSaKfmUowPtKNKY0vS1D+X+ssvFb41ptxvaYW+eJ/EpE4+lBM0RioRL7OSVejmERRKR3
	 IwIwBpDaU/9uOwHLQTBOIdugnkRipfqxfRM1vt/0NGQeQcB14PVu+eQORsXM9kzLOBwMW
	 556piIE3Q1m8v4K4mmTBAzmLP6ANhfTIr+HscE53mjJwnHhSqnBUrTXaJ4OIAHmPfzwSN
	 iphzeH+9QVFPv7LVG9bgj++6qzSEd8I5+gLWZ3Gj3uRkc3GMTl7PjN0E6IT0hchBZCl3C
	 yxJXBfqAWJRbzjHf0SI7S5LkNmvtu3t5phKCMRRDdX3YgfxZexDYUavHIlpDfM6MJnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798531178;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=m3R4qjh5klrpJBsWuEa7T/azSLbxJy3f5/wGQ/5W5gU=;
	b=gZEfx9nVk+1qNLzJgm1q7U794pM3lofxxCOUHZtOsCPugR5+3+cj/3Sjj0svDBpRihRK
	 dIxM5fIf62mrDJoWhTiBoNelCXo4YIGZBI9kYDYejPP6DfVsCpQY+3x3EZOT5LaCPfm3s
	 Nw/LJ/d44g5kOnzKhAKphuiequJhhrFJS+owBFmmUOmw+9stEBxONh+ZnKicBEXC+fBWS
	 xMG+MTV9kxJQBdyc92mUdIWzBM++ubNtCXZ9A4229gPBoabmhzXpLvTlt87r4eEQ3kMpN
	 dC8g5zfhCCY2wCsxk4I1B21m9Pry6lgbkGnX9BTjyZVmrl9rgy4mLYTaOamuh24wAqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P4yMfE7H;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F233606A330
	for <ntfs@lists.linux.dev>; Tue, 29 Dec 2026 07:59:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F233606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P4yMfE7H
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-cd60c5da24cso3656860a12.0
        for <ntfs@lists.linux.dev>; Mon, 28 Dec 2026 23:59:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798531177; x=1799135977; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=m3R4qjh5klrpJBsWuEa7T/azSLbxJy3f5/wGQ/5W5gU=;
        b=P4yMfE7HO/e4zJqD2CAU68LxPt1cTZCx0/rrbh9qLhiBv/XbcGjGXcivtPuqt9cqVr
         5gLjnzNJkL3Sny+Mt5ed9/wqAr77YMj+2Y1MBYtGtILtACygpcn84pEuMlicHXyNCY3A
         dG1Wijdrc+R2dv5B36jmVXsGuvwPu2PsP3AXGu309q1NCMJRK8sj7Ghb5AW5aiZnQVh2
         0lpd/ks61KvCanbhmaVx9TFAwXNoSKgxglQcoDs7/YIo45UruU03bv5RnlZ0t1vuEGVc
         tcGFgUA89YUnThOcVGMDGDsxlwNzfAZXUTkAmjd2TylXICwG56GBOZ8rKDXUNewOz+Tz
         bsiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798531177; x=1799135977;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m3R4qjh5klrpJBsWuEa7T/azSLbxJy3f5/wGQ/5W5gU=;
        b=w5d+thRC0W34e6XdsUSG7wu+jWT57PDvVftgcuIAA3BpjQ8yEZGfai+r/J93llJN5D
         Lt5FBJonZBsq6wglEjqs3NAyC56r8jEyeqc1mAt/wOtMMAeMziF9QVRRWgf4O0GkNOKP
         FtfwV7oRopqzUkmDeeLKmVQeiSceulhDxvB7IyOHKwLV9v5Gb/qCrsV8E2knX7Xr4k62
         FpKGkoWT9kpQCI0y2eQSGjIkBfySXhBQtX/xb4lzLFiN3hUNzRhJBAOO9s2chKC4+R4m
         FvERMBItlH9WOaDZqB62TwCYEzldiNqHyCnuZLlmXLvsyzN6UWrlKmxeKxcahdMPrW1h
         5Z+A==
X-Forwarded-Encrypted: i=1; AL+hErEGVy7Ushpdhu+6x9UBddCRWsADR+28o4YuR+qIVUP4jg0kBo4mWGVnDxgQs9jpUjzouEjg@lists.linux.dev
X-Gm-Message-State: AB4q+uFCBOvpOQZcSvGAnNiPwqA6hX9T+n69/YQj3L7rQpL4DDpWAQ8r
	6cMbLzhvAnEg9W5Ljjb1LNPrN1JmqV62auZ44RuPmInMTuCxgsLDGO3d
X-Gm-Gg: AZFdTZcsSlyD8zgGSISfecjQkXgtDIA2pJ9oJVZ4YprykVjRAPUaRvMoyQNCnU3fo8O
	44hqSCIdGfaYuSUnIzfD8KAT5zvd9TYnfs1dxLKdcDsZscl01XqzPcFZ1Sw4aR4ayzaqqQWdaHh
	mzK1+CsgpJn45x6GnH8YeF2GHW1/7j1PCCAnWyKrh8paxk0fMM6KDzQQr8V1osfyAqbLztZ6PfP
	OZO0tHrbG5SafMm7pdXygZ4vlTH9wUKzAtJSsHdlqnOjB0QcF+XGyNun/RmZl3qiYI/WWTYdp0i
	Wz6gj7HLoyFml47wkMW8RlKaO87SgGxXnvcnrZvvwhaZXGCM9eWhjWxFbsqkLUk+FmBqCFjz149
	yEtsJZZsnNqbjyRZTtNyWvnYmGUz/VmxGW52k+tLGWTNZDyJvfekw/5ZJLJsQoUVfTnzElhOvyO
	/DPpYNSQwYi4PAUrNkbAMccLhs9+PIiwV4Z0lp2PVrnuGXofE697WZUdUMnX1UtzUTN6nAvfhBm
	SVfojb52zm7I+O8Lbf+6jkiXOubmMCTES/haP/nne6GCmE9rvCA0L6qav6tCvG+BFcYPcarmgaN
	h4D5RWFV3WhVb+zDZ04EXaCJObgOfOFRI5LQUFCHSaue7dOd2Y9KI2o/Yr1Vf2JP4C779hsvQLG
	YUXDNCF7n/IeJ
X-Received: by 2002:a05:6a20:430a:b0:41d:f8b2:6b1d with SMTP id adf61e73a8af0-430dd6144f9mr23076378637.41.1798531177252;
        Mon, 28 Dec 2026 23:59:37 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d143acbsm21000512a12.11.2026.12.28.23.59.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 23:59:36 -0800 (PST)
From: Wahid Khan <wahidzk0091@gmail.com>
To: linkinjeon@kernel.org
Cc: hyc.lee@gmail.com,
	liubaolin12138@163.com,
	ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Wahid Khan <wahidzk0091@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] ntfs: don't reuse an attribute instance number that is still in use
Date: Tue, 29 Dec 2026 13:29:31 +0530
Message-ID: <20261229075931.2862473-1-wahidzk0091@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The instance number of a new attribute comes from the 16-bit
next_attr_instance counter of the mft record, which wraps to zero after
65536 attributes have been added to that record. The new attribute can
then get the number of one that is still there, $STANDARD_INFORMATION for
instance.

ntfs_external_attr_find() matches an attribute list entry to a record by
instance number, then fails with -EIO when the type or name differs:

  ntfs_external_attr_find(): Base inode 0x1b contains corrupt attribute,
  mft 0x1b, type 0x30. Unmount and run chkdsk.

The damage is on disk. After unmount and mount, writing to the file and
linking it still fail.

One unprivileged task hits this by calling link() and unlink() on a file
with a few link names, after 150000 to 200000 calls, which takes seconds.
The counter is stored on disk, so it also adds up over the life of the
file.

Skip the numbers that are in use in the record. The walk stops at a
record length that does not fit, as the records after the new one have
not been checked. Under KASAN, the same calls then run past the point of
failure without errors.

Fixes: 495e90fa3348 ("ntfs: update attrib operations")
Cc: stable@vger.kernel.org
Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
---
v2:
- Stop the walk at a record length that does not fit (Sashiko).
- Not changed: next_attr_instance can still end up below a live instance.
  It already wraps without this patch, and ntfs-3g wraps the same way.

 fs/ntfs/attrib.c | 43 ++++++++++++++++++++++++++++++++++---------
 1 file changed, 34 insertions(+), 9 deletions(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index c9e5e06a3fc..1daee9fdf02 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -1654,6 +1654,37 @@ int ntfs_attr_lookup(const __le32 type, const __le16 *name,
 			val, val_len, ctx);
 }
 
+/*
+ * Instance numbers are 16 bits and wrap, so skip those which another attribute
+ * in this mft record still uses. @new is the attribute being given a number.
+ */
+static __le16 ntfs_attr_new_instance(struct mft_record *m,
+				     const struct attr_record *new)
+{
+	u16 instance = le16_to_cpu(m->next_attr_instance);
+	u8 *end = (u8 *)m + le32_to_cpu(m->bytes_in_use);
+	struct attr_record *a;
+	u32 len;
+
+again:
+	for (a = (void *)m + le16_to_cpu(m->attrs_offset);
+	     (u8 *)a + offsetofend(struct attr_record, instance) <= end &&
+	     a->type != AT_END;
+	     a = (void *)a + len) {
+		if (a != new && le16_to_cpu(a->instance) == instance) {
+			instance++;
+			goto again;
+		}
+		/* The records after @new have not been checked by a lookup. */
+		len = le32_to_cpu(a->length);
+		if (len < offsetofend(struct attr_record, instance) ||
+		    len > end - (u8 *)a)
+			break;
+	}
+	m->next_attr_instance = cpu_to_le16(instance + 1);
+	return cpu_to_le16(instance);
+}
+
 /**
  * ntfs_attr_init_search_ctx - initialize an attribute search context
  * @ctx:        attribute search context to initialize
@@ -2628,7 +2659,7 @@ int ntfs_resident_attr_record_add(struct ntfs_inode *ni, __le32 type,
 				sizeof(a->data.resident.reserved))) : cpu_to_le16(0);
 
 	a->flags = flags;
-	a->instance = m->next_attr_instance;
+	a->instance = ntfs_attr_new_instance(m, a);
 	a->data.resident.value_length = cpu_to_le32(size);
 	a->data.resident.value_offset = cpu_to_le16(length - ((size + 7) & ~7));
 	if (val)
@@ -2642,8 +2673,6 @@ int ntfs_resident_attr_record_add(struct ntfs_inode *ni, __le32 type,
 	if (name_len)
 		memcpy((u8 *)a + le16_to_cpu(a->name_offset),
 				name, sizeof(__le16) * name_len);
-	m->next_attr_instance =
-		cpu_to_le16((le16_to_cpu(m->next_attr_instance) + 1) & 0xffff);
 	if (ni->nr_extents == -1)
 		base_ni = ni->ext.base_ntfs_ino;
 	else
@@ -2757,7 +2786,7 @@ static int ntfs_non_resident_attr_record_add(struct ntfs_inode *ni, __le32 type,
 					      data.non_resident.compressed_size) +
 			csize_len);
 	a->flags = flags;
-	a->instance = m->next_attr_instance;
+	a->instance = ntfs_attr_new_instance(m, a);
 	a->data.non_resident.lowest_vcn = cpu_to_le64(lowest_vcn);
 	a->data.non_resident.mapping_pairs_offset = cpu_to_le16(length - dataruns_size);
 	/*
@@ -2779,8 +2808,6 @@ static int ntfs_non_resident_attr_record_add(struct ntfs_inode *ni, __le32 type,
 	if (name_len)
 		memcpy((u8 *)a + le16_to_cpu(a->name_offset),
 				name, sizeof(__le16) * name_len);
-	m->next_attr_instance =
-		cpu_to_le16((le16_to_cpu(m->next_attr_instance) + 1) & 0xffff);
 	if (ni->nr_extents == -1)
 		base_ni = ni->ext.base_ntfs_ino;
 	else
@@ -3641,9 +3668,7 @@ int ntfs_attr_record_move_to(struct ntfs_attr_search_ctx *ctx, struct ntfs_inode
 		goto put_err_out;
 	}
 	memcpy(nctx->attr, a, le32_to_cpu(a->length));
-	nctx->attr->instance = nctx->mrec->next_attr_instance;
-	nctx->mrec->next_attr_instance =
-		cpu_to_le16((le16_to_cpu(nctx->mrec->next_attr_instance) + 1) & 0xffff);
+	nctx->attr->instance = ntfs_attr_new_instance(nctx->mrec, nctx->attr);
 	err = ntfs_attr_record_resize(ctx->mrec, a, 0);
 	if (err) {
 		err = -EFSCORRUPTED;
-- 
2.56.1

