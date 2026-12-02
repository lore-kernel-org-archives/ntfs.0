Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796248485;
	b=u7c882KYcGFgaHVMHrq4dMuc0+lNRAwSPh1kaB7ZUMlh0UcB+Lgm80jnbkLCSrubHurc
	 Kj3empQ18kZRTsP1a+08BWM1NkvXEKz9NxAPNTW7kNcKUOQACjIXQ3IY/v3/5jxZKULaC
	 SAK4D49i3ifZl+kdkPEtK39pyyurzOdVcwyDQ8eqb2uKvq1xJm9IdA5w6SrAu9E4yt+/I
	 hMd63W1cY8SDHr822UPxku4irBoHNFtGyPSsXFu2j53yJ8nol4JlCH/CVGCTl3ohLU3Cn
	 JMih+lyXUuEXs97bayAUTpJPy91CbOQICHjlfzF9P3R6cBsIy97bNSoA9Oskr8/LBzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796248485;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lTjGM8oX8Yax9DAxdQE2clWkcZSx/WgrtTlGxS/ILgI=;
	b=Qt8vjsF0v165B3mUUip+rfvbUbTBSAaEp1RbBSxgCwje7PCM0oFbeOJ02sVdnROZepGM
	 l7IPdZF6ZFYXaM78qv9zkAXMEOgZ6jQ6dbP+bnpimGN8hZm1hVKVyfIJ7pu08GxzU4Y13
	 zPRCjGlBXR2SBp65SuCyhyg/l5KSMOFGGWrFmUyMtlbcdgwkKHMisN5Wx/hcyuUBWtPXK
	 5nrb3QtgZ6Lse4KNSGnIvLA3bIOFWXVEp+KJa804ZPZ2xYDsC0OyLeplCUkE4re0tIu9G
	 jCZmdASCuk8OGNuZJzszMO8vqIKrYzq3LHtKvQYxt5fP+wOS7MDh5b/WF+16hbtDwbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0w9zdHzq;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69F72606A692
	for <ntfs@lists.linux.dev>; Wed,  2 Dec 2026 21:54:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69F72606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0w9zdHzq
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso2949556f8f.0
        for <ntfs@lists.linux.dev>; Wed, 02 Dec 2026 13:54:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796248483; x=1796853283; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lTjGM8oX8Yax9DAxdQE2clWkcZSx/WgrtTlGxS/ILgI=;
        b=0w9zdHzqejtUVfBaNvZAHOE9yv4LqeReRtZZdh8KwvM918IaaYcm9ez4iW0U34xGnh
         GC1xpynjwpdv8zIOLvk5qXGH2LGy29JnN8UQAnrYOxvMOkwz32wQ/+aI8R3geiHTnqyc
         9fFEMOFTh1iXgUbPJVHIdVssSdziVPz7IK9wtFFNytpVWkr5kiGBama4qFSrQzqLF5Be
         b+qOsAYcnVqC39VPlI3TwAZ2vKwxCELdpatAIzNSsgTGKPw3KSWfTnwWr2nZR1E7lJs6
         JM3MxFfrey26tdx+8IU+PFEUEoKx0zJ/yp0+YQAOyw/tpME0NZba6T3w1+UPLrtR4bMT
         4iBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796248483; x=1796853283;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lTjGM8oX8Yax9DAxdQE2clWkcZSx/WgrtTlGxS/ILgI=;
        b=THANu/vi3ICnB9OaikX6hOLKjSSfPbV5orpB1nrng1CpaMPTO9Nzx6SJUmHvz6dULC
         OcmedTKFSC3DMr/Yy5/8iOq3x0xBCrxSU6AnnQ6SdWfCEYxBzujlLJsBtzWFh02WB9IT
         Le20nvWmGzzi1LRF4YzCnQuJNqAaJau+BbRrf+XsvKvp4ZHeGHcAHWyFnhBeQ4b8sT+z
         rWPEnQ1woSrk2QXA3lI+oIIg56NUTvyyflAEBJVcsN8gdUdebQsUdQZSmALQDbrY55E8
         q607417Vx9EczHTEhQ3/85kCvFM6hNEYyNTvfuHDcDuMRgN8A/+A2k5IrDddIfhqHwEt
         7EZw==
X-Forwarded-Encrypted: i=1; AL+hErEYhZyqAseDLLgcCFwP5vLDDybcVMkzEywQoWUUQWss4zXadIkXTox3nric3wYRbsvdRYEP@lists.linux.dev
X-Gm-Message-State: APuU4Z97DwbEC7LXeWbpvOu8p0xFpTYp0dQCErcJ9O4m4G1RTh5x1aJD
	dvzAg/psD6F6T27Z5R1McqE7ADKhPgTDjb07998PHBXHsJIp21mq52R9dHD3jshWGd0=
X-Gm-Gg: AZFdTZe5YTVtQJr7Jyw6XoYrfJ0MDYPo3sHFZNcWUr/Q3LzD3dGUmV8RWp2N8bKsavK
	vVJOmn85B4OOJVXotVvkep5nsQZ3goL5hHy6Mv2jeOUoK9Iq4CuofBX9aFmbxFmTskmL1L/svmT
	AlyJcatE3tGa4g7fpbo/zPrhmHx8YjxDcMwQng8+TDR7IrTDQzdxIIU21skEmSGDk6JD6mqUIzv
	D+AVy2/UL1FiDuqBvrutYSEtDy3Rt7qINK1tmPALknLdLwocHLCGV//kc4UjjadjiHZBLINfrwd
	a9dIaFZP3uRZsPbkH7fyfLl6ygDtNG+S4BfkQkJAEUUY30vEiXO/hBpsh9QV+3mzMBL58XtmgKX
	QdoeEj37mwU4qvc8IXS4pQFPsEGgrkJYxRD7sfwERhl2lTGGlzdzQghdVOWSOCYGEFloH1S8u4N
	AOQQnF8CglZpejf5bdiCs0/Przjc7bkyC2Dy82s9CvyctA+TZLp0TY0GHCgRy3w5BcrprKZLxIN
	2AGtY7h3u40lg7yplqSGBWHNsHEhNIGVVrBSW+ffxwvrK1ZMB78wJ8LhkorgJMAxmDMsCSl5IrN
	PbM0bDi+VtMCHsV3FXlCgkYl
X-Received: by 2002:a05:6000:2f85:b0:4a7:557:fcc with SMTP id ffacd0b85a97d-4abb8ac1227mr71116094f8f.53.1796248482749;
        Wed, 02 Dec 2026 13:54:42 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb42absm78560708f8f.1.2026.12.02.13.54.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:54:42 -0800 (PST)
From: koraynilay <koray.fra@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Eric Biggers <ebiggers@kernel.org>,
	"Theodore Y . Ts'o" <tytso@mit.edu>,
	Jaegeuk Kim <jaegeuk@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>
Cc: Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Alexander Aring <alex.aring@gmail.com>,
	"Darrick J . Wong" <djwong@kernel.org>,
	Andrey Albershteyn <aalbersh@kernel.org>,
	Amir Goldstein <amir73il@gmail.com>,
	Miklos Szeredi <miklos@szeredi.hu>,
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
Subject: [PATCH v4 1/7] fs: use goto out on error in vfs_fileattr_set()
Date: Wed,  2 Dec 2026 22:54:21 +0100
Message-ID: <20261202215427.798262-2-koray.fra@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261202215427.798262-1-koray.fra@gmail.com>
References: <20261202215427.798262-1-koray.fra@gmail.com>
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

Switch from using if (!err) { ... } to the cleaner if (err) goto out;
in the main body of vfs_fileattr_set().

Reviewed-by: Andrey Albershteyn <aalbersh@kernel.org>
Reviewed-by: Amir Goldstein <amir73il@gmail.com>
Signed-off-by: koraynilay <koray.fra@gmail.com>
---
 fs/file_attr.c | 45 +++++++++++++++++++++++----------------------
 1 file changed, 23 insertions(+), 22 deletions(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index 3b249a0a6b36..0f2975c9b7bc 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -285,30 +285,31 @@ int vfs_fileattr_set(const struct mnt_idmap *idmap, struct dentry *dentry,
 
 	inode_lock(inode);
 	err = vfs_fileattr_get(dentry, &old_ma);
-	if (!err) {
-		/* initialize missing bits from old_ma */
-		if (fa->flags_valid) {
-			fa->fsx_xflags |= old_ma.fsx_xflags & ~FS_XFLAG_COMMON;
-			fa->fsx_extsize = old_ma.fsx_extsize;
-			fa->fsx_nextents = old_ma.fsx_nextents;
-			fa->fsx_projid = old_ma.fsx_projid;
-			fa->fsx_cowextsize = old_ma.fsx_cowextsize;
-		} else {
-			fa->flags |= old_ma.flags & ~FS_COMMON_FL;
-		}
-
-		err = fileattr_set_prepare(inode, &old_ma, fa);
-		if (err)
-			goto out;
-		err = security_inode_file_setattr(dentry, fa);
-		if (err)
-			goto out;
-		err = inode->i_op->fileattr_set(idmap, dentry, fa);
-		if (err)
-			goto out;
-		fsnotify_xattr(dentry);
+	if (err)
+		goto out;
+
+	/* initialize missing bits from old_ma */
+	if (fa->flags_valid) {
+		fa->fsx_xflags |= old_ma.fsx_xflags & ~FS_XFLAG_COMMON;
+		fa->fsx_extsize = old_ma.fsx_extsize;
+		fa->fsx_nextents = old_ma.fsx_nextents;
+		fa->fsx_projid = old_ma.fsx_projid;
+		fa->fsx_cowextsize = old_ma.fsx_cowextsize;
+	} else {
+		fa->flags |= old_ma.flags & ~FS_COMMON_FL;
 	}
 
+	err = fileattr_set_prepare(inode, &old_ma, fa);
+	if (err)
+		goto out;
+	err = security_inode_file_setattr(dentry, fa);
+	if (err)
+		goto out;
+	err = inode->i_op->fileattr_set(idmap, dentry, fa);
+	if (err)
+		goto out;
+	fsnotify_xattr(dentry);
+
 out:
 	inode_unlock(inode);
 	return err;
-- 
2.56.0

