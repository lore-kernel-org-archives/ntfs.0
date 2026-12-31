Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798744896;
	b=XmloJe6NIIrp6sQQ6ykfVaQy/jRRat8ljj1yGa0C3VQvioE4Yj96yKVxcHUwCYdMuHop
	 0TV1qsv6VWUqJUtU3lCFcdJ17ISfEiaSu9x/Y8UPmd1qYujP9KTVtvwhcA7+VnZlRDuUm
	 /Vxf3M+Hoykckl3J42hCfmKETNIxNjufh6BM3eR//sp081Mhjzs5kgxc5X15awCSh9gVK
	 PfeZI+PQ7j8D0Vb2pu+b/IJED1xZkmAudHGc8S5ChVmY1fVOTX/UNVgLCmRZsp1jnVE5J
	 iu1QSHyxl9JyuoOzDguno9KIwiYxLiHPfuDxzD0KInGj3EG+Yb3TrrID2/e4fLPVjlw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798744896;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iKJueC8FBdz2ewZCE2BiflIVMgGFF6gfTPhYN5e+V/w=;
	b=xh45Bh5LQWq1CCdCn5v3h4kPcx4XErJbyZaRd3oKB+X8WESfpBbVBWHbJMm4a3Gx9qof
	 vY3S382J2hXHFTBOsinGPSco8Ev8UCj+duqfETbNutZItivSJvzc418BqbedSMAfEpPe3
	 qQIe4a8VGCaPTuoXrDVzPRKExiLQzxrhVVnPImDOSBkxnX6kZeN3gnSbmYk9uuR6KFRUi
	 mibPHFExRwNpDsSx5UBNBztNPIgPIQ3PkXGtTEWMeJbzKndD8jgJiuS9Voof8kTwk8FVK
	 Q5yoNZnpuji49Dm3y+P0TpB1mxVhckMlGKnv7OUdWbsto1ATRRtTGhJOlXRCDgZIlCw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PgYqdnlZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34E5F606A688
	for <ntfs@lists.linux.dev>; Thu, 31 Dec 2026 19:21:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PgYqdnlZ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798744895;
	b=A3eKFyi0kl0yMXI3Bl/2wM/myZBIk4sRzOCmecsIvmjL4/BmGj+/YvfG2k5IfOW47Yqj
	 kPkIMCqHitVaxy4e9xdsRg/5td4Tk3oMM8AmBrP61bj+vhD2PP/p4rxOjE6WfMASxaYlQ
	 3cXtTqMKQ2f+qmgTqCYP2xc0ClhoXUQ5KrTvvVfgH/dSjZZhV1fS/13tH+4dmJgB4+A0r
	 +3gYfAvFTr3+zYroWMHFUW7FOaNuT0B9xYkAoYKe7iFGsNBtSC9fQM1VwYITIa95fWJsa
	 O5Xp+Q4IJ69MTMJUBTzkt0RguBU3RORjeKvWFu3do/vwx085owx93TxY5jLR4dP3I0g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798744895;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iKJueC8FBdz2ewZCE2BiflIVMgGFF6gfTPhYN5e+V/w=;
	b=Rh3SVx75F8o+v+xljI5ftiZod/ixRoSBs4iBUu12gC9Qxg1cYJJna34I91h5b3t8qNJv
	 cy8eYg+dEXkhGq5PrN4wpnK0VGc0Vg2GWtU0EbgEbCv2e9vKhFSukNfuuHdBYKALt42jH
	 4/OjCLGP4MjOqlEcsqYhMIKyivqS03DG7eveqIEpI8MavyKCqzA6jQsfZlFNqGFCTMP52
	 /7baG3vNgzpOpf6o4k3LQBBYgFq18Ver7at57dlY50fCDzAsIh3cvJZgVY9gzfwyqmbSj
	 83KaiJIcGJvv5rBP2idWmqoz7ItSzhSDVp7D/zwOG1NCz5/5gZrR+NWhq2SqCGlT4gw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2A12C1F000CA;
	Thu, 31 Dec 2026 19:21:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798744895;
	bh=iKJueC8FBdz2ewZCE2BiflIVMgGFF6gfTPhYN5e+V/w=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=PgYqdnlZY9mEcRK/gqf6KI0zJc1sDGZCNuK59WBwXys5XCCJOrry/nhl7jLPtv/RI
	 6vbIMrr1V8+jammogEorgCCjY0JZtE8V8AuXaQO5uBG9aoFkXZm9xg7zhOixErMOER
	 b95URc9WVE+Kt0hUL8aNrXSTHxqxR1kRRM3B+lel7Ikr1JNlj+7/xGXlkZ9Mx2Q2vM
	 3XPeNVPVyY6XgtyFUySrtCwPAZ0dJ7EWgaC5XTmPIu/JhJ7vw8ayFbgsTTfUsusPbT
	 bHbGCpDDfS6rVAhoak7Vqz/6zCX2Qtsl2SMwqlsuZKCj5CDVLzDfgdg/bpYbx16NFd
	 HFvsd10cur1Pw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B2F0054E81;
	Thu, 31 Dec 2026 19:21:34 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Thu, 31 Dec 2026 20:21:37 +0100
Subject: [PATCH v8 8/9] ntfs: do not end readdir at an empty index block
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
Message-Id: <20261231-ntfs-metadata-folio-nofs-v8-8-03cc4734122a@proton.me>
References: <20261231-ntfs-metadata-folio-nofs-v8-0-03cc4734122a@proton.me>
In-Reply-To: <20261231-ntfs-metadata-folio-nofs-v8-0-03cc4734122a@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1360;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=vHViiTiYaSYi3SxfAAIJ9xhSpcv3rkaYdxlwTVW+OXY=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyz1dZ/2Tojjm6v030Uopkhvi1sc+zJCxb6ehYvZRQP6
 P5bs6Wko5SFQYyLQVZMkaXj/40Qn5Bvn5bFafXBzGFlAhnCwMUpABOpnczIsE5gxdOrKmIie2W8
 XKftcV7bf/Fv4Cahy8uv8b0snJsruZDhv89lQdH5R0tW9Epz7D7ubcD6TZXx8vcu30aB2o2+Hyd
 UMAAA
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs_index_next() returns the first entry of the leaf that it walks down
to. When the leaf has no names, that is the end entry, which is
then taken for the end of the whole index, and readdir does not show
the names after that leaf.

Walk up from such an entry, as is already done for the end of a leaf
that has names.

tests/ntfs_readdir_error.sh in linux-ntfs [1] fails without this
change.

Link: https://github.com/xerrni/linux-ntfs [1]
Fixes: 0a8ac0c1fa0b ("ntfs: update directory operations")
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/index.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/fs/ntfs/index.c b/fs/ntfs/index.c
index 9cdb262a6aa..493c4b60f74 100644
--- a/fs/ntfs/index.c
+++ b/fs/ntfs/index.c
@@ -2437,12 +2437,11 @@ struct index_entry *ntfs_index_next(struct index_entry *ie, struct ntfs_index_co
 			next = ntfs_index_walk_down(next, ictx);
 			if (IS_ERR(next))
 				return next;
-		} else {
-
-			/* walk up it has no subnode, nor data */
-			if (flags & INDEX_ENTRY_END)
-				next = ntfs_index_walk_up(next, ictx);
 		}
+
+		/* walk up if there is no data, also from an empty leaf */
+		if (next->flags & INDEX_ENTRY_END)
+			next = ntfs_index_walk_up(next, ictx);
 	}
 
 	/* return NULL if stuck at end of a block */

-- 
2.98.0


