Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797734847;
	b=D12T0jETvRie+tR/bzbSUO3/phzmZsb8KuA9N15uz+Iu9Gktp91UMp6hMySKZCV4ijes
	 4eUQGXsZmRDvgOVTYhUpgTJWTwnu0c9qPUKRnqzhT61Z1qNNAhLmAe06LhsXUPM4yQTV1
	 xm8spc7zTcikNYNlPBB04ZRY2HFR+N14TLOku86xYaL7KfI/xA1xcWeg/q7lairbw2Vyl
	 b06WPrgdn8/S1k/Ey4FZ+bptXG3ulAuC+xDOkIx5zv3mOJRIi4DJuCoalHOnHRW7/LVWI
	 qoW9mfw3aSR3hM3Fs+tLeepZwf8/5ntzDsCyw+1HM+Ga4P8YES/zNdP2ssZclHeJIfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797734847;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XZ4N3EFbAL236s1EIyR3xTYD3v5SD8fqRs7/KFgZMwQ=;
	b=OOPFsD76BQqGMU5W9mUOcmqem44MrbjWV2RovmGY58Ep/KnBErGvtoqvcuPe9+cnXvf8
	 2F6ACNwQHWueRikfqYBgkjYpIEn9qOETEWaPyZIvBXDAKf1kmBnxViMj99wqZbOiwoxCI
	 z9vGGSEaMRQz5kXU0qH7NdFj19o3LwjR+CEjedmTe3TrzdpfvQJwwfO+3dI9hCwPl37MI
	 HDsdVDrmKfO8pjx9gJ0qlctaYWwqUSf3davumOLKPPTJlTh4elEW9sbpT1/aZG3wFyAip
	 zWrH1MnF+vvETAlHGCAA3Noi0LvU5qFss0OrF0vGrAjiqwoeHV+rhkESEd6XrPlGyUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uiyvpJL9;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15EEF606A31A
	for <ntfs@lists.linux.dev>; Sun, 20 Dec 2026 02:47:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15EEF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uiyvpJL9
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso5267227c88.0
        for <ntfs@lists.linux.dev>; Sat, 19 Dec 2026 18:47:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797734846; x=1798339646; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XZ4N3EFbAL236s1EIyR3xTYD3v5SD8fqRs7/KFgZMwQ=;
        b=uiyvpJL9iwCa0uGDnfHPfgIK5NUnJ5kd0FJou9osrwkk8X6STxP3FWnfZJxUOFkWGZ
         8H68aDWHKaCi2Lz8VkX0er4wo829Qce4MDfg9SwJesbtdx0TWW+gpyB1Ul87vKjMNUxH
         hGYwDfdTIcnc5rfg6Gyd4eG3+/xA1I9dSJNrwTc6YD0b2qVGAqb+5tofbL3QPGjv56lq
         RZrdUwRh7iGsmum5NwRjBnz2Dx7kYllMPyw/NEjlLBlwZ0Q85+Lt8TIgkyAKgjlWOCj/
         E1htuvYCE+YZ1TgzhhnYj/jZUm3DxPcFwN130xdGwtiOmOqLgpzt6jv12lGv/K4u7siw
         exIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797734846; x=1798339646;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XZ4N3EFbAL236s1EIyR3xTYD3v5SD8fqRs7/KFgZMwQ=;
        b=dILGg947W5mH6V9P8sQ+lKgjrIUhf2Z0kGGrPA7bjRkeEGQJxm2TFn5oMxyiCIW82E
         MaaO93raZwveC4/0NOBPzSzxuuUNSe3kivRtwOMDZ619TazhB6K0JEdKvIj7kd1nb/u4
         MmIfa94fWY2YeZmgn4qfn0DSkr/t5M1LcHjIci8RnmKbbUTxeAoONCVBcZNfYauKTomb
         Bk3Mt0YgLY+xgoKkHueJ9P5i/JtUkKNdybjme9QfmFF/hxrLCOLBACeVm94zdDLec9QS
         OSa/4BLgafRuOCRdww0MkEdgxL3NgGIb02UkeXwhOIn6wKY5jqbQjAzIt7ZOh6FhKxOs
         IWYg==
X-Forwarded-Encrypted: i=1; AL+hErGGGOla68ABqzuAlrPkZdx6r462mpFXEvQ2dGalXnU7txL+T1Ry5Xon3lBXuTxmz7LWyvMB@lists.linux.dev
X-Gm-Message-State: AB4q+uF3sx8LKsiFKzz+tlD+wQLUcbHitTEYK0topJq627ALEh52sPxR
	wZlMc+pAhICvq4smpVusChtkWUfK1v8Tofzo4FsRqr9EwWx/cS3zQAfg
X-Gm-Gg: AZFdTZeKUSFvtt2YyeUkuJtjW8ZcX9YxMwXV74cvYR4jWBRkiZW6aw04Q2eoP9ISQsf
	b+T2BL0WfYKirwvVRNPeB5ZWH52pP2UXVapZWOG4vUEWG9CFx3tfRgcEAk7Y+vVOAKIImBLIC2I
	82Y0NAVKOhKgCABvVUhXi9u7hhZH2cYgu/XH6+8rK+8CYH0BNi5mFGlYBONLt+KawA8Vp0YM/z3
	5MznOWdZ1HLwsLN3MixdfbXAAyrIUFKpPK02mQOG+xz6CJxSzJ7bWmJH/k3sROuTnuQ+DiLpIve
	wrFDzI0TXxXuu7id/nvXATYzl71K4uMePjTlCIO5BEw0Buptgslq3/HGvXQO/NLKTgUN3aXC4wG
	KwiX9rj0Eos/27vlODfoUpKl6Iat5rQUdIjokL59s+zCb1EzEJXW2kzFWgbru+H2kX5vrkOd3ZH
	imv5RAvr5uIZ0Q2haIU+rbWnFpa6w503Qfk1UmW+ehVBTzxaUFLPHyIPYli1mWzrGdDddRV/M+7
	mdNUMxZdNxbtgNNnmlWdWTXcdKadn6z1egyTKkJdOeIWYL+l9MMyp7ny3tHDxwlMfAxLS7aVgTi
	Bo1/SBiGveIBxNPNZ9IUSeDpkc+mV+ffOzqoEPmDvMOQj8lHc1CLTyaT4VUAHf5EH1SgQ+dmwMd
	bwJuGRT5gbEGPPtabjYA8EFN3C4hzQ1F8elQPxpg6
X-Received: by 2002:a05:7022:ea81:20b0:1b6:2693:9d52 with SMTP id a92af1059eb24-1c14e8d8043mr3368824c88.15.1797734845882;
        Sat, 19 Dec 2026 18:47:25 -0800 (PST)
Received: from Soun.skbroadband ([211.176.214.155])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm10757492c88.9.2026.12.19.18.47.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 18:47:25 -0800 (PST)
From: Kyungjae Lee <holyting07@gmail.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: liubaolin12138@163.com,
	liubaolin@kylinos.cn,
	ntfs@lists.linux.dev
Subject: [PATCH] ntfs: do not write a compression block past its allocated clusters
Date: Sun, 20 Dec 2026 11:47:16 +0900
Message-ID: <20261220024716.399508-1-holyting07@gmail.com>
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

ntfs_write_cb() allocates the clusters for a compression block with
ntfs_cluster_alloc(..., is_contig = true, ...) and then writes the whole
block in one bio starting at the first cluster it got, without looking
at the length of that run.  A contiguous request can come back shorter
than asked: within a bitmap page the allocator ends the run at the first
cluster in use, and ntfs_attr_map_cluster() and ntfs_attrlist_repack()
handle that.  ntfs_write_cb() does not, so the rest of the block is
written over the clusters that follow the run, which are in use by
other files or by metadata.  The run is normally short because the next
cluster is allocated, so this happens when free space is fragmented.

The overwritten clusters can hold other users' file data, directory
index blocks or $MFT records.

When the run is short, ask again for the rest, and write each run with
its own bio, so the block lands only on the clusters allocated for it.
Asking for a non-contiguous allocation instead is not enough: on a
volume whose free space is in one-cluster pieces it fails with -ENOSPC
although enough clusters are free.

The problem was found by code review with an AI assistant and confirmed
under QEMU on x86_64 on v7.4-rc7 and on ntfs-next.

Fixes: 495e90fa3348 ("ntfs: update attrib operations")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-4-8
Signed-off-by: Kyungjae Lee <holyting07@gmail.com>
---
 fs/ntfs/compress.c | 80 +++++++++++++++++++++++++++++++---------------
 1 file changed, 55 insertions(+), 25 deletions(-)

diff --git a/fs/ntfs/compress.c b/fs/ntfs/compress.c
index 688d132..5b06e19 100644
--- a/fs/ntfs/compress.c
+++ b/fs/ntfs/compress.c
@@ -1356,9 +1356,10 @@ static int ntfs_write_cb(struct ntfs_inode *ni, loff_t pos, struct page **pages,
 	static char twozeroes[] = {0x02, 0xb0, 0x00, 0x00, 0x00};
 	/* more compressed zeroes, to be followed by some count */
 	static char morezeroes[] = {0x03, 0xb0, 0x02, 0x00};
-	s64 bio_lcn, bio_pos;
-	struct runlist_element *rlc, *rl;
-	int i, err;
+	struct runlist_element *rlc, *rl, *run, *piece;
+	int i, err, nr_runs;
+	s64 got;
+	u32 done;
 	u32 cb_clusters = ni->itype.compressed.block_clusters;
 	size_t new_rl_count;
 	struct bio *bio = NULL;
@@ -1431,34 +1432,63 @@ static int ntfs_write_cb(struct ntfs_inode *ni, loff_t pos, struct page **pages,
 
 	new_length = ntfs_bytes_to_cluster(vol, round_up(bio_size, vol->cluster_size));
 
-	rlc = ntfs_cluster_alloc(vol, new_vcn, new_length, -1, DATA_ZONE,
-			false, true, true);
-	if (IS_ERR(rlc)) {
-		err = PTR_ERR(rlc);
+	/*
+	 * A contiguous request comes back shorter when the next cluster is in
+	 * use.  Ask again for the rest, and write each run on its own, never
+	 * past the clusters allocated here.
+	 */
+	rlc = kvcalloc(new_length + 1, sizeof(*rlc), GFP_NOFS);
+	if (!rlc) {
+		err = -ENOMEM;
 		goto out;
 	}
-
-	bio_lcn = rlc->lcn;
-	bio_pos = ntfs_cluster_to_bytes(vol, bio_lcn);
-	bio = bio_alloc(vol->sb->s_bdev, DIV_ROUND_UP(bio_size, PAGE_SIZE),
-			REQ_OP_WRITE, GFP_NOIO);
-	bio->bi_iter.bi_sector = ntfs_bytes_to_bio_sector(bio_pos);
-
-	for (i = 0; bio_size; i++) {
-		unsigned int len = min_t(unsigned int, bio_size, PAGE_SIZE);
-
-		if (bio_add_page(bio, ws->pages[i], len, 0) != len) {
-			err = -EIO;
-			bio_put(bio);
+	rlc[0].vcn = new_vcn;
+	rlc[0].lcn = LCN_RL_NOT_MAPPED;
+	for (got = 0, nr_runs = 0; got < new_length; ) {
+		piece = ntfs_cluster_alloc(vol, new_vcn + got, new_length - got,
+					   -1, DATA_ZONE, false, true, true);
+		if (IS_ERR(piece)) {
+			err = PTR_ERR(piece);
 			goto free_rlc;
 		}
-		bio_size -= len;
+		for (run = piece; run->length && got < new_length; run++) {
+			rlc[nr_runs++] = *run;
+			got += run->length;
+		}
+		kvfree(piece);
+		rlc[nr_runs].vcn = new_vcn + got;
+		rlc[nr_runs].lcn = LCN_RL_NOT_MAPPED;
+		rlc[nr_runs].length = 0;
 	}
 
-	err = submit_bio_wait(bio);
-	bio_put(bio);
-	if (err)
-		goto free_rlc;
+	for (run = rlc, done = 0; done < (u32)bio_size; run++) {
+		u32 run_end = min_t(u32, bio_size,
+				    done + ntfs_cluster_to_bytes(vol, run->length));
+
+		bio = bio_alloc(vol->sb->s_bdev,
+				DIV_ROUND_UP(run_end - done, PAGE_SIZE) + 1,
+				REQ_OP_WRITE, GFP_NOIO);
+		bio->bi_iter.bi_sector =
+			ntfs_bytes_to_bio_sector(ntfs_cluster_to_bytes(vol, run->lcn));
+		for (i = done; i < run_end; ) {
+			unsigned int pofs = offset_in_page(i);
+			unsigned int len = min_t(unsigned int, PAGE_SIZE - pofs,
+						 run_end - i);
+
+			if (bio_add_page(bio, ws->pages[i >> PAGE_SHIFT], len,
+					 pofs) != len) {
+				err = -EIO;
+				bio_put(bio);
+				goto free_rlc;
+			}
+			i += len;
+		}
+		err = submit_bio_wait(bio);
+		bio_put(bio);
+		if (err)
+			goto free_rlc;
+		done = run_end;
+	}
 
 	/* Do not discard the old compression block until the new one is safe. */
 	err = ntfs_non_resident_attr_punch_hole(ni, new_vcn, cb_clusters);

base-commit: 2b1076d090983d56320f6054f2b6c2141997429a
-- 
2.52.0.windows.1

