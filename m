Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797957444;
	b=gAK0l9eNxouklOIoFucsyy5zYbEVlTp6J7k9OX5eQqdaeFA9qCGyItXfm8cM+QLK8ZIy
	 WwZPtZjA+7hqBdlk+EVpbg/hr8jBMhHatpRlKnAtO8T9HFpx6rmxNSIMLt89+AwgZbTKm
	 KtlZ8oQRE4P+j+q3f+WcTN3DZ//iyiXqStgt3QPeAqbRyHIw7IlGik6MwmiLH11zb78HP
	 ENZYSsa75D09Gx03nEbiqbnh1hHGdQUWOC7+EseKYZQBeMhIohRhelg4BtiNTPxkdoguz
	 /5WhULtAe61RZ6vAuT3lFp7IAETv8iEUhr8xacKRpytroheXChtbY4vrWOnNYjgUGog==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957444;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0a4+7VZxvONHMGiPSXhSSxd0Ug/aHTQSh7Zu3/GjpGU=;
	b=uNCQX+LPJCEZu6N/OtGyit1Q+asaenGaliFFt3zWGTp3//Pg6aeXPIzZTEneshlh32jN
	 abqWoqZpGQpwkdx4rSPlRigNVABwL6+/WljjrL55lvFrBtW9nLHu6jq0qZEu0Zu5l8f0C
	 oV4eTGdC1J2WByFXJiIMovUFc9hUsbZ2toiA+TUyZ/Hrs+DtKPg7WUYpdhvRtokscvdgC
	 IU2H5DVCFJqmsWkHaSXeZ0Agurbs21ah6BtbzT3FXjNmRJSKvL50jJ74OdaKqrpqOpdec
	 qTx4I4Q+VSLSB5WS6Lu8CGGwP/dbYtSbqYDEe+k4EzZd8itaHCRYPrIvccRQgQz54jQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GxbCuX85;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 695B5606A31A
	for <ntfs@lists.linux.dev>; Tue, 22 Dec 2026 16:37:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GxbCuX85
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797957444;
	b=Nu0NBWD3GcxczZrUu5WzfZ7ynBP+ZLD/M5VOHJlSXAd+1R1lyFeOSVbwlttkZDwSoMwZ
	 FPoy1yKiKtpKx+Fs+yxn+CBuwE1uNFjS/fXQx/Y2H+NDwaKtDsjufGmnOK6WKt5t27rxM
	 nRTfAZ2wc89O1u8MIFrmiShsO1eB8jTFm7LCkhqAbQaaLwK6+bRg717nMeWwknIbb9W32
	 ktU3MuYpwVMVW3BaZUS1yATXJQ3E2hW47tmb/3tsKemTzwMrwry1AIEBqAbj5H/Os4Dkc
	 4bkOBEAzTRaNY0CmPWPw/p2UA7tp9foFhQjrdS1sdFLK4iRnBmLp9sx5h1C0zY+tbzg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797957444;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0a4+7VZxvONHMGiPSXhSSxd0Ug/aHTQSh7Zu3/GjpGU=;
	b=2EeNI76edJR4HMIiCyrZFkgEQ0M6iqybnqLqn6Z54FwAKjvGwq+zYgKIU1ZntSzSLhw7
	 VxxZ4Eg8crkQApWDjm3MDaua/xo964QZEcPsF0fEr8UkFvm5Z47qBDzAxh26/ucwJeJd9
	 2F0o+LwiQDA2LbMgfYedhSX04LWKDZOOG0s4y3IwE51X5z0H1GIvR5r0Nzu7NaOIezPgm
	 8UEaiP/JGzuZhRSRyBAUV2GEKRHO1SSSA95OjTRfC92v4cnEr05W678qjwZ4rdYy68ezB
	 5CP2FsnclS1/944sv2flQUYFU0r5ipPc4SNU37/7ZUJ7HQz7vfTF5+G4sn9ADCflUDA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 562151F000DC;
	Tue, 22 Dec 2026 16:37:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797957444;
	bh=0a4+7VZxvONHMGiPSXhSSxd0Ug/aHTQSh7Zu3/GjpGU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=GxbCuX85ifl9nW4ApikbhezZDy1kLBdbOF6b2GzBUoLi62KagSegldW+kPNrPiHfz
	 KwJbe6HH6FmfS1aUSDRdiWG7jkoIKJQoeaAFKNgbA8S43a73k7YGnbjRJSzKSNlTg2
	 hSIwTdsXodAoXTufb6e8dcYILICyGk6hp/qAJRZfRQSM0aAghkIpBI2GN6F5CzENyQ
	 i5r9tQu0xyFylMQlcl9oLbeim1+2FNwecQUBaXMlLtLlTICgTNJcfwFoYoTmZNrUcd
	 8l7zXaMdeeqwoBnzpB2ZIyCSiyM+3NAnlnSAdP204N72y/t8zrz8ewExNsjCRIE5y0
	 VsA7e2jZGVfzA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D7457568FA;
	Tue, 22 Dec 2026 16:37:21 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 17:37:24 +0100
Subject: [PATCH v7 8/9] ntfs: do not end readdir at an empty index block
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
Message-Id: <20261222-ntfs-metadata-folio-nofs-v7-8-7b0302ea8641@proton.me>
References: <20261222-ntfs-metadata-folio-nofs-v7-0-7b0302ea8641@proton.me>
In-Reply-To: <20261222-ntfs-metadata-folio-nofs-v7-0-7b0302ea8641@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1360;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=Wnj2y3CbVeTvBly+1W7VVWABGJAudiRKXHqYhevau7M=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyt5XZFNy/uFnpxWeIlI4v2nB8v+ZY22Vrmh2yxmS/W3
 VJZt1Guo5SFQYyLQVZMkaXj/40Qn5Bvn5bFafXBzGFlAhnCwMUpABM5sZDhDy9zw3/HI7LnnzgG
 Wk0TTNNpPWmie0jdfoPp1AehliWCfxkZtmlk3Wc3CSkNLz1m+c3j5ZJ+bp1jj9NX7vr8t71NsVC
 RBwA=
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
index c9343bf113d..64b67f87696 100644
--- a/fs/ntfs/index.c
+++ b/fs/ntfs/index.c
@@ -2372,12 +2372,11 @@ struct index_entry *ntfs_index_next(struct index_entry *ie, struct ntfs_index_co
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
2.56.1


