Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827216;
	b=Hzc0crQ2Mv5WIlhZtyz196+uUPYE6Fb2nQZTnn2szOo9pQzwfahq/Dnf9ebFFGODj4H5
	 3Q5J6in6bgWBSMr5/E0hgUsiB51UxovFIP9C3AYtnBzm99pbQemw1TkL8O7jRzDwkD+zK
	 nT0AQ9Bn7jsqTzClzU0DWckpEJnNXFAS/lfZJffcUHJ/n+Sa/ctgLfURaCo3lHq+WRcbN
	 aYQs+e4gk0ao/MZf4OGFlI2gUNGZ7eyO+1wFawqTWWeebjUSefV8KivT//Fz1Z83sxUyf
	 txcwPqH1H82B3V0IpV7y0f0u1r2vQweyEXlil7wQG5+YUFaA3kzA63u/KFHi8TJ+UoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=c+R0iUucGDOcwVDtR9Nx0hZwEhabeyrecbl1aE6k+b4=;
	b=3Qm7vv4M2emBDRZLA6M71xJMfnbR5ZEnSMVfEXctgDODDejUSBeB8mTjdHmivSvaFro6
	 T/teFJx4l9GSoKiAsIIjk7gMHLt6aoT/fm/20wlBD5DAYW0ndkywNYaUn08XrXoMxDDYB
	 HTJmiFtQJI4V6YNL5jpIOY9Sa6VVRsuXmwN4STfb6miMd7doGNqG8AvOobsqVsyNWQrWb
	 PfSpHdHue1DYOMTysoJ4LkFuqGgi0TqM+q6tDDDjwe+dksKYoMtpXzE/eGFtOcrKPoKG8
	 apdBNDYXNX5Y181SqGwj3ldBXIQjU1NkuQDEgtrMDAKfU7yRE+T8DbH44QvIB2Uk8Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mVyWUrIh;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A42060A6F5F
	for <ntfs@lists.linux.dev>; Wed,  9 Dec 2026 14:40:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A42060A6F5F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mVyWUrIh
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so737295f8f.1
        for <ntfs@lists.linux.dev>; Wed, 09 Dec 2026 06:40:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796827214; x=1797432014; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c+R0iUucGDOcwVDtR9Nx0hZwEhabeyrecbl1aE6k+b4=;
        b=mVyWUrIhCWnhFqH9QeVvjX88BzuYb1EYy47fh5iS4uCOIwDtjLTMy1S/uWcOgh8RfB
         LgYGUeJnoJA8etxNN7A/vjFct/LL74t7unGwrRt+jFrFBHnS9FRf9hSLN52JczZubtup
         i6dmQiKMUB92bS5nQqHQGkcxHIoqpiLdGQjWhdn+l4D4zXWiyZL16853FWT0/kfkvWWE
         bfvwZiqXQ9VNOJHYEH3KrqbXq8IU0AqRrQl3T5x7pANNpdpQAZY/uJQrnmiXJH8Aob3L
         pQVeVKvOILrrgFXUg144p4dUHQdkSXABIRIMPJaJppSNOQq6klY7uMu663rlcpzNhNiY
         EgiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827214; x=1797432014;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c+R0iUucGDOcwVDtR9Nx0hZwEhabeyrecbl1aE6k+b4=;
        b=nq6AX+088kVFG6OpxFTz3YwFiwkVz97h9gbgQrhLZus3Ow+HeVE6ruVbeBf/rieghi
         M7SbwJ9EIaVD54jpG42SUJ26rKkSV28orz5L7MB6jPYc+3Qg+RkjZwJy4oPGGZwL/a2H
         EQ4oIEeS7bE5NuhwWED/kQRkqW8FvyZZqLqTpTPxXmr5uoRxMBUegUWbD3NoAzyq0FAi
         MBq575LbP13bogO1AKxxviM60vCLQ6waGL55NTM61J69YSAiHWjlgnye9vvrT890cC4c
         LX3lhz6wHd+yCBf1mWyLhaVPBpcVuK4ZODppuoO2Y3cI02m36udh5pyE317E/o2ajnKf
         C7dg==
X-Forwarded-Encrypted: i=1; AL+hErHTSuP8NTVvll/it4861zi03poGr4wbUMquJXRgQ+bWakQGnnAdXdmv96VDRJM8Cnz3Kt63@lists.linux.dev
X-Gm-Message-State: AB4q+uG59RIGGEpOlZx1gAuf6A35mU0V2ZeWEUqy3HjUjscJI28K4RLn
	DJtHOVR3TuPvUoRgPR2xldTla200C+mFmzivW1LRYGT80bJmcEM/Dt23
X-Gm-Gg: AZFdTZehZq8+uilr/CwZuAJhCY697yi5AzqrwWTNJVZOGJzXXPT1Zqg3EM2qx6CZxUX
	Ao3uzi1sLUVcb29cJ5y2iDXScEooUGk146AS2s1emGkuPg8mgWjcmA9kBwTvy1xWfia13y90sgQ
	/kw2b2SwGGasOaXWMEhitewMt1d/OZfysArTcencIK6BtZn+Ke1ibljqB8MSjlA49RGl5T/Y9rF
	jxEznc6AMvwNBG6WdzLPX+ZFrxwniZfdA8P47J/JqXUriuJrjwbqW1io4Rtb35rHx/trgpOO5fr
	gALgV3vqvhsvJ021xhvulm5xA4jc7i9HXKqvh7FySufjMAtpd6FZM1mDv//w1T3iVszOBM1huPq
	/O4bTUGTpmtSlLhpGjHsqCYyQHaJfC4QY87IRABZw3AHzeFiJmVJMmDjpmMUIVvER4PjfXyk+Kv
	sIvSVRgGogHSSMaQ8BZnqfeqYUJ4cPr16ITbVzOOcVoem+BNBUeF4pFD940IktTnDY0CnM769am
	Ff85Gk3NNgPLf4Ku7Mxc6mGrzoPvg6Clqvkml0satDAuQLK0/vfXbOTM4R+hEFBrknz8SFIijlG
	yfg/vNhZopjTdMxLlbd0A1oz
X-Received: by 2002:a05:6000:607:b0:4de:fe2:1cc2 with SMTP id ffacd0b85a97d-4e04b4a2861mr5511617f8f.54.1796827214339;
        Wed, 09 Dec 2026 06:40:14 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be57c3sm6256065f8f.20.2026.12.09.06.40.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:40:14 -0800 (PST)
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
Subject: [PATCH v8 07/12] fs: add missing FS_XFLAG_PROJID xflag
Date: Wed,  9 Dec 2026 15:39:46 +0100
Message-ID: <20261209143951.211723-8-koray.fra@gmail.com>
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

Add FS_XFLAG_PROJID to the UAPI header and include it in
FSX_FILEATTR_MASK and FSX_FSXATTR_SET_MASK so file_[gs]etattr() with
AT_FILEATTR_MASKS can advertise, set and clear the project ID using
masks, while keeping it out of FS_IOC_FS[GS]ETXATTR and
non-AT_FILEATTR_MASKS callers.

In fileattr_set_to_masks(), change FSX_FSXATTR_SET_MASK to
FSX_FSXATTR_MASK & ~FSX_RDONLY_MASK since FSX_FSXATTR_SET_MASK now
includes FS_XFLAG_PROJID and unmasked requests don't have it.

Signed-off-by: koraynilay <koray.fra@gmail.com>
---
v7 changes:
- fix regression from v5 that would make masks filesystems clear PROJID
  on converted RMW operations.
- (drop RVB because of this change)

v6 changes:
- move FSX_FSXATTR_SET_MASK initial definition to the VFS masks patch;
- change `fa->fsx_projid > 0` to `fa->fsx_projid`.

 fs/file_attr.c           | 30 +++++++++++++++++++++++++-----
 include/linux/fileattr.h | 12 +++++++++---
 include/uapi/linux/fs.h  |  6 ++++--
 3 files changed, 38 insertions(+), 10 deletions(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index 4bbba686ca3d..da149f79e760 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -138,6 +138,8 @@ static void fileattr_to_file_attr(const struct file_kattr *fa,
 	fattr->fa_extsize = fa->fsx_extsize;
 	fattr->fa_nextents = fa->fsx_nextents;
 	fattr->fa_projid = fa->fsx_projid;
+	if (fa->fsx_projid)
+		fattr->fa_xflags |= FS_XFLAG_PROJID;
 	fattr->fa_cowextsize = fa->fsx_cowextsize;
 }
 
@@ -207,6 +209,13 @@ static int file_attr_to_fileattr(const struct file_attr *fattr,
 	else
 		fa->fsx_extsize = 0;
 
+	if (fa->fsx_xflags & FS_XFLAG_PROJID)
+		fa->fsx_projid = fattr->fa_projid;
+	else if ((rw_user_mask & FS_XFLAG_PROJID) && fattr->fa_projid)
+		return -EINVAL;
+	else
+		fa->fsx_projid = 0;
+
 	if (fa->fsx_xflags & FS_XFLAG_COWEXTSIZE)
 		fa->fsx_cowextsize = fattr->fa_cowextsize;
 	else if ((rw_user_mask & FS_XFLAG_COWEXTSIZE) && fattr->fa_cowextsize)
@@ -283,7 +292,7 @@ static int fileattr_set_to_masks(struct file_kattr *fa,
 		changed = flags_to_xflags(changed);
 	} else { /* if (fa->fsx_valid) */
 		changed = fa->fsx_xflags ^ old_ma->fsx_xflags;
-		changed &= FSX_FSXATTR_SET_MASK;
+		changed &= FSX_FSXATTR_MASK & ~FSX_RDONLY_MASK;
 	}
 
 	new_xflags = fa->fsx_xflags;
@@ -294,8 +303,11 @@ static int fileattr_set_to_masks(struct file_kattr *fa,
 		if (fa->fsx_extsize != old_ma->fsx_extsize)
 			new_rw_mask |= new_xflags & FSX_EXTSIZE_MASK;
 
-		if (fa->fsx_projid != old_ma->fsx_projid)
-			return -EOPNOTSUPP;
+		if (fa->fsx_projid != old_ma->fsx_projid) {
+			new_rw_mask |= FS_XFLAG_PROJID;
+			if (fa->fsx_projid)
+				new_xflags |= FS_XFLAG_PROJID;
+		}
 
 		if ((new_xflags & FS_XFLAG_COWEXTSIZE) &&
 		    fa->fsx_cowextsize != old_ma->fsx_cowextsize)
@@ -361,7 +373,12 @@ static int fileattr_set_from_masks(struct file_kattr *fa,
 		}
 	}
 
-	fa->fsx_projid = old_ma->fsx_projid;
+	if (!(rw_user_mask & FS_XFLAG_PROJID))
+		fa->fsx_projid = old_ma->fsx_projid;
+	else if (!(fa->fsx_xflags & FS_XFLAG_PROJID))
+		fa->fsx_projid = 0;
+	/* Strip PROJID now that we've used it, old format doesn't have it. */
+	new_xflags &= ~FS_XFLAG_PROJID;
 
 	if (!(rw_user_mask & FS_XFLAG_COWEXTSIZE))
 		fa->fsx_cowextsize = old_ma->fsx_cowextsize;
@@ -445,7 +462,8 @@ static int fileattr_set_prepare(struct inode *inode,
 	 * namespace. Enforce that restriction only if we are trying to change
 	 * the quota ID state. Everything else is allowed in user namespaces.
 	 */
-	if (!fa->has_masks && old_ma->fsx_projid != fa->fsx_projid) {
+	if ((rw_user_mask & FS_XFLAG_PROJID) &&
+	    old_ma->fsx_projid != fa->fsx_projid) {
 		/* Caller is not allowed to change the project ID. */
 		if (current_user_ns() != &init_user_ns)
 			return -EINVAL;
@@ -490,6 +508,8 @@ static int fileattr_set_prepare(struct inode *inode,
 		fa->fsx_xflags &= ~FSX_EXTSIZE_MASK;
 	if (fa->fsx_cowextsize == 0)
 		fa->fsx_xflags &= ~FS_XFLAG_COWEXTSIZE;
+	if (fa->fsx_projid == 0)
+		fa->fsx_xflags &= ~FS_XFLAG_PROJID;
 
 	return 0;
 }
diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
index 164d8273d5a5..8dcabbb294fa 100644
--- a/include/linux/fileattr.h
+++ b/include/linux/fileattr.h
@@ -52,13 +52,19 @@
 	(FSX_COMMON | FSX_RDONLY_MASK | FSX_VALUES_MASK | \
 	 FSX_DIRONLY_MASK | FSX_MISC_MASK)
 
-/* Writable xflags for filesystems that don't support masks. */
+/*
+ * Writable xflags for filesystems that don't support masks.
+ * The VFS converts masked requests to FS_IOC_FSSETXATTR format, which lacks
+ * FS_XFLAG_PROJID and uses only file_kattr.fsx_projid instead.
+ * Include FS_XFLAG_PROJID here so masked callers can use it to select project
+ * ID changes on unmasked filesystems.
+ */
 #define FSX_FSXATTR_SET_MASK \
-	(FSX_FSXATTR_MASK & ~FSX_RDONLY_MASK)
+	((FSX_FSXATTR_MASK & ~FSX_RDONLY_MASK) | FS_XFLAG_PROJID)
 
 /* All xflags supported by VER1+ file_[gs]etattr() with AT_FILEATTR_MASKS */
 #define FSX_FILEATTR_MASK \
-	(FSX_FSXATTR_MASK)
+	(FSX_FSXATTR_MASK | FS_XFLAG_PROJID)
 
 /*
  * Merged interface for miscellaneous file attributes.  'flags' originates from
diff --git a/include/uapi/linux/fs.h b/include/uapi/linux/fs.h
index d402db1a2254..337bb00b0e64 100644
--- a/include/uapi/linux/fs.h
+++ b/include/uapi/linux/fs.h
@@ -236,8 +236,8 @@ struct fsxattr {
  *              suggests a preferred extent size for new allocations. (in/out)
  * @fa_nextents: Number of data extents in the file, read-only. Filled in by
  *               file_getattr(2) and ignored by file_setattr(2). (out)
- * @fa_projid: Project identifier. Used by quota systems quotactl(2) to group
- *             related files. (in/out)
+ * @fa_projid: Project identifier, value of FS_XFLAG_PROJID. Used by quota
+ *             systems quotactl(2) to group related files. (in/out)
  * @fa_cowextsize: Copy-on-Write (CoW) extent size hint in bytes, value of
  *                 FS_XFLAG_COWEXTSIZE. This value suggests a preferred extent
  *                 size for CoW operations. (in/out)
@@ -294,6 +294,8 @@ struct file_attr {
  */
 #define FS_XFLAG_CASEFOLD	0x00040000	/* case-insensitive lookups */
 #define FS_XFLAG_CASENONPRESERVING 0x00080000	/* case not preserved */
+#define FS_XFLAG_PROJID		0x00100000	/* project ID */
+
 #define FS_XFLAG_HASATTR	0x80000000	/* no DIFLAG for this	*/
 
 /* the read-only stuff doesn't really belong here, but any other place is
-- 
2.56.1.dirty

