Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751975;
	b=M567qzm0NmJ4S4w0eRkQEGS71i8McpgoyV61yMoDnilHRDyIK0m88bS9l731HMGVN9wj
	 opZa7P/vIin+VlFfpcQZ+E3R8QZpV4YzvCVdJs7JanIPPWriIuPVDEYVsNG5CHY6bbcDd
	 7YqmriYy08FNCNLt0GQG+TfA1eDcSGAW5cJMLgD97GeqUx8owadRGhQAwRhml9W1ckZKo
	 8uulngB7rMQXYOtuPjHoAOOCJhuuwA71Vhe3nAM3/7aP+dZC2dPiwy8rRz/rhCkoQDHsH
	 PbJaaNMoxCnrzC3iklGnrQYUsyXWMTG+ddS3kunVxloK6TwdVZnXzaFdUSuHHJWsuKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751975;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OqL5hHi6hLVGFT6Aacr7KUBhC39/yvl2ReiuHuJJAwE=;
	b=llyVvyWQmXRYf0Lf0wvXAKg89Q/uDFcXblqSM6to8LuzdDO9K8PGVfjTYX0BbN2CktPp
	 s2n2JAJEUHKuKF5aSnQeE3crAjLeQOn+3rrnPJ/rSpKl34Vqy+QmaKWI+juTi8MtrIzhu
	 PjLMqip9CYUNTjwGHe68h9LPB+qbq97cTWCGYfVaQStVC+mTCh9kagRuyRXyeesnQtDn2
	 xrHhXrgDdO0raIaERj71y/azfQ1MzfHUa4KOL9y70vQspi+QQavnhDbD+/rmbbIN9lRs1
	 eKZVXdRXoeEdgdojq98wbIw/4U3b9OGtehvH9NM41UYAkJ5JDFmM+7i104dYgAOoKqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GJIpa5JH;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0249E60A2630
	for <ntfs@lists.linux.dev>; Tue,  8 Dec 2026 17:46:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0249E60A2630
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GJIpa5JH
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso70496f8f.3
        for <ntfs@lists.linux.dev>; Tue, 08 Dec 2026 09:46:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796751973; x=1797356773; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OqL5hHi6hLVGFT6Aacr7KUBhC39/yvl2ReiuHuJJAwE=;
        b=GJIpa5JHmIEaHs/A2SiXdLcsVstgvbm5SIubGu28LwynTb6wfmcPehXiWvnY/zVX8I
         LZDrLLeqeekxdPoWAX77bHAPo25cVE29R2VbOn8p2JTt6iFrZ4ujblB599c3ygSXdp2a
         HTOCvbsBdlOt4frdPyr9krCC85gl9Bk6/b5QuQTpaFQ91wxwxEPkG2ZJOyAqcrBednlU
         8KCM1Gvib+kG3jwq7KbazbKMsxVw2ApJz7LXHpGHEy4GnoSrjCuHHhq5t46k8YNdnBbw
         s7c37XR8ShT5+1QcQQ+8xQI+rcKPRX8Cqt3X5xUbFbRvomfdiTse1b6tEItp7Ja28hl6
         DHqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751973; x=1797356773;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OqL5hHi6hLVGFT6Aacr7KUBhC39/yvl2ReiuHuJJAwE=;
        b=o4/FZKq+6Ix+TiN0feNQI1C0oHMTkanGWmH699D0JwESToe/QJ87b2nB822yF0+HW7
         yOvD0iGAsmHVKCQyxhDt0BwgT/Wq7o9sA3hmc3QL5B/xRVwTMpbSVABdKFOhv5lDvAA+
         4xPcR9T5SMMMMHqe2+5d6Tiza6nrSwla9b0GxKCsOfiwX/wvhoji9Vx47LEHjDluWBJN
         8mLTZdV/0b5N+bR0lhoK9DUenv5sb+YyMi4cn3dPecCLz8u4MVpQhm0YAjXNpdnjfiSH
         aeTXCiFyjWa7gBX3JosSTxjVsMqLDV+TmQQVhpa8vgRy75/j/b1PZTGmaPtZkR18xpg1
         fl3w==
X-Forwarded-Encrypted: i=1; AL+hErH/8LTjvah19dVlyJ2eNOXWLZrAifLgFBy0a5IwX8cnhaZMsoLqi9GXilGMzvM0Hl8W+d/x@lists.linux.dev
X-Gm-Message-State: AB4q+uF6Mlg/mOtwMku/c0Ne26g1suFSMy/W+n/fLf1OCOSLRFJWvDmB
	XsrIcXdv6lPJcRwtzzP1M/mdxslUXDWxGhCk1SpG96tnbI8aV2dE3Kug
X-Gm-Gg: AZFdTZeZi+sX8TQvcPyZi0NBVL2m085Z0r7rZAecBEEmtTZJTf5ASWNVMzmpTsmAFIS
	DOvuPovT4x4mZJXFpMrJ9+xNKLvWMQBD3KVfl788jtsVSkmVEO/Xe7qaTg31hcjmTjnZyF9qxZa
	psGliX19YTpc3p56O+3X96Fn+XnUV1swLWLlknrvQuHsiUdE48n8qdVXnFEvHsUh4nUVAxOv7Cs
	JovAGJv2BcmkbtDlJalG8pn0iTsXhETOBQVcbAQVK6w+2RjZ/A1nlK6J/bWigStDizQMzqNR7Ic
	JiKhOoEzkSb0A8Mkg12KmsypdxrrR/Y7KXsUmgmiEwtKNwSOK+f0OF2rvT04lWKsVsNc05mEITF
	aIFSe+8VX+wPX5AMJZchBq/Y4U6pjVNTg8sn+5zCZ8HyMcOt72u1B/53BuvisJRZaLYrqqOH+Nl
	Isifzn1sjwNXGtYpXTwuAkvC/F3V08b/wkTNNtsf5uEJINYxptnyiAybieJqPZSxihB6g3pB3dY
	mqbZoFRaxTS/aYmL/swpk+e0qaUS2R58xZExmOh+e/YTgBxkgQly2FyQaGDCbi3q8wNTg6+TFok
	chVnM3fVkWdq7RUSw+fGPCqG8GoO/MMCNNBcIT/g1kc36g==
X-Received: by 2002:a05:6000:290c:b0:4aa:874c:a1c7 with SMTP id ffacd0b85a97d-4e04aa15cafmr105722f8f.43.1796751973383;
        Tue, 08 Dec 2026 09:46:13 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029c80c54sm462977f8f.46.2026.12.08.09.46.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:46:13 -0800 (PST)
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
Subject: [PATCH v7 03/12] fs: switch fileattr_set_prepare() to xflags and refactor projid check
Date: Tue,  8 Dec 2026 18:45:48 +0100
Message-ID: <20261208174557.468649-4-koray.fra@gmail.com>
X-Mailer: git-send-email 2.56.1.dirty
In-Reply-To: <20261208174557.468649-1-koray.fra@gmail.com>
References: <20261208174557.468649-1-koray.fra@gmail.com>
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

