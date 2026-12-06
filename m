Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796597415;
	b=fD/eOqh7twSzhJy54aoezQ+c30cFxRParmG8vpL5AWLneXtvwvy/sQx9d9XlaioSqzNa
	 72a80KDAWCv5pJbGPZPK+1a1IjIMpoHpvJnqUNQBsM0twucnE04nix+6toUSVazpnZCLv
	 FtmatXVNzCPWmR+bHK/1vUfotG/wCeKz+aiWZZeA6d+Te/HBX7PB4/cvt6jJ+mDC/T5w1
	 cO3Bbce1pwJIgJsALNGTPqCiRUCe5Mdtz5zVwZI96h8lmlCq+6NOpMYW8jiMhYIW987B7
	 p2yAVoFCsjBQ0xivWQClP+6uAa9bhciCAchHsV17RVEyEFY7PLJjzrdN8+mExksNHPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796597415;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=OiVz5EGOWk+KZR4NEm+kJ/s6kCns/MwpV/O5nbdLL8I=;
	b=Hv9YiBiMrrBAV9ryLGeo/f1p3X5O1j33900gaGFVYh7bSNB65woYo6tflnLfdDgMDVsg
	 oiDAXU/9KbjKYpWoThUgH9YWJq5zTgZtupAseCnwelgnR6ajBg/YSqsI2qMP2tOVphSqr
	 7iFU4rM54tUbs8jjHima73hOwMlFtbaOnOcWsenTt/0VI+JcrJZMQGFN1BipmBY4EJa1T
	 eKmBpGG6oGNY0qPoPudVd4FHmlZQB6Vu+EHeNFnebuwVZcmHT7AWR+wHC3jpckyzlRcan
	 fjoYy5IoVnYs3UaEHeItTeKXDWnty24U1jeNGnp10QYfjKW3GfeAcf0TJnSTjjLGsLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FFf7gzJv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B45B606A31F
	for <ntfs@lists.linux.dev>; Sun,  6 Dec 2026 22:50:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FFf7gzJv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D2DCB1F0092B;
	Sun,  6 Dec 2026 22:50:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796597415;
	bh=OiVz5EGOWk+KZR4NEm+kJ/s6kCns/MwpV/O5nbdLL8I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FFf7gzJvScHjERGe9xNMq+TcaV1N0Aw1r+Z1g2UhhEpDrtE/SdVVuutaP6cY+FP1w
	 /hlrEjyUIMbiHie3wu9Hij6oGj3jhrAds6lpfUEwGmr4D7LnFrTOBV26PpfZWyuKp+
	 LK6pRXaX2q8V8yD0xJwtiuPliqzoQI9txrHcAKn9SfKt0DQOOCi4kRgUUrV+/gDvtV
	 FcfhYKux6868MgAy39X3Njrhf3E7/OktQ8sKS1zqDRufJyvm0w5HYtqnhjAhZrBuMJ
	 lVg+FnWQaNVY+RQJc13FehQosydV9BJM2bomHEPgJC66cXZNxu1dSPT/+gRfwAxFYd
	 Tr/wwH+VEvMdw==
From: Namjae Jeon <linkinjeon@kernel.org>
To: hyc.lee@gmail.com
Cc: liubaolin12138@163.com,
	liubaolin@kylinos.cn,
	ntfs@lists.linux.dev,
	Namjae Jeon <linkinjeon@kernel.org>,
	kernel test robot <lkp@intel.com>
Subject: [PATCH 2/2] ntfs: fix truncation of flag masks in ntfs_new_attr_flags()
Date: Mon,  7 Dec 2026 07:50:07 +0900
Message-Id: <20261206225007.21604-2-linkinjeon@kernel.org>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261206225007.21604-1-linkinjeon@kernel.org>
References: <20261206225007.21604-1-linkinjeon@kernel.org>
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

In ntfs_new_attr_flags(), ~ATTR_IS_SPARSE promotes the flag to int and
produces 0xffff7fff on little-endian builds. Sparse warns that the mask
is truncated to 0x7fff when applied to the 16-bit attribute flags.

XOR the sparse and compressed flags with cpu_to_le16(U16_MAX) to form
clear masks that fit in 16 bits and preserve the other attribute bits.

Fixes: fc053f05ca28 ("ntfs: add reparse and ea operations")
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261205142120.HZZ7Krp9-lkp@intel.com/
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
---
 fs/ntfs/ea.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/ntfs/ea.c b/fs/ntfs/ea.c
index 08a053be3e30..64c9f81b7c11 100644
--- a/fs/ntfs/ea.c
+++ b/fs/ntfs/ea.c
@@ -704,12 +704,12 @@ static int ntfs_new_attr_flags(struct ntfs_inode *ni, __le32 fattr)
 	if (fattr & FILE_ATTR_SPARSE_FILE)
 		new_aflags |= ATTR_IS_SPARSE;
 	else
-		new_aflags &= ~ATTR_IS_SPARSE;
+		new_aflags &= cpu_to_le16(U16_MAX) ^ ATTR_IS_SPARSE;
 
 	if (fattr & FILE_ATTR_COMPRESSED)
 		new_aflags |= ATTR_IS_COMPRESSED;
 	else
-		new_aflags &= ~ATTR_IS_COMPRESSED;
+		new_aflags &= cpu_to_le16(U16_MAX) ^ ATTR_IS_COMPRESSED;
 
 	if (new_aflags == a->flags) {
 		err = 0;
-- 
2.25.1

