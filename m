Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797581367;
	b=urd/s2wv7axyQDtA6oHq59ARDLzENoVMhqzwrypf7uyuRtkkbZU4Rur9uCRt2K8u59zp
	 EgsZGev5BKjEflAVpktTiJdpw/v4ocDLTIP3CrcVH2BKj1+3MULQVhYqBqi/RnYpUAnIR
	 QJVHa7Q0qYZRcmJHlySi7Xijpd33LI/9kbcVe3AYMozlXD5jLXxoM2aO2I8Z0rrHss9Ca
	 1ez2T8ge4xRgN/ELvjv9E58GQ0FatgatbbM8MZGRp5gQ3EwlOUFdxUFDlKrQheEPA+s4d
	 nbOXvnzdavCdvnEFoDZzpkMXC44+kY63Y9ZsD7Uof4hvKC/jb8IjBjOZJM2EkIS9StQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797581367;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jnNJPETU2wKX3ahqnL7QF9ZGdi9ehHqvjD0XdyfhfhU=;
	b=d+SN2ydxkcEgbuv9DCzGXWg93+ctuSndCwE30PZtQHjynnh607aXY4W3trWC8LdUEiqz
	 AyG0yRWcNjD9Fq7v+NBdqEzPU+Pem/zolmFDMs9jdegOczNIcsehpHZeL0OE1uUWs8eVj
	 5cz7NTaBqBL8ICBnS9zMU+o9CNr53Jc7QyroADSCvbIETpi1Ky/8yFe32issGcqFhgcW6
	 eqxQmJnxEXoBKWDjRyN0manJEqxvB9Da/n03J7iTGdaAGZFgYx1YDWDO6Qw8GWV9e8HYe
	 Us/JBeJSPic/KwyIfYO34lsD8MYokXN+PX1/J/8a0eJ2mcj/MBAm57mknXAJzlvqW7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CaFSB5qU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05E1F606A32D
	for <ntfs@lists.linux.dev>; Fri, 18 Dec 2026 08:09:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CaFSB5qU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86EBC1F000D9;
	Fri, 18 Dec 2026 08:09:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797581366;
	bh=jnNJPETU2wKX3ahqnL7QF9ZGdi9ehHqvjD0XdyfhfhU=;
	h=From:To:Cc:Subject:Date;
	b=CaFSB5qUbld4by5DpFo0JLncgrFlAjrNnpKbsTOnYb56bSWtli07530N380YqDQJ9
	 ySpV9hOvp8plIcofD6n/ik2Lu3JcGIOgL0eppTklwbl9PacAmKdLhpkKKwfnst2x+9
	 2n1SnbDhKpb8Q9TGzlYXrleBqy7d8WLlR2xCseL1XNQLhXzbi1CHIVhVhsvZhXjcrw
	 iynk/yWFNFPJW/5HNsmMrZo6Phe7eqde3eKGBHCNmibnx20FBhIlSams7ykR7VP4uh
	 6LfKONtMwCVaLJC2Egk4DFQWESoCGnDN7utvtfl3ksW+OZy/Ctx5i6JI0DO8Z8l5d5
	 YDdDMyBWuU2FA==
From: Namjae Jeon <linkinjeon@kernel.org>
To: hyc.lee@gmail.com
Cc: liubaolin12138@163.com,
	liubaolin@kylinos.cn,
	ntfs@lists.linux.dev,
	Namjae Jeon <linkinjeon@kernel.org>,
	kernel test robot <lkp@intel.com>
Subject: [PATCH] ntfs: use ERR_CAST() in ntfs_attr_readall()
Date: Fri, 18 Dec 2026 17:09:11 +0900
Message-Id: <20261218080911.91536-1-linkinjeon@kernel.org>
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

When ntfs_attr_iget() fails, bmp_vi already holds an error pointer.
Use ERR_CAST() to propagate it directly without converting it to an
error code and back, as suggested by Coccinelle's err_cast.cocci.

Fixes: 56cc42a7b387 ("ntfs: return errors from ntfs_attr_readall")
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261218085258.jNEbDpik-lkp@intel.com/
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
---
 fs/ntfs/attrib.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index ced5665ccc0f..6ab27cc1dc78 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -5843,7 +5843,7 @@ void *ntfs_attr_readall(struct ntfs_inode *ni, const __le32 type,
 
 	bmp_vi = ntfs_attr_iget(VFS_I(ni), type, name, name_len);
 	if (IS_ERR(bmp_vi)) {
-		ret = ERR_PTR(PTR_ERR(bmp_vi));
+		ret = ERR_CAST(bmp_vi);
 		ntfs_debug("ntfs_attr_iget failed");
 		goto err_exit;
 	}
-- 
2.25.1

