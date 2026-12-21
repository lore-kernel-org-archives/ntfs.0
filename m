Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797840842;
	b=CsqnNWrDCaAdVyOAkYRXLqGlQDA+5yVRgz6bi4CEs8FkuiXieJZOqYQ41jP+oZwzL6CW
	 b21JpKaafgzQYKqbNhNJ8XtgsZMirnlOGf8RSmZcQ8yPBOSBN5hS5Q81RFMMbIr9Z0kOg
	 4jZsIRwfQ6DrDlAkHcNH94pfeXe2KNwTCqNqFKv/T/kCc+mIu1cwo9UuPA8y0peqNiEYj
	 tITejVwDh92/IA1W+13iSMnOSiR4ntwqfyy2dhYytn8SQ+OfBHPhSNWNa9sxl3sy/Z0oS
	 MGu+g969IuLmekclefY1ep6STEQ+OmvJgisOTkydcXY9WsGEcOWIWKulu5LPmNvlNbA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840842;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=a/RACfEweCYZC54fl9oeBrRQUdPKAyKQ4yMKLp7vF04=;
	b=h2E5qB926hZA1elgSwHkWMdVwETCPb++qYO6mwhYQlPwEhednYkcLfOhzkM1z9LMN3x5
	 CSP+TGMF5NeWKJPo4682txLEKkHJr7TpG84Ju07a+lJQnzjIKmRYrbfWlMB4QRN9/kLQN
	 J8lyI6oNf6ZrBTOt+1XjcCXWzD6agb0vqmfv1ARnOdpqmNmFiOyfm92c8/0DOp6btv6M6
	 Rhhpp+lUNz7QVauu6RNnhLpDpyXVVnFR7OHvyulBQ9rc0i3IC5LIgppJMT/zXP9Goi4Tr
	 9lKCwYc68r+ZXZ0nljRCjHaPsdUATxinAUo1ycvQyDf6BqDRS+GLzuRGgjVGTO38D7A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AfSZgu3m;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EB3E606A681
	for <ntfs@lists.linux.dev>; Mon, 21 Dec 2026 08:14:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AfSZgu3m
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797840842;
	b=O8xBqqJ0cg7qPofk0ZErS+Oh9KCRy0fShDb2qW478ewBllf3TsOkhjSZVfJ/DsuFpfTs
	 j1KfoZXvg+4tFmGxDTLFNIFg49Tnp1It30JQ3C0LoPu7AQo9HWZKWZFWItlL28SN/rnY3
	 IDMtby857b8ohvVStCuG4U3wVP3SiMauaIbNa4zIGyAgj6HB1elNNOSwh/7Q4Q2bmlXxv
	 +0aJ30B2nijzahRXHlTWC1Yn3Mkzw25QppTcwYMx+kXPphQ1qfgI1vOcXNPeF3i+Pa1Wl
	 lLW+Tro4TvlsFjpGCg37ZGm35AQxLBPc6SqpbeJrnrUShYV0Sm/BpU4Z6MWo1GNvAuA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797840842;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=a/RACfEweCYZC54fl9oeBrRQUdPKAyKQ4yMKLp7vF04=;
	b=KCDPLyadbSKmYI6tI6EgMAA1UoW+1U784Xb/M+0A2rV2Kpsip8IImgPNt/F2vctnwPb8
	 qjANboArmaNSmdlvYj5hB7wTDO5v/W84DS7ObnVE4f9soml6SyFxdB+npycr/TifV1kps
	 RN3I6QWWATVl6pyjgnaUuf7ywYNVatpJ4PEPswgAWZI0X8KCz5g8CcNNeS58zzWJO/GLb
	 AUIxTT1/W1jdm029UYFOFXhhSPNH/4RyANf/LJJeZF1FIBJjsPStnrmHjWS5afsSKU7qC
	 wTKaZafuOiZ+GXgLweSMLks0ekJQf0D3i17gBa8ptJjjQQRzIBMqmTmzKjxTL6my04Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CE0801F000DD;
	Mon, 21 Dec 2026 08:13:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797840842;
	bh=a/RACfEweCYZC54fl9oeBrRQUdPKAyKQ4yMKLp7vF04=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=AfSZgu3mBhU9y8OsbpBBIqcNMO9RIwFgtXdmx/b5Aeb6TXPygdPKXP61Q0XCpPD2+
	 nHDiMAYK2rFnH8pidrguBXaFMr5Pn0fTqDwEoftC189P/pZCaaxNZyEVl2BlNAFzLZ
	 oM7SN636iWxgwKNfWKqK0DJbzabuquhK9qMUkxZOvpGc9IBfv9PxBSt0OANlipGYAy
	 D3HwHDvoutJO8iqKt/KXrm3x3OASOpnvFN+TWv1zb9ztWXOSX/otBieWpT5/ZnAGtV
	 +NZy1ZpruQVR4sNMYwBosIo8UrPZZ67nS9LnftkEUvt3jpYCbjE1P10Yelfghxqszk
	 +XuOtulV9Zf6w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5FCD05608A;
	Mon, 21 Dec 2026 08:13:59 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Mon, 21 Dec 2026 09:13:58 +0100
Subject: [PATCH v4 2/5] ntfs: keep attribute writes out of filesystem
 reclaim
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
Message-Id: <20261221-ntfs-metadata-folio-nofs-v4-2-39397c0bd435@proton.me>
References: <20261221-ntfs-metadata-folio-nofs-v4-0-39397c0bd435@proton.me>
In-Reply-To: <20261221-ntfs-metadata-folio-nofs-v4-0-39397c0bd435@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2703;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=671pdGtjEVKVAlrcB2KsUusEJRV1ijYmygZNtCJFNTY=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyN+0f9Mzyfy3+9c51dtMVhd/AqqRa9Bb3+8y+l/Lje6
 KBXHHyyo5SFQYyLQVZMkaXj/40Qn5Bvn5bFafXBzGFlAhnCwMUpABO5Uc/IsNJReJqUxrbNgdur
 Fi5Tu3NwbmvH3E2H2QqczW+yHV+x9Dojw6sZv2ZnXNVMeqPzhO/RGmUNOznZtxwn5bZ+3ae1Tub
 MXG4A
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs_inode_attr_pwrite() allocates page cache folios with __GFP_FS, and
most callers hold an mrec_lock. __ntfs_create() and __ntfs_link(),
for example, hold the directory's mrec_lock while ntfs_ie_add() writes
an index block. Reclaim can then take the mrec_lock of an inode that
it evicts.

Run the write in a memalloc_nofs_save() scope.

Fixes: af0db57d4293 ("ntfs: update inode operations")
Reported-by: Baolin Liu <liubaolin12138@163.com>
Link: https://lore.kernel.org/all/377e2874-b139-4bb4-8b2b-fbaf2b4b3843@163.com/
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/inode.c | 32 +++++++++++++++++++++++++++++++-
 1 file changed, 31 insertions(+), 1 deletion(-)

diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
index e2618ef8426..2034954f45c 100644
--- a/fs/ntfs/inode.c
+++ b/fs/ntfs/inode.c
@@ -9,6 +9,7 @@
 #include <linux/writeback.h>
 #include <linux/seq_file.h>
 #include <linux/mm.h>
+#include <linux/sched/mm.h>
 
 #include "lcnalloc.h"
 #include "time.h"
@@ -4117,7 +4118,8 @@ static s64 __ntfs_inode_non_resident_attr_pwrite(struct inode *vi,
 	return ret ? ret : written;
 }
 
-s64 ntfs_inode_attr_pwrite(struct inode *vi, s64 pos, s64 count, u8 *buf, bool sync)
+static s64 __ntfs_inode_attr_pwrite(struct inode *vi, s64 pos, s64 count,
+				    u8 *buf, bool sync)
 {
 	struct ntfs_inode *ni = NTFS_I(vi);
 	struct ntfs_inode *base_ni = ni->ext.base_ntfs_ino;
@@ -4221,6 +4223,34 @@ s64 ntfs_inode_attr_pwrite(struct inode *vi, s64 pos, s64 count, u8 *buf, bool s
 	return ret;
 }
 
+/**
+ * ntfs_inode_attr_pwrite - write to an attribute through its page cache
+ * @vi:		attribute inode to write to
+ * @pos:	byte offset in the attribute
+ * @count:	number of bytes to write
+ * @buf:	data to write
+ * @sync:	write the data back before returning
+ *
+ * Return: the number of bytes written, or a negative error code.
+ */
+s64 ntfs_inode_attr_pwrite(struct inode *vi, s64 pos, s64 count, u8 *buf, bool sync)
+{
+	unsigned int nofs_flags;
+	s64 ret;
+
+	/*
+	 * Callers can hold the mrec_lock of the inode the attribute belongs
+	 * to, for example of a directory while ntfs_ie_add() writes an index
+	 * block. Reclaim takes an mrec_lock when it evicts an inode whose mft
+	 * record is still dirty, so keep the page cache allocations of the
+	 * write out of the filesystem.
+	 */
+	nofs_flags = memalloc_nofs_save();
+	ret = __ntfs_inode_attr_pwrite(vi, pos, count, buf, sync);
+	memalloc_nofs_restore(nofs_flags);
+	return ret;
+}
+
 struct folio *ntfs_get_locked_folio(struct address_space *mapping,
 		pgoff_t index, pgoff_t end_index, struct file_ra_state *ra)
 {

-- 
2.56.1


