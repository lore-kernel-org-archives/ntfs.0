Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796687549;
	b=e/4OLoCyZYwdqnLqut0Yn5OtejSHDZ7QTZHXmA7UzRtuvNRfc2KWkDO9oBI8Fdb0KdFI
	 cC7nff2wUgc/ANx3vLf37xlGE7BZSyNRnwwGf2EsfiW7/7qKoKBghphri7xJ9OVCh1EU1
	 cihMSpNkp4vUVWaDRaT31e+PlBEMsaW0cZjv38aAK9DHJJrN/xHC3q2g3ntaQfAFTbMIl
	 PV/yMGOLL6SFS06r977SQ93C/SsGTOa2V/c/Le+DlRlrNdMM2ZARwEk4OCi0YU+tm7qyJ
	 ESkaVxg3QgKued8e5TKsGh24jfhhzeugR0HO7LSw+3FTfY0hmrgYkpyUHBkaKboY+Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796687549;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GLeMZIEDfwG4y1ZpRYkp3N1CgE6VdB2stsb/JaCoCwM=;
	b=OFMzBNw7wBFE5CUsEb4vSDcvJNBjt5jCvNyXH23Nh6LmKycCZcyMngYlZjE4R8sjN7an
	 PprFro5k7BXRhCRX/DTZxah4xzRksrssINn/T2obzE3rheqjOG1+69S5VchzTNO9XWAk+
	 /eDtzZ1yEykUEW7RnK5Gef7A0LpnDJVubrXINxao/S0stcVNDDHqAggU7oU+ynUhsDint
	 sx7WUrVus6g4j3pMV9eeoyoi3xVIuh7BZdUD0uG4HPjWCgHf78eAJiGLA5UFwn2j3t3Xv
	 i2+FsztR90r7kbH64dxT8lx50JWLtfO2rDx9Ez0rr10K84Otxs5e2bUFNV+CEXxDrKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pcoQmEmm;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3394960A2613
	for <ntfs@lists.linux.dev>; Mon,  7 Dec 2026 23:52:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3394960A2613
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pcoQmEmm
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-49412eb1474so2194662f8f.3
        for <ntfs@lists.linux.dev>; Mon, 07 Dec 2026 15:52:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796687547; x=1797292347; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GLeMZIEDfwG4y1ZpRYkp3N1CgE6VdB2stsb/JaCoCwM=;
        b=pcoQmEmmr2CkJRPx12Bzv25Im/YZ7eDWJBEq8WS0Y2Vl2lwZNGoahJ08O00ED9JXYT
         tP+FSWCwePhjxZTzZxSvRlCnUQpjTol0I3FEJrFD4zcItjryyWXRpVvYgxf4CRK9Z4So
         pCX5HPmjVznIxaAAQKRJfJmwb+S+gPgDm0B8y25nbAv7D8DXNSdLzRWcoEFrybWygV2d
         P1AxFfNu+9BezCI52VLreqAC5Iyc/Dl5TeAWeSJ8OBAXygz2ZXV1w2SccyedcikiLgfo
         re85a14wNwhFj6k4DjRnY6goQFEAmJbovyPPTfayGuCEviRTa5S4zGt4fmmUg1afneaT
         SXPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796687547; x=1797292347;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GLeMZIEDfwG4y1ZpRYkp3N1CgE6VdB2stsb/JaCoCwM=;
        b=eoob5kMjxAAcCB0lp+LP98SrXHlPWLPJQlhenLYapOsOyaSKmAnC6+GUwo7Ee4bM/o
         m3IrXgdpOwwbu2OLKvF5NAOXIGlygAy6ud3Jv1IwQySWybI5Ok8IRv/abjykUegK6EpP
         mdRoKwjUtQHNhPeygdWvp74K/WDQlVuDeiCO4Oz1pJbnFf1SLQvtnbxFjvJQgZV+MbEV
         IuFQez54iedGoA2ecZaHjGdLE5f+hN50fOVWL/ZArx+dIZ4nhmgxxiuhL92+ce5dffuU
         vK/OdxruOmZJnEAbQLbecGIpIkcu+qV9SYBLJYQ5CIckmALVX8slCERCDFsTXZyDP6DC
         sLrQ==
X-Forwarded-Encrypted: i=1; AL+hErEkd+cOTFntq5xQmCWp3oYlPv/o9xFOnmK9DOu2ObvAnfC4DDiL+9zZ+qt81tDZUP/I1woc@lists.linux.dev
X-Gm-Message-State: AB4q+uH88uvmOSipVBLRGI38+OpoKxgL8qPMrZwtcRr7NbcMHvSgrVtf
	6IVOSZc0Urn1iM3LsGvvwvqNy+Wd7vFokst6TYCSo/dS6DXgHXvSQDgM
X-Gm-Gg: AZFdTZeIPIorozrMZq8C0ODZ8ipisDgstxYfWo34HgAOdW2eBXLh/9br818r0sltOXk
	2/DHQymI+2ZfIbC1N42/IWXd/U55bCJsZbgBw1eIL0kzfeNDjOLD0I9LjAqPNO4CLHPCJxBk/Ie
	/b6oyHvqM0icJDvIXlxsjKAn4CJRxzRijKo8hh7dopKxqm0FrAkCjZspTmESLdkQlRzvma7zs8f
	aFjVmB79pUZx8uMij8MIdzAqDU5TdoQ/IhLYsi4tpeF26xwAn328PhVWWwvxMOTQJvGaklEdWDc
	YB1R183A6GKNeBxchr/uYwU7KTkrgTQCzw0yaJ5E8MbsStcbL43MrciTO21tUIATLzhUyG9IedL
	+k6B5FocE4FxmpEX52IFSxH1gRMxobxGF/p3Gdnq06y9KCpH9Yc+ApRwkp1BDzUc6lRn2xpAwxu
	CMxsb5799o6w7GD2aV/fEwQvqjrQQzdYt1AeRYBlVbOEg7UcKTSyzILfdfEmT8BbHGSlkpWjHTY
	s1di7JLG+wr+svChLtS3ZtbYYtUh/Os/JIfZFuiPhcTi6KgJcfD1qyKExuhgEiePN8gpJSLF9tS
	90uJ1V7mRYiAZub7VWZoAoUh
X-Received: by 2002:a05:6000:455a:b0:4c8:802e:4300 with SMTP id ffacd0b85a97d-4d1eab661fdmr16544403f8f.33.1796687547583;
        Mon, 07 Dec 2026 15:52:27 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm34475722f8f.9.2026.12.07.15.52.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 15:52:27 -0800 (PST)
From: koraynilay <koray.fra@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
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
	koraynilay <koray.fra@gmail.com>
Subject: [PATCH v6 04/12] fs: factor out fileattr_set_preserve()
Date: Tue,  8 Dec 2026 00:51:57 +0100
Message-ID: <20261207235205.2180813-5-koray.fra@gmail.com>
X-Mailer: git-send-email 2.56.1.dirty
In-Reply-To: <20261207235205.2180813-1-koray.fra@gmail.com>
References: <20261207235205.2180813-1-koray.fra@gmail.com>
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

