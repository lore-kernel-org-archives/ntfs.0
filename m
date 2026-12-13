Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797193187;
	b=KkP/D1OXXsK5dvThYGBdAIzFhBmuGH3C4dI3cB7KwBaFfPkt4F8UexRe5V8pTq3afif4
	 0Co5phhhORjsSzTptJLyLUoNSXYJ3AyuR2Bq63biavSlzT8fovpNlErA4bV6hOsJ1qDjj
	 9A29sQ/YQcl4sQ4YcmPhZ8MYcsCITwLv20VmR6nBvG2te1asZzn6aYWMiZdHTUx2O1Bpi
	 ksmSyLbZQbpswPUHoOJzLkU5rgj5bojFK6sStCXnyFX03IoqQyt05aZQfIoXdNmhKUwpE
	 TYCJW7aS1egAI4hF0WvsXmYnn+B4s5zXO75z5g6+xE4D6MvRjPkR4XLvwzXsS33nkMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797193187;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8YZxWm/G9xd7KIUg/zxwCGYlY0XEm5MRo8Zpm8ynoE8=;
	b=TjPpIZSaQXqVLBxeDCHGTyEAseecLvjsrkO1E05H105/NhYSjG82sXb1QJZ8ItC+qLe6
	 yTuRhGZVbIjK1VY4QUNc7cUGiGN0BRqMm7u8S3JPbZgkva2vp4God9DTDxHLH4We0v64D
	 OQhTTBF8ZSHa8AI6fnHm5iC3b0zVkwI1soSAr8Sz7YrjmwHadqjgOa5/djRmiIN8lc6+A
	 FOF7TYUvzzu1Ly4IlLrMPLUzPOicp2d1zXiJ4vOK/49MQOuEIzt/zrF3jfBMH73mBtpxe
	 X1v4P6HhhWMbA0eNjfnbAUBtMQb233nAxEncZq+6r3nrT4EeB8jqIDPUifQ5e0scOVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=acmfj0L9;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65404606A32C
	for <ntfs@lists.linux.dev>; Sun, 13 Dec 2026 20:19:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65404606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=acmfj0L9
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-930c0f9c1b1so253912485a.1
        for <ntfs@lists.linux.dev>; Sun, 13 Dec 2026 12:19:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797193186; x=1797797986; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8YZxWm/G9xd7KIUg/zxwCGYlY0XEm5MRo8Zpm8ynoE8=;
        b=acmfj0L9EwDyjZiZt+gtX3kOb9qkJ9aZYEsYptgHayy8Iu3FvAUz3fy5XMxzJsN5M2
         3JVIw17QCtiq92vrAoc5ITyFPDzf7+OafkUfnxOTIgCFbh2ePDPOSSS/klgWvefwp5Ed
         oosUdn8i4NVVRW6CeZt6/4GPn+Nc/kJxxzLgDRtVrtBkG3Si3V2NXrJFS/D9OBELS24R
         +qp0fUo9ynLxNom9rJ/5g8P2JDDVHx55r9CSbsY+3RmY9S1odypxvZyOH6pvGQNx1eIz
         ppQIWJ1Z1ZHH8XMArMIpd5AMkeQvZClOHUC5+bgAKS9ekEKL9dWm6NdNXM1yVAL++Hml
         jALw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797193186; x=1797797986;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8YZxWm/G9xd7KIUg/zxwCGYlY0XEm5MRo8Zpm8ynoE8=;
        b=BV6rfUf/jAgtiZ08Dk97DGu8EcNo35Z4nm/KBHRSzIYWf+aNQINIzzB+8n/W3j3iCq
         Jiar64khSIw602noyvCzPHUpBT+cz3yopelw4dTVrOx1IE1PVrxKxcG6xfA/lQtjOTEY
         aCbbKd6/EvLJRGEDiNcBPgGTXc3eLiFYrsnJ+mMXtJgOAHYuTCWEvno//de6sU1im82S
         2NGIbqmSV/xLZR3lDYFbR3kE9MvJ9yMGlymq9OMGIH3jhtbyCIDwV7fBCndHUShRPRlQ
         y3r+lXuNp65ESNmJ91eTn65315A8pmPVVn3+NFWH4r+GS47a4nSoL+/E1kdnIm7PgwpC
         A+/w==
X-Forwarded-Encrypted: i=1; AL+hErEnE7O35cV/kn5gdvqfq1b7eVYgYOeJEiPwTtnrdtY762R0Ra7NNU4d/UOIeckxykge8zVR@lists.linux.dev
X-Gm-Message-State: APuU4Z9Y5/0g35Ik5fxQEmOyayDGYYyH5SDaibKOYDVxGzHK9LmjWz4p
	SF8fosaw4reFrD43aMbmp6wqIG6u5WMUfKSCi4asW3pMQ/o+Dpt8J0p7
X-Gm-Gg: AZFdTZdIl1YBPBrMf/8EWjrwviNfCsKu4V+lHcgpZBY7D1FSNPzecJMjOfKFxbti5zf
	IWl56gjDaqsrcw6CEYh3evOt9n0FtbD1BW25XWOeAGKQyhAhS7OJEKxQbD4F5sxo5PMK5kVc4GW
	/MLzyW5am65xlTsnYD0UegBR3ZZucE7PtQwO8PNyqmyfK0hwgzWb0s8MpZDBWKf+ZZj8k15DVFY
	8pK9NFYnBAj4d1DPt4m9Gq5AxpMd9kOMfxXAMahAgmwDrV6IWhCgqkNeaTWHj8M5ESPYYbLSzGm
	kUPNe6liWk3XHI618vBtrOhq4zVJrL8aF1iYVnUI1bBmc4Mn2tgaswHu6YWlq0riAXgO8cRfgyh
	i/OMqXN3J1bHYIB93S257Iet8H0IJgUhsEKStaFS84Ja/bTh1PdD/qgkZFGg2N92DOrEwsPYXqa
	PKhBLkYxT7UNSL9/T4vIpXIriqODnVQ+E6sv03PCKCS+ScdnltV3O0/HjrCLvI9Wb6pcJ9CfodX
	z23uPzm8HexQImCQ6LaLMDNRSkFZZRQFUm1azX0rAWFeTPkjbiOscnTj/4+rCtouGHZix+CbNxJ
	7aZQMqLWpnMeXXF94d3X8vs/OsIDpwdqMzc66Wl/DoNBHDIkq0+yWKWopKX5FjH2kCtqlrT6PBc
	P/0gAorvFQL/s8nRUa+ln5M02DKHzl6GqdSOseQxGUujnlLtNVhOOE5eLlmzfPwFvugB569Lp
X-Received: by 2002:a05:620a:701b:b0:94a:8f4c:7d97 with SMTP id af79cd13be357-94afdefb038mr857463585a.51.1797193186295;
        Sun, 13 Dec 2026 12:19:46 -0800 (PST)
Received: from localhost.localdomain (c-107-3-155-154.hsd1.ca.comcast.net. [107.3.155.154])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94c27325ebbsm224996685a.16.2026.12.13.12.19.44
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 12:19:45 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>
Cc: Baolin Liu <liubaolin12138@163.com>,
	Ernest Borowski <ernest.borowski.git@proton.me>,
	ntfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yifan Feng <evanfengff@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] ntfs: discard freed clusters before releasing lcnbmp_lock
Date: Sun, 13 Dec 2026 12:19:40 -0800
Message-Id: <20261213201940.32534-1-evanfengff@gmail.com>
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

On a volume mounted with the discard option, __ntfs_cluster_free()
clears the bits of the freed clusters in the cluster bitmap, releases
lcnbmp_lock and only then discards the clusters.  In between,
ntfs_cluster_alloc() can give the same clusters to another file.  When
the data of that file reaches the disk before the discard does, the
discard destroys it.

Discard the clusters before releasing lcnbmp_lock, so that they cannot
be allocated again until the discard is done.

Fixes: 11ccc9107dc4 ("ntfs: update runlist handling and cluster allocator")
Cc: stable@vger.kernel.org
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
---
On ntfs-next (b327e561ac1e). Tested in QEMU (arm64, virtio-blk with
discard). One process truncates a file of 1500 one-cluster runs on a
full volume while another one writes and fsyncs 1200 one-cluster files.
Without the patch 64 to 70 of them read back as zeros after an unmount
and a mount (three rounds); with it, none. The same 1500 discard
requests are sent. Four writers and fstrim for 40 seconds, and both
tests on a kernel with KASAN and lockdep: no report, no hang.
The first hunk is next to a line that "[PATCH v9 18/18] ntfs: check and
reserve free clusters in one step" changes; the two patches do not
depend on each other.
Found and written with the help of an AI coding assistant.

 fs/ntfs/lcnalloc.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/fs/ntfs/lcnalloc.c b/fs/ntfs/lcnalloc.c
index 7e00016f42ad..149faf08ab0e 100644
--- a/fs/ntfs/lcnalloc.c
+++ b/fs/ntfs/lcnalloc.c
@@ -1007,10 +1007,6 @@ s64 __ntfs_cluster_free(struct ntfs_inode *ni, const s64 start_vcn, s64 count,
 		total_freed += to_free;
 	}
 	ntfs_inc_free_clusters(vol, real_freed);
-	if (likely(!is_rollback)) {
-		up_write(&vol->lcnbmp_lock);
-		memalloc_nofs_restore(memalloc_flags);
-	}
 
 	WARN_ON(count > 0);
 
@@ -1019,8 +1015,11 @@ s64 __ntfs_cluster_free(struct ntfs_inode *ni, const s64 start_vcn, s64 count,
 		u32 gran = bdev_discard_granularity(vol->sb->s_bdev);
 
 		rl = ntfs_attr_find_vcn_nolock(ni, start_vcn, ctx);
-		if (IS_ERR(rl))
+		if (IS_ERR(rl)) {
+			up_write(&vol->lcnbmp_lock);
+			memalloc_nofs_restore(memalloc_flags);
 			return real_freed;
+		}
 		rl_off = start_vcn - rl->vcn;
 		while (rl->length && total_discarded < total_freed) {
 			s64 to_discard = rl->length - rl_off;
@@ -1050,6 +1049,10 @@ s64 __ntfs_cluster_free(struct ntfs_inode *ni, const s64 start_vcn, s64 count,
 			rl_off = 0;
 		}
 	}
+	if (likely(!is_rollback)) {
+		up_write(&vol->lcnbmp_lock);
+		memalloc_nofs_restore(memalloc_flags);
+	}
 
 	/* We are done.  Return the number of actually freed clusters. */
 	ntfs_debug("Done.");

base-commit: b327e561ac1e6a63d6a718ea05534089d68a1534
-- 
2.39.3 (Apple Git-146)

