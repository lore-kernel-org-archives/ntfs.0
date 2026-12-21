Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797882710;
	b=MjEx8DwLmmxG+3CEu3TSxZWL/AZn1WglE9KQvBCZWR3SG0mJ/hLeeZEs5AdqzKezKHpN
	 3SeDApSlZFwxtRttrZAw1Ihbb56owG6oZ3PilBm0F8pcxeVY60pL8IGo8FQtUA1d8hbIt
	 Tnvk5hKbHHF81k3hFX/3cTb01J1ReWvLvte2mEbqKG99ePb3CsOvuIhJ+T9m5F1wkCl4j
	 NdSU/TvE9f+3OGlp+FxrPzShbgwQwwNIm7MOaHAvq2FQgrXhm7bVq8ts4Dz5Of76iIKzV
	 szS9hSgjfpbuyfrg9vLbuZLWCvWrIDSMRAM4gCcUb9xJHl0zsZdBhbdBGSVuIxoT/Qw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797882710;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=IlpIHF6/8qT3aPiMpCHw0/nOI4vLUHIFewFSDABRDqI=;
	b=3UxF972l5TcUB95isOkbUHs2+G/bOPs1UVP/rjpH1j1JowsdRBf9SJFFcuJVXvOo4Gp3
	 8A3bAfdb9LRJEZlxHOilVGE6fXoj4zB+2mg5Jt8M/aWgUXONQ8FhP8Xrh/YOuz22dwmhu
	 I04DdOgvDec4cvf9AsRLJrs3JbKhWDbz/KVj1oboB1LlRF6g/9MldlXxRnltvuPTbItTp
	 4+vqhfHKiW68wLgFaQA3C3Zek4is645lA04RGb4Df4e0VNEpZteeZpyMVC5xJjcw0V9oC
	 Nj9V99l4y6Nn1KDJbC9wjDlORKFDZxDx6G4fEyBWGlCiNj5yW7TR01Z58457lKiaTaw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="NJ/OkWQq";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6DF6606A31A
	for <ntfs@lists.linux.dev>; Mon, 21 Dec 2026 19:51:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NJ/OkWQq
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797882710;
	b=Ew3vXBdlcUMeAXKmzPHRi2P0eCMZqTEncyanalsiGDgNJft6qnqFzzZAr/RnXJMOJ4kq
	 OVS9TIRshlzSpidPG3PQoeWLZdhHDqVmGZVnPJpXAxd4hEgg2rXYQJgWAmGsGILtcc5tG
	 HiYMftFpbVYdonnsuHwKeMF6+FhSBnv5TTQztTxuTkz/4pOMF8YBEw8fmIUPh6PgEyQMt
	 W5ur+R7uSixZE/7f3n0ZdxWgB76q6i/yHCOMHB5dpxOgnq/Z8qbL/ueB7hhJVUb4OL1mJ
	 +K02PPayowH/TBUwC9FcmcL1POHVGX9oWslOrdsWx8OgLHWR2S+5lCZnSXEdikv0d6g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797882710;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=IlpIHF6/8qT3aPiMpCHw0/nOI4vLUHIFewFSDABRDqI=;
	b=mAYocgv8XNGaChfLdwSzkkL+3RVIWWDEi/uTyox5Ufj7T7DKk5zmp71GV4B3DRP2PrlP
	 q3GkxGqumhOPUPJF78QnTgawExtIrKrkPX4USG5iNAoOJg34BQEPNkKCJqaNZHfoTqyDH
	 tSRKkXwjKRqEbuqVKQOX7WtaMX9PKHVfQMqba2JRa5SlpWTo+Dy/2RkDQvLsLVPHCxAg9
	 SUH62nyT9GF8KxD5y3xzcgmeyjfA9ulkVQ643PeOA7c6MNyBUamAUEqVI7RmEBTRRLkVF
	 vvfiWlRtNc8+sBW2a9TYteXnLmbcuorPFuxGIjQoH7TyzGbJI0uQ9Ty61KR9SaxkuAA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 33B351F000DD;
	Mon, 21 Dec 2026 19:51:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797882710;
	bh=IlpIHF6/8qT3aPiMpCHw0/nOI4vLUHIFewFSDABRDqI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=NJ/OkWQqT2HSYyIgj1m213E+X3+B++GgDsMtbfsRCLucmpkbBqClxmU1eU71pr/6t
	 z7fEcyA+0EDcViOM6bGBJilIY1/ABllZMLIe87+hVgFnLfYzKK+6J3SsYORiA7HGnx
	 sLd6oOC6Lkln+/niEg0lO7WyPw1mErSryJaOySQLnyD6uOyd9qQ3fXzb0Sw8Yz/c1f
	 peh+0KyX4TH0QOkLO9STdQMBXVTLu/2dJv8oTXPJ2Z5/gHLtS/QbI5Rxa+YKyTx7lA
	 Oij80WmPOYJk5gDDhyGK+3o3xbDBPwZJ3/VhcxktXElCrynBVuK0EjgnD2iYYnf1Lp
	 j0KVNT3GGDzBA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B69AD56433;
	Mon, 21 Dec 2026 19:51:49 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Mon, 21 Dec 2026 20:51:50 +0100
Subject: [PATCH v5 4/5] ntfs: do not end readdir early when the next entry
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
Message-Id: <20261221-ntfs-metadata-folio-nofs-v5-4-208eacbbb9fa@proton.me>
References: <20261221-ntfs-metadata-folio-nofs-v5-0-208eacbbb9fa@proton.me>
In-Reply-To: <20261221-ntfs-metadata-folio-nofs-v5-0-208eacbbb9fa@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2042;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=2ikcxmE75MVQ094aJUfRo4JnF5ZG47tTetzrlbuxrew=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmzN5mCBvpZz8datcrvf8spUZzJk7rjSGMv5gjOn9uUaX
 j6Ln7M7SlkYxLgYZMUUWTr+3wjxCfn2aVmcVh/MHFYmkCEMXJwCMJH/ugz/tDe0Hp/YZ3t1scIG
 abVejWURB8KKrl3byTH/6QeG21yZnxkZtl7a1fnyc2w3N7PSXn+btzeXMP02Waeq5B2jvNN7ni0
 /EwA=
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


