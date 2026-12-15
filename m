Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797294773;
	b=PBJdJ7uM58x7yW4GWymE01iKg1A0OfTY/hslBP8G5kZB0A4D0W+6+T8HttoqjnfY3QOk
	 0+0cZX6hBkxJ/Gf30rgsn3Va6ZIwkF/D4Z0qKlBfWf8zt4M67gEdKCNMFWT8AL+JcbYeF
	 JpHWRi89CjG/TYPQC7i20cTGI9XLTkZFvRBPg7t9YAD9k1iXAZTC37FVkUhfgQin01lu6
	 R3Q15iAEF8PLwWtQojGkdcRipQMgA+mI2LCW99E8yMbNbz9/eFfH6rtXYlqn+Q++Rfofi
	 ib7ZCvWiGWPZyf7otWECN+qOR+LM58pIy8lw3TPU3zcgt6eKeuDQfqNRcg/Blah1T0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797294773;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BFAY487cdotb+pVadB0z2s3qkIXX3rXYfnAzppjPn6k=;
	b=g/MDlD+oSZFrCRUytycfJ/Oc863VcAAbES7ioVSMRVulNUIShD6tD7UyClh825HrHBm3
	 I5cecgFsT1M+4cf1+fbhAxWM4tFHvYCTfvqdcZitfB73L0ZYmySvQJ1UT4Lihtm2TsgSS
	 0fHDhBZvyJSjlDja7TYsmNzwZfGGxxtwhbsosJnkwxj8+oPPNd267c+b8oETdovthWa9p
	 Y63LKQcxD9Xy4iPqC28rFC1Hv1v67nxdhgGjqGGv33evkBCFMh63qCNab54+w2o86jrDg
	 zDoq0Dss6Dfv5DB80yuvKrI7sPn0MpuLE4QkovZuPdfLDUr9ivv0+P0eoDEwuAhMzig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GbnEKAKd;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 104F4606A31F
	for <ntfs@lists.linux.dev>; Tue, 15 Dec 2026 00:32:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 104F4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GbnEKAKd
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-389abda70cbso233085eec.0
        for <ntfs@lists.linux.dev>; Mon, 14 Dec 2026 16:32:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797294772; x=1797899572; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BFAY487cdotb+pVadB0z2s3qkIXX3rXYfnAzppjPn6k=;
        b=GbnEKAKdtSdZoH4vXWbJAOyHFd8bCFyOrSuut9kCQ3R7vB/3Q5hp3yu3jAqnVF5OdR
         U5Cg7d8kNuLspV4dPxukWBKK068e/ODjW8wi3aBNVYv220FhW0cZhWWA7YxwbsxDRdEW
         gN8Dfw5MTP+Qc0G7CgYXYYmnb+0/2pWNGY+pi9iwsqRJEXOnAPTv7ilCc45wJCY+BQRL
         9VrggYa3i/NyNY0FqPlkqbeH8U5YASnojGsTS2wVlj1OX3U/RAdDmoLkKF/P5Y2NzcGx
         naWVw1Q1oLlYM639yoJXgQOoBsLcVsgYJn8Kjmry+2u5Wd5O2lsqZpCfWoB2wM2DXRF9
         jzyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797294772; x=1797899572;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BFAY487cdotb+pVadB0z2s3qkIXX3rXYfnAzppjPn6k=;
        b=LKuNo3XqXZZDYi/A3hDxrzZwMncMNj8NOAMtrePr2UDARBH9ljHDUI889BgmGeSnZT
         Dkp7RhMv3REoiAJ45MmowoyHSNdVlWSHyvlktpF8Tp0NusaThOxPgughuSKU51ZEaKnf
         RlqnRjwKrI6+u0IYlv0jOftgMPLVUiWfZwf/YFMavAdEQ64AVPfK0o5H06jcF2JI+5+R
         uNE27AUKIR5nCIZGHbX1Tr9yMdzmNo8sDMc2gMgD+0NGibU8wAFUIr3vhSw3mZ9+p82N
         AkRozz2j7NGAYm8GJb9ixJ2owfEZ59FFCz+XAXY0v4a4AyMmjdR/rsOzCFBV2ASeN/m8
         1VCg==
X-Forwarded-Encrypted: i=1; AL+hErGODL1pSS1gnFM5nuiLYifszqNdmb6Er4pjiriYHKz/+buRB1GIKEhlDi3Q+IbvzxkSU92z@lists.linux.dev
X-Gm-Message-State: AB4q+uFM23r1Hk28s81Hg27+Wo/BS6ZpX6jKcGPIk+Fk/GjkjrDfyu6H
	qWHqGKrropSp7nM8AZpCXUT6Uyv1UeMRTjGGxq9LTj3O8Bfx961E5/Q5
X-Gm-Gg: AZFdTZecUDU++sSgTYvf/Io7wqobS96oNrU5bCk73JVDtN3lddXS62RhsAwXR18Kur1
	jYm/9MJJxPX9z7rxo/9zEl6MMDFSukfm7xjBcKcQJcNwmCyRaDmPWkuqMBxc7A7vzjWU5MX/z5t
	iLuKLxREU7qKX0LUEdztC6tSeVnOr6NNBK8BCbhB7Anennu59OLvXr7keSQvYBpe0TkOPJsEpC1
	foW6DvUcncY+ccCk0cPOVbHBscMFo22rNWKCRQ6/zRFuRKxIbO8Mh8xeZXJREHlXn6aL9x/ftXK
	OzeFU74LoDyGlSpxN9v6TE1CXKSOOP+FlC96LMcVznV/ilTuNiw5oNhbCgDLk0jCFUtBcSxAtFB
	aKpwm445mgHa1UwcgnkYFUU5KYwfxvRvG9qKs895NPrvf680OVV8S+nt1K68EeBYIrUtnVLIjo1
	0J9/bQoJb/8XUSjGk8A7G4J8H7PhPdfveTuR4pKCZGaTnFHdoU8jd+Bs45JDRuHfXMKIk0D+vuQ
	6cZBz3wB/TEaLOYPXFXVDnlUfuConF9/GDTsHrDQmRDK8I0lkE0qWCSa6I4CQvrO4d5vK+YHSSp
	Z1ITAT+FD9e4FaGMgK4RBp8M4TD7+aWrXgWFQZm9JfjzexTOb8lC2BeJmBZhbhIHWZ67sqVybrB
	y4a7xa2FHLd1KshczHOTKJD+XXBT8wI+pFBLtcA==
X-Received: by 2002:a05:7300:5388:b0:36f:2e77:93e2 with SMTP id 5a478bee46e88-38a40b4216emr492754eec.28.1797294771964;
        Mon, 14 Dec 2026 16:32:51 -0800 (PST)
Received: from FKXX2DL94F.bytedance.net ([72.29.204.230])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a025f0sm572379eec.15.2026.12.14.16.32.50
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 14 Dec 2026 16:32:51 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>
Cc: Baolin Liu <liubaolin12138@163.com>,
	ntfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yifan Feng <evanfengff@gmail.com>
Subject: [PATCH] ntfs: discard the clusters of deleted files and punched holes
Date: Mon, 14 Dec 2026 16:32:42 -0800
Message-Id: <20261215003242.89205-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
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

With the mount option discard, only a truncate discards the clusters it
frees, in __ntfs_cluster_free().  The clusters of a deleted file, of a
punched hole and of a collapsed range are freed through
ntfs_cluster_free_from_rl(), which never discards, although the
documentation promises a discard "for clusters freed on file
deletion/truncation":

  # mount -t ntfs -o discard /dev/vda /mnt
  # dd if=/dev/urandom of=/mnt/f bs=1M count=8 status=none
  # sync; rm /mnt/f; sync
  # awk '{ print $12, $14 }' /sys/block/vda/stat
  0 0

Discard each run in ntfs_cluster_free_from_rl_nolock() once its bits
are cleared.  Its callers hold lcnbmp_lock, so the clusters cannot be
allocated again before the discard is done.

Fixes: 11ccc9107dc4 ("ntfs: update runlist handling and cluster allocator")
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
---
On ntfs-next (b327e561ac1e). Tested in QEMU (arm64, virtio-blk with
discard) on a volume made by mkntfs, mounted with discard. Before:
rm, fallocate -p and fallocate -c send no discard. After: rm of an
8 MiB file sends 1 request for 16384 sectors, a punched 4 MiB hole
8192 sectors, a collapsed 1 MiB range 2048 sectors, rm of a file with
40 runs 40 requests; the rest of a punched or collapsed file reads
back unchanged after a remount. Without the option nothing is sent.
A file of 1500 runs deleted while another process writes and fsyncs
1200 files into the freed clusters: all 1200 read back as written.
Four writers and fstrim for 40 seconds, and all of the above on a
kernel with KASAN and lockdep: no report, no hang.
Independent of "ntfs: discard freed clusters before releasing
lcnbmp_lock" (sent 2026-12-13): the two apply in any order.
Found and written with the help of an AI coding assistant.

 fs/ntfs/lcnalloc.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/fs/ntfs/lcnalloc.c b/fs/ntfs/lcnalloc.c
index 7e00016f42ad..d1e8a3569f7a 100644
--- a/fs/ntfs/lcnalloc.c
+++ b/fs/ntfs/lcnalloc.c
@@ -19,6 +19,18 @@
 #include "bitmap.h"
 #include "ntfs.h"
 
+static void ntfs_discard_clusters(struct ntfs_volume *vol, s64 lcn, s64 count)
+{
+	u32 gran = bdev_discard_granularity(vol->sb->s_bdev);
+	sector_t start = ALIGN(NTFS_CLU_TO_B(vol, lcn), gran) >> SECTOR_SHIFT;
+	sector_t end = ALIGN_DOWN(NTFS_CLU_TO_B(vol, lcn + count), gran) >>
+		       SECTOR_SHIFT;
+
+	if (start < end)
+		blkdev_issue_discard(vol->sb->s_bdev, start, end - start,
+				     GFP_NOFS);
+}
+
 /*
  * ntfs_cluster_free_from_rl_nolock - free clusters from runlist
  * @vol:	mounted ntfs volume on which to free the clusters
@@ -57,6 +69,8 @@ int ntfs_cluster_free_from_rl_nolock(struct ntfs_volume *vol,
 			nr_freed += rl->length;
 		else if (!ret || ret == -ENOMEM)
 			ret = err;
+		if (!err && NVolDiscard(vol))
+			ntfs_discard_clusters(vol, rl->lcn, rl->length);
 	}
 	ntfs_inc_free_clusters(vol, nr_freed);
 	ntfs_debug("Done.");

base-commit: b327e561ac1e6a63d6a718ea05534089d68a1534
-- 
2.39.3 (Apple Git-146)

