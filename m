Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796597413;
	b=D0vFQx4y0LqYlrzBHziqfeKpdwOkYyoUy7CQw+4Kp8N7+v8e1xlvsY5gomiEjWhNbZnl
	 9O5NFj3YObSKgd0vePgXUXr1raHFX1CQcImcSOa1B5Lrb2zS8V8Sg3wR2f1+kDw8hccOr
	 U4wJS7tm5rCmoEYSibSHLYqnkcAmkWSkwnqxo7QDmeJk9BUZYcNWItGAt3anggmlHykA7
	 5BpR5mdtH0dyVK81Ka0G+NmPKxRb0wswtkHzhrxe+WcVTZjNQpsEhKCN4CacAhY1Vz3eq
	 GkQb1MLJgq2LanGZAV8KfYyp3HPyJO7x7bNJIcn0Tpg4npnHoyeGTdGpmzc/iRdwNaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796597413;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=f1egYLiikV0cTbRwhVj1uZ7xXmKACcPKYLeTIPSJN9w=;
	b=qAWDMwxkjvBtYmwEQWi48yExcK0sanmidSUYiwouG8MkAd0TrN1vJukp4nON+WdU1oN+
	 s0cmnCZtqIFEc5thttz+sWBuVOZ0PgtRXHIyUIfWjabc/847QV0TybrZAFstUJSUMg2Jf
	 wZzhgr6TurGdOWxKyJSS1Xr/Gz42UJgsfK/4bjVyu6OYNNA1dHlPa3pzQ16/BuR6A6oMy
	 fDaIPXTZyUGGTzklxlt71yGPQQZFcR4cj0aeFKmuKKcJNg50Hk7fLsZB+aMR6YZ2/+fk1
	 nR2RokSt3ZGBpdVCy6MVG2oWaMHSH9T2zCFUoB5Stof+yKYzYBEKrW6o6gmjfN9OXVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f3cWiFzG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5AB1606A31F
	for <ntfs@lists.linux.dev>; Sun,  6 Dec 2026 22:50:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f3cWiFzG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 475B21F0092B;
	Sun,  6 Dec 2026 22:50:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796597412;
	bh=f1egYLiikV0cTbRwhVj1uZ7xXmKACcPKYLeTIPSJN9w=;
	h=From:To:Cc:Subject:Date;
	b=f3cWiFzGcQvaBa4JK5afbi9vXBafsT5dfm0XTSOVmp0+9UkrbaLw9CgVgcpf0uVWp
	 qCemuPQC5cHeGu+1zJHTBoUPgJASBr+E2QCXUQ8f8dhidGbh45F4WfJwB5RFZ4Cdpy
	 jJMoAWSqp0ixgH36YDGuloiPe7U0DHP1tZYbLCnj0v/3PL7mcQonMqXtaRSGIlup0R
	 kymy3RpYldBhjHfztgYI8EW+Gs+zYmlPk09QaGwiz8X4KDQahZ2dDGnvftbUpzFXSH
	 NoLBdLYth7DuEFFyISQQlrZ3XixzbWGux5tbTwlu8XkaE+vQG2O9qB2r09JbcaLTyn
	 0Aw0v6CraTMrw==
From: Namjae Jeon <linkinjeon@kernel.org>
To: hyc.lee@gmail.com
Cc: liubaolin12138@163.com,
	liubaolin@kylinos.cn,
	ntfs@lists.linux.dev,
	Namjae Jeon <linkinjeon@kernel.org>,
	kernel test robot <lkp@intel.com>
Subject: [PATCH 1/2] ntfs: fix truncation of the attribute compression mask
Date: Mon,  7 Dec 2026 07:50:06 +0900
Message-Id: <20261206225007.21604-1-linkinjeon@kernel.org>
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

ntfs_attr_open() clears the compression bits in the 16-bit attribute
flags. On big-endian builds, ATTR_COMPRESSION_MASK is 0xff00. The ~
operator promotes the mask to int and produces 0xffff00ff. Sparse warns
when this value is truncated to 0x00ff.

XOR the compression mask with a little-endian 16-bit all-ones value to
clear the compression bits while preserving the other attribute flags.

Fixes: 495e90fa3348 ("ntfs: update attrib operations")
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261204200749.M5KLEwCb-lkp@intel.com/
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
---
 fs/ntfs/attrib.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index c192333be83c..543354720483 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -3334,7 +3334,7 @@ int ntfs_attr_open(struct ntfs_inode *ni, const __le32 type,
 		 * Also prevent compression on NTFS version < 3.0
 		 * or cluster size > 4K or compression is disabled
 		 */
-		a->flags &= ~ATTR_COMPRESSION_MASK;
+		a->flags &= cpu_to_le16(U16_MAX) ^ ATTR_COMPRESSION_MASK;
 		if (NInoCompressed(ni)
 				&& (ni->vol->major_ver >= 3)
 				&& NVolCompression(ni->vol)
-- 
2.25.1

