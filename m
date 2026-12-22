Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797944358;
	b=Fi6R7byNBt5Oc49Qtp6qQ6XGRHgZoRWGfc7RtTY6if7/tRm8oLa3e7SUnAdK3YlpWQRn
	 Nbq+Nl80+J0TjczduHxcNvsGCgJ/TlRXaett3+89rCHN2GtbJ+DvwbtJWZy8uQ1pr9arM
	 ldpp6Eo7SrfO10gsFMOi/J4+PaVwMRlZOWTn9hNgUESALRc7GxgJpFc1pgnadfmSMMxsD
	 +VeWMvwrMv2BXQ1Z85BA2NNXyCkfPjEaZ2/MpTjxkC/pAOo0ePUlGfMav/CHt1M/1sOWx
	 QvAJ1lyShVcU8I736zzvhShR866NXyIpblXB66QhVo1aDvbykLvv6qJ/lstaIOLLmVQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944358;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0a4+7VZxvONHMGiPSXhSSxd0Ug/aHTQSh7Zu3/GjpGU=;
	b=d6isktOb9W523lgSuWnaU2PQ2PAd2Yhs0yAHclPJ2+fGtfsR4+RwCDxXoNvusgbFiHmA
	 YhodKya2DVctTum07Pw3AI/ij1G4S9fH/xSslyNWC7c9uKse4uSKkpow2l7wgdgYX5/eY
	 Pc/vgv3peNc2KaSOKsX0qKZ1PsnKQyo3GE2G8GiT6e7Hk1EJl2w4sOAQIA3fU/dN6v7JY
	 4OGRuNXGaBt6lulyf+PUw8e/tPgJXt2ZX5slQTO5SggTUoko15uaqXg/BZK4VpaayAVzR
	 oGIwpK1nLYN8TY162KwssumDBrXFslwPuUhjC9ZtNwuZcP0kct9S2UoHQRQ1TNex0Bw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WSKDRKm9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17179606A33A
	for <ntfs@lists.linux.dev>; Tue, 22 Dec 2026 12:59:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WSKDRKm9
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797944357;
	b=hW4fDRJyXyNGB1rHGx1mCSsuDLHijWkaQohi6iSwvHiZiBcfAq0UYEMW7YjlS3dlsw+U
	 crb0+/PsZOnpbad+H6xsAFucrE3p7JI6au6OuG+cM4eI4BLq8/3OjWwwLASVTR//0aQrb
	 Sd/cNC1y3L5XQob/1+UkCWtTN+pB6Wp7QqWFM2Bo6WQskBcW07jByTZ9POWksOtjB6LDV
	 F2oDbMtqtq0BTxtQiBnATtvS7q7tpPwlYHyWJSXOff8pGgKsh1Yr0GFVZTce4DxmvZAH2
	 HyqPC2BG3k9M0eWXyKUzHwIy/3Mr8xz8tlDQitExZ9HJk1O6wpI9VV3KllvdyYdDpZw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797944357;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0a4+7VZxvONHMGiPSXhSSxd0Ug/aHTQSh7Zu3/GjpGU=;
	b=uF+nKHhZuULNqHyNE3TIjzrJcF6rVqqilSZofu38mUKkokQyA5h/uluWszOnFd+qeUDa
	 SGyJ6nT7QT5Y/+zdckACXXgdmytL1w9fcHKjSx06baZ+7Lq7kctgyKz5Zo4YlnFUHJW66
	 jRGzMuOdmniolpvEP0sS1W4DDt5/p7jUD84EWEzAwuPNDugsUJhfEmKfQc86MVqfUT9l/
	 9Ngv6LlZyCCh07YDCiif98aCXmbEtalFaupWv9+J1tpoWucovCJi1uhE1VLktiIn88CAY
	 3M+1qzkqbF5IzIUuMabdtsnY/RPXhW39WrJoMyVLeze6rZzOdWdyClzyRz4gJjmWy1A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 090931F000DB;
	Tue, 22 Dec 2026 12:59:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797944357;
	bh=0a4+7VZxvONHMGiPSXhSSxd0Ug/aHTQSh7Zu3/GjpGU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=WSKDRKm98mzvLwCAzG/LRdyaNNqtOHp1QNYIBltM8bw91HVofalYDCizzATB98ysv
	 hCtzfdiXE5/1j40cjfGu0RQXg4GaoicugZiZgUk2d9m2odGCnBzCcB9d+2MphXreMb
	 xrqQY9HH77iwy1SkhN3QdIO1s4WnJUnFp6M5aYV22JFDyWjO3kUAEhTtFTvH0+j2YT
	 3FxOok7pHoDCEMfA+7yBR9qspK4LwATDyEHqw3MDYWIhDyHpZ3PZ2oXf6O2tllRWZ0
	 zf6ezg0STfU++Hm/cJSZX+hDp0ZapFf6AP0FTqsyXdQmEfWTMfCj62J7+j8DnmsBhm
	 jB/P/9/+c0v/Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 89D8C567D4;
	Tue, 22 Dec 2026 12:59:16 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 13:59:19 +0100
Subject: [PATCH v6 8/9] ntfs: do not end readdir at an empty index block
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
Message-Id: <20261222-ntfs-metadata-folio-nofs-v6-8-47e4585bdaf1@proton.me>
References: <20261222-ntfs-metadata-folio-nofs-v6-0-47e4585bdaf1@proton.me>
In-Reply-To: <20261222-ntfs-metadata-folio-nofs-v6-0-47e4585bdaf1@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1360;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=Wnj2y3CbVeTvBly+1W7VVWABGJAudiRKXHqYhevau7M=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmytEsV/bzheCG0+0npA2/TRbubZ3QlWn3MPnLioNoOtc
 Wb88niPjlIWBjEuBlkxRZaO/zdCfEK+fVoWp9UHM4eVCWQIAxenAExE0ZSR4eTcX+WVjYIN7Rss
 uHy2res6YcGYvvruAt6LbxodfU6z72JkmLXtZFR612ePRbJOly9OTN91wjeOU217opyPB/9OR8c
 7XAA=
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


