Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797840841;
	b=AkMtUCaLJEtPBTV0uwor4JRveF87YN6mMP2DBk+yEwmr+mRE19u2YkKv4SdAX2C9x8bp
	 Th31/U2A09nPDQbE/xaKz0g5JBz59OjUD3D53BwP+/7JwDq3EfZOKe6jWSQ2Tc9B/6143
	 oW0MPgEH2FsVmLCUclk8xCUJ6pH222+9++WVVDmP812y04i7+yYg/02Ik6y94vwc1Mn44
	 LAgJfz/XQm0vYsJ5LvDnYBPE33QyzycEx+xt+vdQ+tGnl5Lc3E9mZQWY8z02LqUaoeKUo
	 Sg5auZcU9Rs9/5X0o8mybdIrsQDkz/uPHOndJG9ayjN/D8sDknL4GSm81y3SRTSjj4g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840841;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=IlpIHF6/8qT3aPiMpCHw0/nOI4vLUHIFewFSDABRDqI=;
	b=oGj1KcwmrOx0+T4vZtDWBNolb4GKgqxbf2p7O6UoOU0dcuVG2UfzFK0ohsYJ2j1ndVsh
	 k29h6QmKq1JEkjHsASFSzUq2KMLZkJslvVsTxO9zte/7ice4E45U+jpMfgPAHpNyvp2wg
	 DxnAj46crc1wcan/lJNSwB5dGQwWoRYCmyrwHBTCGBW9PVRuYuwzCQR+Qze5a1YCCA5FJ
	 bLb5KGsA6l8rg3eDcPDbgNvfSk+lKLNwmu8MC9UMr33ezEChN2Nu1J0IE8cB2yPZaSt8J
	 KNCbXh01J+AX6PnyLiGWDKg9rB6g7M6wPP3nf9wznN6zT8lIE2NfZXRZZ50f1EXzPqA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MkjN7Vrt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDEB2606A339
	for <ntfs@lists.linux.dev>; Mon, 21 Dec 2026 08:14:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MkjN7Vrt
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797840841;
	b=WVxljz/d3X/K3f/SZPrCxnlZWbcTEUjAJv9M6j7lFBCsh+74twM8f8Gx+FDEDNyIxsn6
	 82uFN2bHS01M1uY91k3ZQM+QIyw6LLcIwVpLJbZiTyFLc1GqmLhSesJC9u9a5S/LrhiKA
	 IfpOz6ZWW0zu2uok7l1e4NQXh5LluheJQ5xDpRrlO5jphqk2RrKfpm+oq3MDaR9gkU4C5
	 XdcaEWNhKyPeJvPkemrJnNdFFUPoDBHXC35xD4N0w8atMJvPpMkhwNaXDK7PMltkYou9N
	 473aHJCeE2OZMJtxByW5c/qTzk695nAf+UIOZIRLgNr0yFwMopxeHEAHxRxS2d2SUoA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797840841;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=IlpIHF6/8qT3aPiMpCHw0/nOI4vLUHIFewFSDABRDqI=;
	b=hc+f2RhgBUW3n+jHG5ycqea8OvHT+/lWHRZoDSGVDb4Gi+EPtUDZHOKoUzzhEoA6cffw
	 WGKmsIqwSWIjDc+OlDww0fAGDDbcvb6MzJrnG5TDkDHeTnWM+u69vI25rM+Y58tnQrxMV
	 WpjymEfc4O1jdId9NZz5Dsra7OZBtHpyLV/dCA+RRAmKb8gmafPmmnse5vaFREFZJSJ3u
	 KFarvyltc3/xuuO+EdgFiHmBVCawUHPVfDjioqWljRa1N1+0cBo5+LnTPEvZ8ay5/Krxy
	 pIwul3FxBxLL+/0rKsbmxF07YMYWdpvKykdH5bCK7nBVuBYZmEfgZ1SCfpGaNSEKycw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 470241F000E7;
	Mon, 21 Dec 2026 08:14:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797840841;
	bh=IlpIHF6/8qT3aPiMpCHw0/nOI4vLUHIFewFSDABRDqI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=MkjN7Vrt86+E5g95IP0jAEMP6x2cfAyZiIqMjr16Zxfq2xw1WJyDzFDFqLXdVXFKD
	 mWINNhsbcfzk/D7iunC0dBzuA3YNsgpU6254zySFK7MvrwIzp1QHX6PXiTDQ6AEbrx
	 FRVn5sXPnZKg6CBPbbMGEulvehUoZ5FvUpaCtJ3EdNco/r8wkF9i7Dsg4rYbKBQH+H
	 ZqG+Z3lHlvS7qQtR+sXlY5FXllt4MG23CK2s1ztELCbGuaFnY8m46vWYkAZ/XZ8+N0
	 CukbeftjloIY4tch8bR5rCykqJiH3TjPpe+fpNHbh7RIkuE1S82+0b5ueze+VabKFT
	 okqh7tAOYwM0Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CCF3F56092;
	Mon, 21 Dec 2026 08:13:59 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Mon, 21 Dec 2026 09:14:00 +0100
Subject: [PATCH v4 4/5] ntfs: do not end readdir early when the next entry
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
Message-Id: <20261221-ntfs-metadata-folio-nofs-v4-4-39397c0bd435@proton.me>
References: <20261221-ntfs-metadata-folio-nofs-v4-0-39397c0bd435@proton.me>
In-Reply-To: <20261221-ntfs-metadata-folio-nofs-v4-0-39397c0bd435@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2042;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=2ikcxmE75MVQ094aJUfRo4JnF5ZG47tTetzrlbuxrew=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyN+0e7L968YKi3Zy/XxuJX3ywfvt23U2jJ3tK4b48FO
 D30HeT8OkpZGMS4GGTFFFk6/t8I8Qn59mlZnFYfzBxWJpAhDFycAjCRj1WMDBMZZ+3YMOGHCbuV
 q1TGSjt53TnTriyx9StTDHxl2/+uiIfhr6wMs9mdc+/zFyhV/l15TSpGRXrqDQ2lJnUjFpVvB00
 qeAE=
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

When the user buffer is full, ntfs_readdir() saves the key of the next
entry for the next call. If that entry is deleted in between, the lookup
returns -ENOENT, which ntfs_readdir() takes for the end
of the directory. In a test with 3002 names, getdents64() returned only
17 of them.

On -ENOENT, ntfs_index_lookup() leaves the context at the entry after
the missing key, or at the end of an index block. Continue from there.
ntfs_index_next() needs the position of that entry in parent_pos,
so record it in ntfs_ie_lookup().

Fixes: 0a8ac0c1fa0b ("ntfs: update directory operations")
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/dir.c   | 15 ++++++++++++++-
 fs/ntfs/index.c |  1 +
 2 files changed, 15 insertions(+), 1 deletion(-)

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
diff --git a/fs/ntfs/index.c b/fs/ntfs/index.c
index f80cd42ed0d..b951d8db6d6 100644
--- a/fs/ntfs/index.c
+++ b/fs/ntfs/index.c
@@ -788,6 +788,7 @@ static int ntfs_ie_lookup(const void *key, const u32 key_len,
 	if (!(ie->flags & INDEX_ENTRY_NODE)) {
 		ntfs_debug("Index entry wasn't found.\n");
 		*ie_out = ie;
+		icx->parent_pos[icx->pindex] = item;
 		return -ENOENT;
 	}
 

-- 
2.56.1


