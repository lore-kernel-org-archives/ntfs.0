Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796687547;
	b=sz/bo9u52tIXuAbaGekgCCcc5udzhJx0Hi7pyRJlnDw6TyFn65H82majWcXcONQTR4Zv
	 mwyYX36To5EAOZtdS56CQnwWRRC4VkBmwJG9awTPGv3zSFAimq7vuRejWHQ/4QSme6men
	 uzN6JXl3p5wH/VaTlRYuYtYbqPPlp3wS9yJmnCSZ4dQ9clLPOuShKc+mUULoUysGL9/kk
	 45ZnYOhvlJDsJattFZszMqemeNTrNnZJP8Br0oF1gKgxOitx3JqvmG3IUfYN7DwyWcAaO
	 hrjv2HQcfQ8mRopErcYCTqbsFlBu2CjYiXYJaQjKX3X+pQR0k2wsPUEbP3I6h/rY61Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796687547;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OqL5hHi6hLVGFT6Aacr7KUBhC39/yvl2ReiuHuJJAwE=;
	b=V2CvU77DR9Xa4Kuywe+CuHhD5swLX5mXvfYHChfkCosC1kp20VG+NkokF6CzXZ1UaOun
	 Bvqls+cLe2brxuCS5/UodiTNrp2t/ens7aqFTJNK4FIl8Fgd04uzGHCSLrIO7/AHn081W
	 smr4K1teqgtLJeXsfbzKIPVsLDX667pw2qnl15gE5LELr43NbF64wYFjgmISwCn0H677x
	 IZ2YxEzPNUQM132yBupcSj1/UpQ4qmVWsMNn7zec98dLsiDqxJ4uDYsNmzoLjvgNIQ3tX
	 CAKl9BdLDWXpBkOg70P1/LRAqpsh8svi8T2naEuWNtLfNGLNiBr391Wo2YqXRrMJ65A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oJF0B9B2;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A4E560A2610
	for <ntfs@lists.linux.dev>; Mon,  7 Dec 2026 23:52:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A4E560A2610
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oJF0B9B2
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso204545f8f.1
        for <ntfs@lists.linux.dev>; Mon, 07 Dec 2026 15:52:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796687546; x=1797292346; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OqL5hHi6hLVGFT6Aacr7KUBhC39/yvl2ReiuHuJJAwE=;
        b=oJF0B9B2rsJF1ObjcTZ1nwPmllv4kcgbZyv0NWHd4YwLHUsnC+UXYfuu62AxVnAXzA
         6fnMlD8d9bl3RHUHwOAnMOOHq8YdT2f6KKHd7JckQIYM0EXFyZPf+CCSD6FsiX8tB/Th
         UVUtyZm7rggis2gH8fK+I8Bi2nCHBpVs64j7QU/mbAt/O+ynouAhiHhFpH+60g0ies3c
         05JKA97Jyj1U4nBjn9HoLp/Yp8oRDf4ikGnqFPxSJybtvm4F8O/DIffGW3WKZz7yD5UJ
         4nkRkHh0SrD2m4nkUOwrdxbGcrt4k/2FTdwesI2Hoxm9QVF3g8OlXMpryZZOIR7kY84U
         D2RA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796687546; x=1797292346;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OqL5hHi6hLVGFT6Aacr7KUBhC39/yvl2ReiuHuJJAwE=;
        b=FZtp169Y07aNhxZlMFKlniXidcrZ7eBiZL3ZrIgAetciODp+MqC0vrfqcIjQv80BMB
         w1P40JXpNHMh0J7eSMT9ddp1m6QfxqsSF24RxxVgP1/940K34wyFFvRIYxRV9Bs0e1ZS
         pwGXpSAE0QsOvz8JHlyPwicJt0hEIVXA2svs6LRox4XHuKejczNond/d/mqqq8f2lC81
         iESnHHmsWjUn4MbY0spFBSsU48TetJZ/2jtzBObUNLy7Fi86t3UZvxFnuorT2015OV8X
         nOp86lU8MqNP8t6Ye7AxnQLnbEZ6Xn2W3nCiiOvyhgVEfeQspKTqatyTSjQwo3O5uZA1
         Oz7g==
X-Forwarded-Encrypted: i=1; AL+hErHwTfEtlvl6fxr88m4L8fcHZ6FGEvpgcCnFozghNakOBNzVz1Hx3GEkqHxMAPZWEy54GqZ7@lists.linux.dev
X-Gm-Message-State: AB4q+uGMIcc88lYMh5wI2eiULZcsQzmXE2WuLUcKuJZzIslRuw4++TU/
	4iVTY74nIP5d/55knyhfr6thegvfDi2X2jiVSOK0MzUJZL35BeZ147BQ
X-Gm-Gg: AZFdTZdaI1EexZcTIzXjIaLJAkS5WhVnWavLdNTQfDmEtg4JZZ1VpnbFpfHg3XxESUV
	JiAdBEaEcBZXn69AsZjS3A9uidOUygUx5cNZKC1/1bgrwqVID8Jkguw+QzjkAiP6hecPnpecCW6
	u5dyO5vDyRdSPjQVD9iqKAGuO7vHvUJtEqh5uKEQ9LKA3BNYN3CSZ6y0jizJxlq75DKfo+54jYP
	HFtGVRnhf4e9l1KCPuryfS32am8gFEu1EkoWFPR87wRsGp9nmHUGjOEEn7hF6eOdaBJCDMBQ0+7
	VxWO1qAsWWHlPcy71p9y1AIN3mYXxtx26rKDcWQN6zakFycRVE6/F5PMdsq8Sda086Niq9OHH0D
	yorqBSOw6+3PI8S2aGZP91gx3riH6Q4Fv+v/mZbqViaEFzZJFAkUTArM0NmroxfdePr0ZmePKQ8
	GomrxaSrd1iS/GCxQsz4gawR31NeY9RPdqs+l73WmQtRiVLHmkxpWTjpww1AWiLWOLxCIFgGnUQ
	Mfm0MfbPqtsBXNycaAVARNV4BI24bV6vtYxZO3mHomtSBSSqFk1D68Lyv3qiUhjgLotXvgryuB4
	+LFS+XqWYaEVwOg6XD0CP46Z
X-Received: by 2002:a05:6000:40e1:b0:4bf:2fa1:3c44 with SMTP id ffacd0b85a97d-4dd81a5c860mr1916072f8f.14.1796687545929;
        Mon, 07 Dec 2026 15:52:25 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm34475722f8f.9.2026.12.07.15.52.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 15:52:25 -0800 (PST)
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
Subject: [PATCH v6 03/12] fs: switch fileattr_set_prepare() to xflags and refactor projid check
Date: Tue,  8 Dec 2026 00:51:56 +0100
Message-ID: <20261207235205.2180813-4-koray.fra@gmail.com>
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

