Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827211;
	b=WKb9Ee/BFQL+R/SORGZqA6VoHjx73Q/Mx/HesUpk7FgHlrv2zALpYqgLlj7kB5Y9m8JK
	 aUwaMrP1lQ9YFyB/ZJSv/quv7198Qy2uDfV/ZIFfZA0nAsLvgrHS2iBpr5mFFcmzP7+tm
	 1akyHrdE3PxYTN/zuMnttrTqyIQjzAU5XDWlUNLlBFudXzAyKuq2pHbORnhu2wye2IypG
	 U+I1ggSsUmativpq1zjxKuoxExHoFYiEr+JroVogbPAWLG0BC2nJH9O1iiS6A0bMj0DIL
	 sm71M3tbyxa8BjqqRmTYd98RdH8JdzqfkyIT+NeRWlDBbC10y3663DXNU16GzLhAAXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827211;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GLeMZIEDfwG4y1ZpRYkp3N1CgE6VdB2stsb/JaCoCwM=;
	b=RG5La1pDC2elOm0RVl/fKRr/XsIY8FQDq3eNZMsFrvcQAJj1wp7w6qCui/kU8HT0v+R9
	 pTFe0fTktMnWdnwWJkl/D4rcGDBDSP0FyriHfg5/WnlEwaEIFGREllfQ0BA6W9MnKpCFj
	 4BJ2fqcT4Y/pHeD7oXRfJDv/h70U8AOm1+jfkA2n+KHrTHNAL9O34STGkuOio/Ir1O+iG
	 PLkoghb7QayK7TzFv4KiMoWzMzyElVnOrahl330OYXak9XsVmoUGIhhpwdYsGSIoSqCX/
	 QbFTEXNjKsdrKjtFNb51ZaVf7M/WbWVyeeNk8PRozCt/Udw1NvfMtFhGJzposmWttGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="p/IXwt+3";
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1807160A3812
	for <ntfs@lists.linux.dev>; Wed,  9 Dec 2026 14:40:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1807160A3812
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p/IXwt+3
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-491971ac844so866044f8f.2
        for <ntfs@lists.linux.dev>; Wed, 09 Dec 2026 06:40:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796827209; x=1797432009; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GLeMZIEDfwG4y1ZpRYkp3N1CgE6VdB2stsb/JaCoCwM=;
        b=p/IXwt+3gcuWTyMdHHjDlpXcwQygrkKMpzK4aGmLMSFSHMEWOEEk9TMyl8WpYKPz5E
         zcMu2VA+QNFrQgriV3TGHQfOhp4PEHzY1PtxBfz0GdMpzMWTloxVJQd+Rv8P3tvoheKa
         JP8lwwWimExz0fBKGyDllTwpNtWidauXq7IGh6p37cedeX6NOQPcHh14wvsLWeYcyPie
         doLvXGoQzb4nKtJolcfTHsG2y3566Gzkd39YaVVsKeojj8GExfi+89p4nlpNjLm2yhxR
         wjt+XD6/6tOEHhGeYuqv79qTrzcIiQOAjJ/VhnAq7RC8tzjtMZwJUEwSpqvtsDBSw//M
         vMTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827209; x=1797432009;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GLeMZIEDfwG4y1ZpRYkp3N1CgE6VdB2stsb/JaCoCwM=;
        b=HL9WIvWr4awS8GSQTsefnWoyqc8VsZUtmPySe6+PIJSvDOqslUTlcUH9L9NB8fkkWp
         vqTH2LOI8Sbc7KtJq1nYT8vk3oud+54eZ4rYIfTx7Hea1SnF3yQNI1M/0JUriGKQEqLh
         2ZuzALvmG4zlnZERd8Hf4fnzTk++XcIR9jr6n75qSSqOi3m+lcsbBfJnDxq5FLtYWCFv
         UL2YnfJJs6MDyj60rNmdxZS577WmE4tkCpeBW2KgefZ7dGI39J3JzSrFayiF3CSy/acr
         mh4Omghrxrd1fLvMwO92Qm3bzJkrXO2hbm3WCe0Nwt4HMgm7BRBxfsB4Z0aiSSVdHtak
         2Blg==
X-Forwarded-Encrypted: i=1; AL+hErFal/UGpohUjXd7Qpii1v//QSq9DgFe7bxSJB5a7DsNA4d8lKAYiZip8Q6vDRVZAUSFU+Vq@lists.linux.dev
X-Gm-Message-State: AB4q+uGptbD4vXqk6R8WZNeTHWoIlUKqf37HT3/tvEeSuoDQ742Lrrxo
	6hegpxIQm4z2Db3+nRHLc3CwD3H5k5bV7HxtVWyqkMMj12vzj2Y9EBtJ
X-Gm-Gg: AZFdTZcMwUspxODVPXXp/3GndQJpTyR2bpCXrsSC9T547fcGQKfYI7vqJz7hVNGTCXS
	1DbjfYSu1sLw3VWDqV+zQPbhG4jH0H4hd7ayP+xYu6FHVykAWX7xAGtGHfyzqqIkjtiAugEcNQX
	PwKdNGoag87r4iUcnfuJSv03FXptwFBUE72MVL3Df/Q/8EP3rlOesEFOcca/i+wRk004vKbKp7k
	YGd0RAIHR1nGJgOmfk6vp0m+qhCOUWGg48C1+aht2X3GMopLNaaEreli7g4LjM9iqqH6rOkX5is
	4xkhDOFD5RlNCLHfW2lD7n1+fNs08yNIYXKJrwxANXJkDDfU6u1rQxZBoanJQKqFh/yL+TGmFsy
	iX25mBuepKcml9+OJhG9ZVQrzUrGJmG+79LVlReouh0VmHFFjNGPQ84bWqyNCYLDxbe2RCbNY4r
	fvtVRxFwIIq93mrr/qGMEqrLt6SRYIYkD4bSUHLSbgevXhXjjuL9t9650lcSJM+qmgkCUFVCpAe
	AO1cvrBb2tPlKynbKphXuo4ZCK9SnWEYG7yAlzVjV9WADn47ymtTlJy+9FDsjySzhkBtGvya+dw
	Kx+9nBjqxSo1WNzjE8rRLT8t
X-Received: by 2002:a5d:5d0f:0:b0:48f:db47:6ebf with SMTP id ffacd0b85a97d-4e04940beb8mr5213310f8f.38.1796827209213;
        Wed, 09 Dec 2026 06:40:09 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be57c3sm6256065f8f.20.2026.12.09.06.40.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:40:08 -0800 (PST)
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
Subject: [PATCH v8 04/12] fs: factor out fileattr_set_preserve()
Date: Wed,  9 Dec 2026 15:39:43 +0100
Message-ID: <20261209143951.211723-5-koray.fra@gmail.com>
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

Move old flags preservation from vfs_fileattr_set() to a dedicated
helper in preparation for the addition of masks to the fileattr API.

Reviewed-by: Amir Goldstein <amir73il@gmail.com>
Signed-off-by: koraynilay <koray.fra@gmail.com>
---
v6 changes:
- move size macros move to the UAPI masks patch and update subject;
- add explanatory comment above fileattr_set_preserve().

 fs/file_attr.c | 31 ++++++++++++++++++++++---------
 1 file changed, 22 insertions(+), 9 deletions(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index a9a9b1c0f1de..f814aed6668b 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -175,6 +175,27 @@ static int copy_fsxattr_from_user(struct file_kattr *fa,
 	return 0;
 }
 
+/*
+ * Preserve flag bits/xflags values already present on the inode that can't be
+ * set by each ioctl, thus they wouldn't be preserved during each ioctl's RMW
+ * cycle.
+ */
+static void fileattr_set_preserve(struct file_kattr *fa,
+				  const struct file_kattr *old_ma)
+{
+	if (fa->flags_valid) {
+		/* FS_IOC_SETFLAGS */
+		fa->fsx_xflags |= old_ma->fsx_xflags & ~FSX_COMMON;
+		fa->fsx_extsize = old_ma->fsx_extsize;
+		fa->fsx_nextents = old_ma->fsx_nextents;
+		fa->fsx_projid = old_ma->fsx_projid;
+		fa->fsx_cowextsize = old_ma->fsx_cowextsize;
+	} else {
+		/* FS_IOC_FSSETXATTR or file_setattr */
+		fa->flags |= old_ma->flags & ~FS_COMMON_FL;
+	}
+}
+
 /*
  * Generic function to check FS_IOC_FSSETXATTR/FS_IOC_SETFLAGS values and reject
  * any invalid configurations.
@@ -290,15 +311,7 @@ int vfs_fileattr_set(const struct mnt_idmap *idmap, struct dentry *dentry,
 		goto out;
 
 	/* initialize missing bits from old_ma */
-	if (fa->flags_valid) {
-		fa->fsx_xflags |= old_ma.fsx_xflags & ~FSX_COMMON;
-		fa->fsx_extsize = old_ma.fsx_extsize;
-		fa->fsx_nextents = old_ma.fsx_nextents;
-		fa->fsx_projid = old_ma.fsx_projid;
-		fa->fsx_cowextsize = old_ma.fsx_cowextsize;
-	} else {
-		fa->flags |= old_ma.flags & ~FS_COMMON_FL;
-	}
+	fileattr_set_preserve(fa, &old_ma);
 
 	err = fileattr_set_prepare(inode, &old_ma, fa);
 	if (err)
-- 
2.56.1.dirty

