Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797836705;
	b=g7yKZucJsruWWaP+mBrdv8II2wPMUW7eoZQLaz4sbESgW/C4GH+sRtLKTJJE51azZlv4
	 QRpiQp5zo5D2NQeQ1g0qCQRTR9DN3mT3iG/nXvuFo6/1dYTqS8qQH5H8Hp0OEkEb+9odp
	 ijCxJemqf+3MeSenEQDMwQZysOgiK7fiDbRksjCUxv/FVA2Xfb7E8R0uLhlYuVQADYU/d
	 CEDfyA7PTeJFh913B1jjI2q2SV1yBAzhQsdWi6YsbNKQUt8jjE6ThjGcOPT2ShJbpwQ67
	 1rvHQIFdvyTfOxm4gcuDHgcGUNv3ZO2rokBbc7fEYdozcbxWx5iU6pAQrBvUB/12lEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797836705;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XiJZYPAqM6j9cIHJoLQ8kzXpet08CurcBRses3P9K0g=;
	b=a8RbhA3UGYN8EVAnbH/qpMg+o3ucx/HP0l5yJpi2pLx41xQ/drUhcxO2UN5bfstQsyBl
	 WFbLNFtnj/h2vnoX/tCE7sXYM19X1PjjsOSmrUXmIW/K6LxnwL3SuP0waZLcnwDbLiXvl
	 9l8/0WczWYQ9RJf3a9nVt9uyap4BcNVQJWK/jzfifj10b85YSFGWsVE/RRFA+s+mi93py
	 ZvkEEgYBL+ilKdJ3K/cWmNyaNG1gs/R/Q2k0xKJgzpZVhFyMHfwYsQgbai5+63WY78hJu
	 u74d1F3e2w1Xb3yTJBhj4oa76+CUIXFDQfwB9Fb0cpsVfOZig5DA0I4GcQc4L6dWvew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h49Wb40P;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F23E606A338
	for <ntfs@lists.linux.dev>; Mon, 21 Dec 2026 07:05:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h49Wb40P
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797836705;
	b=qrn1DIIJ4IKtUmP7jYRHhQKyTAPn2gbi3N4jvkG8fC7B97ZxC4LIBOjCgNDW8cx0OyLb
	 xETA8EiiYALE9IiDBpZnp+wXZN1YsPsPQCLYybTg4tSghV8i43Fps5LYUxSvJTJ/ZG9kR
	 +zh35h720MtakgQlfuOdqQ6n/fadO/c2y+BGtX9XwtoVyowq2MpBTX4oq6UnZ2sP37z41
	 Xs+8tNt3exqBIGxp4iq3ZwPxWsLUG2giUyqliTxHpc86gnsmDz79N5k6jguUd4qnbNdGF
	 gQN1NXpUo/ibn3bFJ+rvB58OKiwWswTQ6gp2LZW7qQM9gUS+T/gV3/WdoctPK61ClTg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797836705;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XiJZYPAqM6j9cIHJoLQ8kzXpet08CurcBRses3P9K0g=;
	b=ID73yZfFWoMdLxoTTUBBLpsFYRnp07WGlXQZVU4tkRdjpRwBDlrWm1LSbRxBWKOig/Ix
	 F/coniU+74b/gtPMmkSRa2TXqx7nb75vYFdFitGg4k72u/rlu6TPqAhlcp8kOQe9h5NcR
	 pcdf4Yn4nvJitafjV4pxD7JyUfR6fIe6SK05cmXGmCO++kqwWbEFcaQucKyNOm1IfTgN7
	 JcQu+H7M+fnjZB3efyE0S2ULjFWhh75VdQqFW3Gy8vH39TIxVwEArwfBZtRJwdt44NKE0
	 bcfjylRcef0omqXxWoeZhk2N3S0J7r5P8sXyH+vcONakOfQtPWOQt9grifFXsG4MPNw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A8E0B1F000DC;
	Mon, 21 Dec 2026 07:05:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797836705;
	bh=XiJZYPAqM6j9cIHJoLQ8kzXpet08CurcBRses3P9K0g=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=h49Wb40PzopYJwUD4PrIONUNdkD+K8KBhyDCuzFaNp7S9UvAu27GBzjQu12TdoZDG
	 H2EhweSkGUxEOhd0xKVYLOzFTgu33gUIGp51IRZrK93G9RXTy70y1ZaQOFQJyu6Sn0
	 9kruiqgBWX6O77BoLwnxmqS2srMCoN0NQJ3K5V1prYTg48siPKcrs1zJv1HKTkXTjV
	 tNlFBodpiAlyLnSTVPMQgbhjZcmP1axduwKVprougly0VGR0sZrU/gofYnxbszwcqF
	 YRZ33jVnVPjTeCA1f3/Binf7HyEKHXTnfLQHgtsbiB1lDZ6LMPAyo4MOcroK3mNftB
	 CAjnQGRBWU3qQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3A63C55FC9;
	Mon, 21 Dec 2026 07:05:04 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Mon, 21 Dec 2026 08:05:05 +0100
Subject: [PATCH v3 4/5] ntfs: do not end readdir early when the next entry
 was deleted
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261221-ntfs-metadata-folio-nofs-v3-4-4ba8d08cc8ed@proton.me>
References: <20261221-ntfs-metadata-folio-nofs-v3-0-4ba8d08cc8ed@proton.me>
In-Reply-To: <20261221-ntfs-metadata-folio-nofs-v3-0-4ba8d08cc8ed@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1770;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=D+dbh7jWpkbVraqD0560mmMeyr/1yqC5ND0YV7ceXGE=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyN8/NCy+fpbl2eb3V5qQNDePTTCw7zI3WPFPrujol/c
 vmvdhRDRykLgxgXg6yYIkvH/xshPiHfPi2L0+qDmcPKBDKEgYtTACZSNY+R4fLsGMNKo4fTndfp
 sVtl/0/e5jCVjckz5XHbnyD/yV/3NTEyrC9Ntk+xjlII9smbkqh8e5mnru8sB9mvXEr1MbXXsk9
 wAAA=
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

When the user buffer is full, ntfs_readdir() saves the key of the next
entry, and the next call looks it up in the index. If another process
has deleted that name in between, the lookup returns -ENOENT and
ntfs_readdir() treats it as the end of the directory, so all the names
after it are missing. In a test that reads a directory of 3002 names
with a 1000-byte buffer, and deletes the next name after the first read,
getdents64() returned 17 names and then the end of the directory.

On -ENOENT, ntfs_index_lookup() leaves the context at the entry that
follows the missing key, or at the end of an index block, from where
ntfs_index_next() walks up. Continue from there.

Fixes: 0a8ac0c1fa0b ("ntfs: update directory operations")
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/dir.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/fs/ntfs/dir.c b/fs/ntfs/dir.c
index 50e0c670039..76a3d40bb8f 100644
--- a/fs/ntfs/dir.c
+++ b/fs/ntfs/dir.c
@@ -833,8 +833,21 @@ static int ntfs_readdir(struct file *file, struct dir_context *actor)
 		err = ntfs_index_lookup(private->key,
 					le16_to_cpu(private->key_length),
 					ictx);
-		if (!err) {
+		if (!err || err == -ENOENT) {
 			next = ictx->entry;
+			/*
+			 * If the entry was deleted after the previous call,
+			 * this is the one that followed it, or the end of
+			 * an index block.
+			 */
+			if (next->flags & INDEX_ENTRY_END) {
+				next = ntfs_index_next(next, ictx);
+				if (IS_ERR_OR_NULL(next)) {
+					err = next ? PTR_ERR(next) : -ENOENT;
+					goto out;
+				}
+			}
+			err = 0;
 			/*
 			 * Update ie_pos with private->curr_pos
 			 * to make next d_off of dirent correct.

-- 
2.56.1


