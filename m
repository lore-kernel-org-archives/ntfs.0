Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797040389;
	b=AupF/dOFKzs8sgkErgXW1SMgG3uJ5uf5e2qJBuHPkwHBztvTzTPNewsV4lJB35utR5KS
	 oezfYBXiEO58GZ+1AcjMKYK3dNpTMXEZLHaMQ0kKeUGm7PFYRTUd7FwO6qrqsSSmEKOhY
	 CuJyGcfO2YCGd5rehSaVIreWGnEobJSFWz5Vj4dsXMmMI1mKvnqRi+UO3Ht91Ypv00noL
	 YyyAFLwGKRUS/1A597j1d0tyqCNMWgrTE/gv00XbgdgNYbUHx+iHVpCrNEjgZOwItoXer
	 Pf4Incu8rR8OZdACeuKXVWpocA8woPXlABNymfmbWxR+h+H3bKYdwoNofQ+45p8x14Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797040389;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Zj1YDJk/cWlDNPA6g0zXBj040FxbdGD4QakYcM0zKyM=;
	b=TLb2DBhJp5qOoHabN5EHooh+bIJ/A/In7CBegkg8D1QgWT8MX+G1bi2la+vTP1aGDiHL
	 oyZBnsXme43gV4SaoRsPvFOht3HAdcmALbl3mB1YBKDS4V6woC0ckRVG+Wh/oV61rhxin
	 xuzFCQjf1xyJzHVLqw7C7UulhSOsVIxnmYvY9VhgrzCyUezWnJf41pqnVL03ZV5MJQMod
	 URXX+RX2TpTFhZMEaFmqY5fitE+MtdeNVUAjZ97Q06pp1mGPFTWcgM/we4fgHg7PzraOe
	 mNO1XMKdZpnuqtPMbItp1YrZEu8chmSnYDTrCUDsMlySWmcykvUpTVe3wDzfAlXNOgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wl+w99Yh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B0BA606A31A
	for <ntfs@lists.linux.dev>; Sat, 12 Dec 2026 01:53:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wl+w99Yh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 772AC1F00936;
	Sat, 12 Dec 2026 01:53:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797040389;
	bh=Zj1YDJk/cWlDNPA6g0zXBj040FxbdGD4QakYcM0zKyM=;
	h=From:To:Cc:Subject:Date;
	b=Wl+w99Yh9W/RE53ORu/9vCcYp/3aBSCuKxdgc+ELlcXYmWx7qJk4al8v4PHwAJc2y
	 +SeDbddWL1q/6A9D18J5u5eVuRhQDNXTx94kG7FZC84ZwbcZBiK04PsWo3Yo/giJt9
	 B48z0E1C0mOkM9Xta+Kjh0fmU60DKKVQ80ujvTrLHWN/xfpnHJ99EB+/hcnQjHGDph
	 1Yv56gtUrQpCQd/lsyrR7rccb87pbVxXGZyvNAjabXCrZbXfi1eKilINaZfHKBcX4S
	 ngg5yr/ScwaTvSjxpJADrcLqp+fenR42XpmE000Stu7Bg3r6t3sLK0qT8zEY+IfMUP
	 V69z+frOnB7HA==
From: Namjae Jeon <linkinjeon@kernel.org>
To: hyc.lee@gmail.com
Cc: liubaolin12138@163.com,
	liubaolin@kylinos.cn,
	ntfs@lists.linux.dev,
	Namjae Jeon <linkinjeon@kernel.org>
Subject: [PATCH] ntfs: unmap the temporary MFT record before retrying extent lookup
Date: Sat, 12 Dec 2026 10:52:55 +0900
Message-Id: <20261212015255.44306-1-linkinjeon@kernel.org>
X-Mailer: git-send-email 2.25.1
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

If another task attaches the extent first, map_extent_mft_record()
discards the temporary inode without dropping its mapping reference,
triggering WARN_ON() in ntfs_destroy_extent_inode().

Unmap the record before freeing the inode and reset ni to NULL
before retrying the lookup.

Fixes: 115380f9a2f9 ("ntfs: update mft operations")
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
---
 fs/ntfs/mft.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/ntfs/mft.c b/fs/ntfs/mft.c
index 662151ef46b7..c998fc1d1e9a 100644
--- a/fs/ntfs/mft.c
+++ b/fs/ntfs/mft.c
@@ -355,7 +355,9 @@ struct mft_record *map_extent_mft_record(struct ntfs_inode *base_ni, u64 mref,
 	for (i = 0; i < base_ni->nr_extents; i++) {
 		if (mft_no == extent_nis[i]->mft_no) {
 			mutex_unlock(&base_ni->extent_lock);
+			unmap_mft_record(ni);
 			ntfs_clear_extent_inode(ni);
+			ni = NULL;
 			goto retry;
 		}
 	}
-- 
2.25.1

