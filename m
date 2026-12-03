Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796317406;
	b=cwS1oK5VnM9QgmwFUOmFxLsXhU6FcL6dieCOfm+QXP2fdq3Eh9QN9fOG+YxK2RFF/p/A
	 zre14NHoJ+65ePrLsh1Z3mGiWBdQMKAumrebUQvvXprUmRnUInJhA7HNyXHlEULpSLUcf
	 LI04JKKjOhNGFJBn3T5ZZKTIoSJYUMMV0snl2mBH2kEeuR2XS6OSyUHhuVQGY/STXFFqE
	 JPUCyn5xejKB64u6fQ1p9QLwEWiwNkPvUUnlYe3xR6/UirQtDyfXJCidO1fJr8nGg19RM
	 YZVu8qX17wPtznracuqBjjdFz9QoKZtVjHDfqC9iMuBSYtn2DIb9wY1tXmDWQpLCCWw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317406;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nxf0fvUfwai/TjulfTBEWaZzItsLWg8tLAGS+g4dEAo=;
	b=0C37E8u2lgjHGG9ge3J1iRxL4DU5tWVSQKfROhL30uMtQpulLyU3K0ImIu9VrcDnuxYD
	 CC7C8MNkZckbAFzfvKbEa//qQ/HI8x4TzhLHRdRtoOuX61+aw3bqznGP4raoGovJSK6RO
	 x2IFDTh+WVpDYrRvtx4KLW+Mm3lnDpV+39/S+BnfbTOXdKglYRhE260ukxcduFqzYqzVi
	 O8vxLWh4yc1ugKmQGd3XS3U0BdRcCEHyiRQQCQ+2QMh0kYMQPDPmRe6tvcJp8zcQTp0hm
	 b/e+0re6VKnb/vjAhGZbrqqviT9rJNzFwsS2oODYMm0dqeU7ML3X/fDgZEg0WXajRbQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yj19ST6D;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EE13606A6BB
	for <ntfs@lists.linux.dev>; Thu,  3 Dec 2026 17:03:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EE13606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yj19ST6D
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b8c60e0d39so18330647a12.2
        for <ntfs@lists.linux.dev>; Thu, 03 Dec 2026 09:03:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796317404; cv=none;
        d=google.com; s=arc-20260327;
        b=CQIN4Ji/H9PbyFXAlWi89tNRCc+zkMLE8AOZvwiMDwUvoSJ/UupbfMhQeJK0Xz1eer
         hTwZaey97ETHhgbL3vWUH3LpROFS+JEFzLygz9jHsMz+rpyJN+rxY5UVWaHu1np4WapT
         T9B0x+sAU6aLj1ROVmT+6OvBuKI2fMPxHEnH+ncdNlYGaRiWlyyhaVmGwQ1nBuxihRvJ
         se8f1+M9xTrW8ng5B0NYr3/CNbWnKL0FLxls5555wjlQY39l5U0/MlE4JM2vafgTin6j
         BsdKvMhZ1PX6EerlX6tek896LCyp7yPOYh7yQAhq35jvJkILcZ38snu/muGDz+A0XOJ2
         4n9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nxf0fvUfwai/TjulfTBEWaZzItsLWg8tLAGS+g4dEAo=;
        fh=h22esO5DpkVRZJoOBC2wpNayV6DbzDk9zrlA2Mtjayg=;
        b=P4NN4SBichc1xu1ylXtNozxv0D4G5M/aj+CjZXSKLVvXPKtrLyNQdqDqJanCG8nP7u
         j1v2y4ko4guO1QyRIwrGF+FEbHAr4trxp2de8dInSsGBn7iMKy9ku+y6IOscDPYVnmgJ
         yRvGAUxU4VkWfmc8oh+4rqmNzeUVo6e63T6CGXOUyI0ra5C4LwDEWpHGQZj7azAfpWSN
         XlhhrF0d3i2zpSOLMumtrjO4t8Lkj5VhtO9KFaJkdnR5Eck/xEJRrrqjryRwmoxDoV0x
         +BW+mBiSFVh/zyrdMferPTOXYYQWFL/KJM9mdWZXw0G7oxIJ1JOz9XuW/zugZDNQzmHs
         H2IQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796317404; x=1796922204; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nxf0fvUfwai/TjulfTBEWaZzItsLWg8tLAGS+g4dEAo=;
        b=Yj19ST6DwURV8cLSLZ3XI9g7Zt/FpW/PQYTp5df9rTSskQUkbzxP8qgrQD1HcVL6Pq
         MWEsYPaXpN+5BP7V4F927fn0zA/XUAV1jAP8W9s35T6hfeR4q2v/mbChAUGfL8tFieN3
         vJMgJB1vvugAh54ont9xbYHFhjwMSYgNOPkdb/qd/y+mwjWYMjp5aSgZKLVJOm1NMS00
         aqquDWAQ6sPVnuaTBzIwNHXhgYBrSQ2ePNNq6mDXb6msIge26asaU7cp/69m3XllHuwp
         9RyO03XZvjsuMEKC+4YFUNcsj3MYsMxaiFV8Byx5HzVZErSHZk5gjQWou91fax0El/mL
         2pzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796317404; x=1796922204;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nxf0fvUfwai/TjulfTBEWaZzItsLWg8tLAGS+g4dEAo=;
        b=ot/GLBZHimi0mp5ZhGUYD2JlcC/6xUOg3jmgD+sguUQr/Mxkw9f9RI8Ddrjf0oD9km
         C3yL562ewJEDsv4lPvWl2DBsmoieWuvPHA4/mW759D2LZppH7RMNUVB4zv/Vi6h0Xh3y
         ZMCUQTtrxC+sGGcJyypliDs1XnZ4rwYypHNJmdHEagussF9ZJQI6DKJKEV5xgLxJQc1z
         pjoScJse7J4MQMpLMrByEoGH5n2KBYub8h4O3Eqind8pTsCXuQBkObIaSGOVCIhOCb3j
         JxohB95x0xvjji6eHl6S41WEwLSsPBMiAOPxa2gTXzNc3ce2TgtlxRlY6lidkzv6G9rV
         Nkkw==
X-Forwarded-Encrypted: i=1; AL+hErHtXssXjSHnegJwAq/5PBaE9uaqeU7ZQfvVSZZCzcppl2BPhfVtKuz87jC33IwQszHVGZL8@lists.linux.dev
X-Gm-Message-State: APuU4Z9QPcV8dMjx/dae91mQHvOzUt87mYv91G5aRe47cFIx2uUPvnNH
	rWJ9wklFhdIo+Qz3TdaKWgKIMo5Fq+jpuDaTawmFQk8jMryPQJ2+aKAnVVAxc64nzBr/t4kupSL
	ZFwdKodiIay/LRp9mTSkmgPN9o6fDCnI=
X-Gm-Gg: AZFdTZfrmlDdkvu0koD9pMaspTLvpAXt2WIL5qsouacl/tYl2LCmIL6UElP152+CqMQ
	1TcUzwXUePwbexPwRvejPZ+EqH7odpW7iruULxXmiYQwupGdL7vOaloCtX63X1qo86earHsTubC
	czhB4Dq1ssNPjB75BVW9X4sMRKzaILXZOsciA7hKNmq5oR9yRSBb5JEoiNyiVZ2GJjqkGwwmXZH
	+TxoUh5Bcq9Eqraz2h4m+wioRdE+0BAMmaw4FtSnN5CTxotu+Wh/H3baSXyPCknvC9KkT9CBpLJ
	XAIlR/Ek2LWY4gQdmmH0c22VpCbIVoTHdDNv//HqFfaDT70uYZU8LTc3I6fxjQWhZrwO0BgbXXW
	PvTKSE9NpGtGq5bBY9thPgTVfWE23FDF757c4/fI+70vaob/C9cis1bOESrUunf0d9v0kA1DoT8
	2zjBq5rvHLfri19K0=
X-Received: by 2002:aa7:c717:0:b0:6bc:ab23:98e4 with SMTP id
 4fb4d7f45d1cf-6bcab2495cbmr1095842a12.6.1796317404067; Thu, 03 Dec 2026
 09:03:24 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261202215427.798262-1-koray.fra@gmail.com> <20261202215427.798262-6-koray.fra@gmail.com>
In-Reply-To: <20261202215427.798262-6-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Thu, 3 Dec 2026 18:03:12 +0100
X-Gm-Features: Aa3M54rdGuS3kpzACdYkSpWKoWPQxmMAoNvvx7TK2XjRnSyfEPFT4D3ZO52PHXc
Message-ID: <CAOQ4uxhY+UzFub5Nh24jHpaZzC-7f5W-Y__r3vJCmqOquc1xsA@mail.gmail.com>
Subject: Re: [PATCH v4 5/7] ntfs: switch from flags to xflags in ntfs_fileattr_get/set()
To: koraynilay <koray.fra@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
	Jonathan Corbet <corbet@lwn.net>, Eric Biggers <ebiggers@kernel.org>, 
	"Theodore Y . Ts'o" <tytso@mit.edu>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
	Alexander Aring <alex.aring@gmail.com>, "Darrick J . Wong" <djwong@kernel.org>, 
	Andrey Albershteyn <aalbersh@kernel.org>, Miklos Szeredi <miklos@szeredi.hu>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Lauri Gates <lauri.gates@gmail.com>, Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, 
	linux-btrfs@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	ntfs@lists.linux.dev, linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 10:54=E2=80=AFPM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> Switch ntfs_fileattr_get() and ntfs_fileattr_set() to use FS_XFLAG_*
> xflags instead of FS_*_FL flags.
>
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
>  fs/ntfs/file.c | 44 ++++++++++++++++++++++----------------------
>  1 file changed, 22 insertions(+), 22 deletions(-)
>
> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> index 50be49f4c913..ca088e7d636b 100644
> --- a/fs/ntfs/file.c
> +++ b/fs/ntfs/file.c
> @@ -159,27 +159,27 @@ int ntfs_fileattr_get(struct dentry *dentry, struct=
 file_kattr *fa)
>  {
>         struct inode *vi =3D d_inode(dentry);
>         struct ntfs_inode *ni =3D NTFS_I(vi);
> -       u32 flags =3D 0;
> +       u32 xflags =3D 0;
>
>         if (NVolShutdown(ni->vol))
>                 return -EIO;
>
>         if (NInoCompressed(ni) || NInoWofCompressed(ni))
> -               flags |=3D FS_COMPR_FL;
> +               xflags |=3D FS_XFLAG_COMPR;
>         if (NInoEncrypted(ni))
> -               flags |=3D FS_ENCRYPT_FL;
> +               xflags |=3D FS_XFLAG_ENCRYPT;
>         if (vi->i_flags & S_IMMUTABLE)
> -               flags |=3D FS_IMMUTABLE_FL;
> +               xflags |=3D FS_XFLAG_IMMUTABLE;
>         if (vi->i_flags & S_APPEND)
> -               flags |=3D FS_APPEND_FL;
> +               xflags |=3D FS_XFLAG_APPEND;
>         if (vi->i_flags & S_NOATIME)
> -               flags |=3D FS_NOATIME_FL;
> +               xflags |=3D FS_XFLAG_NOATIME;
>         if (ni->linuxflags & NTFS_LINUXFLAGS_NODUMP)
> -               flags |=3D FS_NODUMP_FL;
> +               xflags |=3D FS_XFLAG_NODUMP;
>         if (!NVolCaseSensitive(ni->vol))
> -               flags |=3D FS_CASEFOLD_FL;
> +               xflags |=3D FS_XFLAG_CASEFOLD;
>
> -       fileattr_fill_flags(fa, flags);
> +       fileattr_fill_xflags(fa, xflags);
>         return 0;
>  }
>
> @@ -207,8 +207,8 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap, =
struct dentry *dentry,
>  {
>         struct inode *vi =3D d_inode(dentry);
>         struct ntfs_inode *ni =3D NTFS_I(vi);
> -       u32 allowed =3D FS_IMMUTABLE_FL | FS_APPEND_FL | FS_NODUMP_FL |
> -                     FS_NOATIME_FL;
> +       u32 allowed =3D FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | FS_XFLAG_N=
ODUMP |
> +                     FS_XFLAG_NOATIME;
>         u32 readonly =3D 0;
>         u32 linuxflags =3D ni->linuxflags & ~NTFS_LINUXFLAGS_MASK;
>         unsigned int new_fl =3D 0;
> @@ -219,42 +219,42 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap=
, struct dentry *dentry,
>         if (err)
>                 return err;
>
> -       if (fileattr_has_fsx(fa))
> +       if (fa->fsx_extsize || fa->fsx_cowextsize || fa->fsx_projid)
>                 return -EOPNOTSUPP;

This open coding is ugly see my comment in patch 6 about
fileattr_has_unsupported_fsx_flags().

>
>         /* chattr passes the unchanged read-only flags back to us too. */
>         if (NInoCompressed(ni) || NInoWofCompressed(ni))
> -               readonly |=3D FS_COMPR_FL;
> +               readonly |=3D FS_XFLAG_COMPR;
>         if (NInoEncrypted(ni))
> -               readonly |=3D FS_ENCRYPT_FL;
> -       if ((fa->flags ^ readonly) & (FS_COMPR_FL | FS_ENCRYPT_FL))
> +               readonly |=3D FS_XFLAG_ENCRYPT;
> +       if ((fa->fsx_xflags ^ readonly) & (FS_XFLAG_COMPR | FS_XFLAG_ENCR=
YPT))
>                 return -EOPNOTSUPP;

There is a mid series regression here, which is fixed by patch 6:

Setting xflags for compressed files fails with EOPNOTSUPP
because vfs clear COMPR and ntfs does not allow clearing COMPR
on compressed files.

There is already a regression in patch 4 for encrypted files.
vfs clears ENCRYPT and ntfs does not allow this.

AKAICS, ntfs is the only filesystem that enforces those restrictions
so it is the only filesystem regressed by patch 4.

The fix is to include in patch 4 the fix to ntfs:

         /* chattr passes the unchanged read-only flags back to us too. */
        if (fa->flags_valid &&
            ((fa->flags ^ readonly) & (FS_COMPR_FL | FS_ENCRYPT_FL)))
                return -EOPNOTSUPP;

The if (fa->flags_valid && stays in patch 5 and goes away in patch 6.

Thanks,
Amir.
