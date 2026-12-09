Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827210;
	b=wS5eJP5cQDwNAa831W2pmJfr8nU8xma95/RPLSgP8KpFQd5/xjz6ol3yH3fB2oLnvmiZ
	 Q8dB1TuKztADnNbdcWqniJhFmbbBaVFB/11CXDyO6yY1nji/jmPbA7J4aQ63MtpB+bEvN
	 rtX+mRKWlNQZyUrrkCDrPGU0g3vn/Tg35v176PA3xD/PReyf4eG/nqQIiJkp4e1h1b/ry
	 5aaRBr/rQHMLVyCd6h8LsVI2Cebm361GFkr5Pe/XLJJk/XcYOje0Ix8Vb1iApzBaooFcT
	 xSn4eJXoIQ7RK3qu/wz6hDICvS1sW87ZC2uhbBpEIU2bogaKTlAsspEZNX2E3RBnASg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827210;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OqL5hHi6hLVGFT6Aacr7KUBhC39/yvl2ReiuHuJJAwE=;
	b=0CQaVeAm3p7Jxe8oom//Vl9zerWTaU+5ohW393U3eWLZR5wGIHuQUEiwpQ/P0l0lJLoo
	 /8u5zDwVIr5xq8bEs+m6zSg4Ixr/luFq2ghwcxF0ZGc4SzghCrF4FbrR9V6R6tP46Y2kk
	 BzSFm+feN/I30g6b5Dy0pqVACsauOWlHGr2EGVdw/KnwdCx9qr+/4XzP8P/PTpYhXfqZ9
	 b7HghdjbyqKsAb+DGi+3bdwg6kbsRxC7VR53/7sa92UJmvGKkERdZdV/2k/vV8k/ALKNH
	 oXSrCwBgGsIhZ5uk6HZL3wYRwullguaG5gxwKR2FzSy36ltlwDs7qpY+TK5Kl6EfwEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IQ7tNUj8;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1DB860A2630
	for <ntfs@lists.linux.dev>; Wed,  9 Dec 2026 14:40:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1DB860A2630
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IQ7tNUj8
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso578613f8f.0
        for <ntfs@lists.linux.dev>; Wed, 09 Dec 2026 06:40:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796827208; x=1797432008; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OqL5hHi6hLVGFT6Aacr7KUBhC39/yvl2ReiuHuJJAwE=;
        b=IQ7tNUj8NCr2oBensN4kKADF3Q5L3/ASdb58VR/Uv4Ph0fH8/iOML82xEi9hTAx9A3
         qidH1wFE/eZ/rFrg9RY6ESuiRB13SGU9q69B8J8NuJm+SwIIPkXgtc1yP1qOyepmTQ4A
         v+ykhnF+gM2p8NbyyOAxFnnycp1IYE2w2WkXYh5UGXwgqr/+nEZUTiy8wHKNKLUZFx2C
         WfS4wHU8B8oaWXBM1Wf3aO02793c2Pfib+9VSHkgc81TKqBt8A/xoAKUHUQme6uddA+/
         rbi8GNdLkRxNO7M63qPOzx6uz3rLws7CKv1pPvgGwnZaZIuQ/3Yr+fG2wSQaJpxFtxXR
         cO5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827208; x=1797432008;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OqL5hHi6hLVGFT6Aacr7KUBhC39/yvl2ReiuHuJJAwE=;
        b=u3XZoppi3JgQwNzLdf2mUgPh/wNW2bAf6+77QCdcO6lNtgBmpQ9AZpf9ypCRUcyMM4
         rsmIdhQhhwfw3UCzXbI1CkjygQ15woLLVFI1yU4K/RnXSvNfxZL2CgoxUPCxJ5++dJyA
         CquvL55oQjtwPZwCKkfO2W+A1To5uGYdlSaZzk6OxsIqouv8ffm//kofU8iw4oPv7Lfu
         GFdli9aBAc4YVP18fvqrHmo9i/hNxEf7D5aouq2CRadUGHHAUSsGOcxMx2nY1IhAGPge
         W6c68m7Xd+ZtS8lb9cS8UuIsdw6N+RnflKrIjjG4wz5LyM3UIfU8pGl3T6lzUiqZLzqm
         HfHA==
X-Forwarded-Encrypted: i=1; AL+hErGrYHg0tKqB7SNV31jDYIcU19gkBYSc6/hy/H8ht9HpN+x6IegJqNhbX2tITocwAZN4hlL2@lists.linux.dev
X-Gm-Message-State: AB4q+uHto5HlM6eoOO8YGGMUMOqrBCQKYgWaH+yWpUJf8zttTsjBlziP
	rgG/6mWnD28zFZ/YEO5jW3Y5IMalA2uPdMnA4Rjvnr39iKq70D2p/+dP
X-Gm-Gg: AZFdTZeTjjjetBixfZzG/hMP5MX1RTIFWs6xVBKMsfC24aGUSRIzNf1jbt/Z+4tpQff
	Prv3f31mtZHvXltbt+mNi2/RmB4rdTejn0DHu+4SbOBmwOQDJF6uSj+KWgwIeDnWHKjhMPtNGo6
	qpU983SOUZem/js0yXShEG2JTygvDd1V/wmTWayAFZgOz5pOX1Gw8P1SJ6Y9eReuLaRm1a8CfRs
	gVDqIR0Vs+cdqAaliOmv6SJHdpl0PIF7UWcv+jI80KsU8HQOzrw4LkQzwLErVgMD5AS4BsipQ07
	1evbfcOTzENSaEuNl4+/jgVTYkz2g2IZBFV9I+LUbw6/wmqUrSXnCiq68HmBH0Zun52H2pdZ/FF
	8NT6rPr+cNvJ7EwHmMviqsLnUvYiDhGuieczQWaIyDdw0avh0Bu814JLg5qac1atqc5TS1mSvcw
	E0re6BVqRv0dBTzEiE1MckKJRfHCkYTO7EzQk8Yx3bJFCIdhgTRAUQaUEF4XWUeBoN0SIwfzoZ2
	Ur3cSOhC2Yf1oiQAwo+K+eGtkZ+kRq3tkGV2Ynrhr5giyNP2btGJ21aWoisfM2VEn5QLJiJUn8B
	/1lsUrsRgShRyAwUVBi0NS+2
X-Received: by 2002:a5d:4691:0:b0:4a7:557:fcc with SMTP id ffacd0b85a97d-4e049ac0207mr4887820f8f.53.1796827207557;
        Wed, 09 Dec 2026 06:40:07 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be57c3sm6256065f8f.20.2026.12.09.06.40.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:40:07 -0800 (PST)
From: koraynilay <koray.fra@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	Paulo Alcantara <pc@manguebit.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Amir Goldstein <amir73il@gmail.com>,
	Miklos Szeredi <miklos@szeredi.hu>
Cc: Eric Biggers <ebiggers@kernel.org>,
	"Theodore Y . Ts'o" <tytso@mit.edu>,
	Jaegeuk Kim <jaegeuk@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Alexander Aring <alex.aring@gmail.com>,
	"Darrick J . Wong" <djwong@kernel.org>,
	Andrey Albershteyn <aalbersh@kernel.org>,
	=?UTF-8?q?Pali=20Roh=C3=A1r?= <pali@kernel.org>,
	Lauri Gates <lauri.gates@gmail.com>,
	Christoph Hellwig <hch@infradead.org>,
	Dave Chinner <dgc@kernel.org>,
	linux-btrfs@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	ntfs@lists.linux.dev,
	linux-nfs@vger.kernel.org,
	linux-api@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-unionfs@vger.kernel.org,
	linux-cifs@vger.kernel.org,
	koraynilay <koray.fra@gmail.com>
Subject: [PATCH v8 03/12] fs: switch fileattr_set_prepare() to xflags and refactor projid check
Date: Wed,  9 Dec 2026 15:39:42 +0100
Message-ID: <20261209143951.211723-4-koray.fra@gmail.com>
X-Mailer: git-send-email 2.56.1.dirty
In-Reply-To: <20261209143951.211723-1-koray.fra@gmail.com>
References: <20261209143951.211723-1-koray.fra@gmail.com>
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

In preparation for the addition of masks to the fileattr API, switch
fileattr_set_prepare() checks from using FS_*_FL flags to FS_XFLAG_*
xflags and refactor project ID value check to be cleaner.

Reviewed-by: Amir Goldstein <amir73il@gmail.com>
Signed-off-by: koraynilay <koray.fra@gmail.com>
---
v6 changes:
- reorder before fileattr_set_preserve() patch;
- restore fscrypt_prepare_setflags() flags usage and add TODO comment;
- move xflags_to_flags() addition to the VFS masks patch.

 fs/file_attr.c | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index cc1621d3b710..a9a9b1c0f1de 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -185,16 +185,18 @@ static int fileattr_set_prepare(struct inode *inode,
 			      const struct file_kattr *old_ma,
 			      struct file_kattr *fa)
 {
+	u32 changed = (fa->fsx_xflags ^ old_ma->fsx_xflags) & FSX_FSXATTR_MASK;
 	int err;
 
 	/*
 	 * The IMMUTABLE and APPEND_ONLY flags can only be changed by
 	 * the relevant capability.
 	 */
-	if ((fa->flags ^ old_ma->flags) & (FS_APPEND_FL | FS_IMMUTABLE_FL) &&
+	if (changed & (FS_XFLAG_APPEND | FS_XFLAG_IMMUTABLE) &&
 	    !capable(CAP_LINUX_IMMUTABLE))
 		return -EPERM;
 
+	/* TODO: change this function and its signature to xflags */
 	err = fscrypt_prepare_setflags(inode, old_ma->flags, fa->flags);
 	if (err)
 		return err;
@@ -204,21 +206,20 @@ static int fileattr_set_prepare(struct inode *inode,
 	 * namespace. Enforce that restriction only if we are trying to change
 	 * the quota ID state. Everything else is allowed in user namespaces.
 	 */
-	if (current_user_ns() != &init_user_ns) {
-		if (old_ma->fsx_projid != fa->fsx_projid)
+	if (old_ma->fsx_projid != fa->fsx_projid) {
+		/* Caller is not allowed to change the project ID. */
+		if (current_user_ns() != &init_user_ns)
 			return -EINVAL;
-		if ((old_ma->fsx_xflags ^ fa->fsx_xflags) &
-				FS_XFLAG_PROJINHERIT)
-			return -EINVAL;
-	} else {
 		/*
 		 * Caller is allowed to change the project ID. If it is being
 		 * changed, make sure that the new value is valid.
 		 */
-		if (old_ma->fsx_projid != fa->fsx_projid &&
-		    !projid_valid(make_kprojid(&init_user_ns, fa->fsx_projid)))
+		if (!projid_valid(make_kprojid(&init_user_ns, fa->fsx_projid)))
 			return -EINVAL;
 	}
+	if ((changed & FS_XFLAG_PROJINHERIT) &&
+	    current_user_ns() != &init_user_ns)
+		return -EINVAL;
 
 	/* Check extent size hints. */
 	if ((fa->fsx_xflags & FS_XFLAG_EXTSIZE) && !S_ISREG(inode->i_mode))
-- 
2.56.1.dirty

