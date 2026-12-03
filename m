Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796335829;
	b=OT+qOe9pddogy7K5uHx6wGLeR7fbRKoB7cnmpE0Lap0dk6Ev+5X/u2+oOyF3LxEax6Wu
	 P1hoWFcw24bmWftRvunEc4fyeeitg3gChdNzbCv8K+45DxaxIe/xa+mqVBgChoNibWzy7
	 J2AquGn9snAb1RhFb8ETCmcGg4SrxDsyBadW+349RBxQnczCzVgDgQybpCYJgFmrf55nh
	 5rJHU83IGetRucXi2HPadF5FhH+8QEBqn3JfXZitDZU9tPSAkDaEsP/ph32iGmn6MNffX
	 wWwTSXqs/eZtF7v18GYTBgvi4UX5SvgDxoNmB/2vadfmW8ZaHlaqO2/U4oowMYFIn/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796335829;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:To:Cc:Subject:From:X-Mailer:
	 References:In-Reply-To;
	bh=53REAxB0GpyeosGmMQ1v4gKAIsdYctj8eTzbHx/2t+Q=;
	b=LV94eBAju1hW9IPyPMSdm+oWhlJjkVbCbeeOOdrJ6Yg0RQaC7kAunJXLHsBrzYF6tFAU
	 ibZTNViqFPUQA8PrIt/66uo7pcFYxBZKgGDBVm0T13y18sseVeiCfham5x5Nqo7BFWYul
	 xa3tGxqrCR4Go820nvi897dt3cp/GlDvnI4feADOlI/uFVDTXr53UMbtPZkVjDOD04o6e
	 NyV7xdJnYGt0bxKu7+3tdSntRp8/AS+QTNCgum4TGNIlwGyhB5OQNr6OO2flnHkNXnoyg
	 Eybn2D9B3pfgQV967qxYqg2LC5UvUg2xI2H9UmcGdfaBXsFjufc2snBkww5tYikMn4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="CeVsTww/";
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D790606A32C
	for <ntfs@lists.linux.dev>; Thu,  3 Dec 2026 22:10:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D790606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CeVsTww/
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so2623725e9.1
        for <ntfs@lists.linux.dev>; Thu, 03 Dec 2026 14:10:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796335828; x=1796940628; darn=lists.linux.dev;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=53REAxB0GpyeosGmMQ1v4gKAIsdYctj8eTzbHx/2t+Q=;
        b=CeVsTww/hmejgDL4EtChrjoPMZ3+WyJeSp5XBMHocFnqd3Bikw3k2lgUqrh3WDJaoG
         jQeJWjbkRiPz+1YgeG9CPnyW5uE093akH8M/EFcbxfcEFl5SKC+Ne6jLQciG4YyHnfQ9
         5cc5gxS2/Tu0LlvA1ikPpIi4XMA9HIEJngRE3Xs47uI3/XmfVE0zQRnBAbxtrx5EZOFk
         aGxrU9A2DDGkzkwTpA1Fjpe0Oz3IQQeL0WUdEZZyG2n9DgJyjj1rnRHx/Fi6B7gPk4AT
         3EWQfiNC4B7BZlQT/jl9lfMV44a42mHZLtzdJ8IrFvEg2V9saG9v7gqlDQV08wxMkpKg
         efvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796335828; x=1796940628;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=53REAxB0GpyeosGmMQ1v4gKAIsdYctj8eTzbHx/2t+Q=;
        b=HwS2Yv8DIFlF2KPPSFe57ZxXB67lfPTMCr+aELg5APJsehTLOmwCaIr/+KMJv9Ddtk
         C0ix/VbXiq+JJuSMGsM++wfsAkeWBDSbZBLli/NetTisXX99RMR7SHDkZjWsXTYzLB2x
         kwVFUCNorhIwBsyIa3qZ2VGNx6ZdI4L+Ls2nDA9XfEc3OuNF8rmSpb0gRcMb18sFfTob
         CBwnksMOOQXRxop0RBGK4onPhTZp4dRv6rPT6uv6htNSW/QQ9Id5i/LLRatVFiJTpA03
         hEgr+GYGJ9QNTNCbXsMmXqHyq+N9H5oPMCFKkrs3fO1YvDSnfNMc5+9pGOSM46TcP3Nb
         S+7Q==
X-Forwarded-Encrypted: i=1; AL+hErG74aNBGBmlLbeBGcNlg4tsMAl86W/HQlG33OhQLu2SSynZZvOBKAbEbSMCKNNQyzFwHzP5@lists.linux.dev
X-Gm-Message-State: APuU4Z8TvX9xIadQDwpvQ6zCmlh0gPf62vSxuA+eFPDJCSzG416Sz1Jq
	QkwSi1RLbMZa3rgATKxcDqJCjU4p1L0YoDlOWxTL6/GcThJyX+dPWXht
X-Gm-Gg: AZFdTZdGFQhWUM6+GRNykji5zcl5B94ddBjuCyZmsDIeRbKyVaNgB30NMlDj+QjwlEs
	A/cC3SnArRqBC5r9C/Yo3SQYhrpPPe1L78CheAbOMeh4QjfS6OwKYp3JO24hcZbnDRRSRiwnzVe
	LM5nQjhMPXRUT67lKU4OqBzWzo9zfoHl0tDwXW9yZbP6S8G8MkMWL4VCp3Q/hloYd6TKbiqpZPC
	1VHKV7Ww+OZdPJ3548ScdrgS+wiomYgTLeGy8tY13rnarujPOa1QgTeLO7oapJnQdjJV9TmxvPC
	KiIl9tPGdP/nHueKiFgM5U53Gr454PJVSCIwLbf6e1D8SI8ELQraDJDEUZtRO8tCd7rYWW/veeJ
	G22YOf1e6T1pwIXsaADcuRmN/2aBU0rJx8Q042CO9Wq1iFQot7FSpimljcPXJ+S/AZmlBSsrTt0
	yb1q8Y1WHgmlcMe0rqEU5KF01ZskpFhSc30w5DRF+GXulg/13mG4WiR+YfzY7a1LDX1axtfP6Z/
	RFEESc0P7uuJfxE/dXRzGIPaR7hYBqa67LYaHnEuEPaKdqqpOv8FnmEcxlWbwRFP2QTvg6ZSL7S
	Za+xDZgKG8aVW3g74sQAyHRtdQ==
X-Received: by 2002:a05:600c:6298:b0:4a2:191f:7cbd with SMTP id 5b1f17b1804b1-4bbeb8776a6mr475325e9.11.1796335827849;
        Thu, 03 Dec 2026 14:10:27 -0800 (PST)
Received: from localhost ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe21895edsm97128175e9.15.2026.12.03.14.10.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 14:10:27 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Type: multipart/signed;
 boundary=681bde2c6ba6627d3e365e55d04b1fc92bcde119c5a7a38732be1690580f;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Thu, 03 Dec 2026 23:10:22 +0100
Message-Id: <DNBFWKOJXRPJ.3J332ARBW4J01@gmail.com>
To: "Amir Goldstein" <amir73il@gmail.com>, "koraynilay"
 <koray.fra@gmail.com>
Cc: "Namjae Jeon" <linkinjeon@kernel.org>, "Hyunchul Lee"
 <hyc.lee@gmail.com>, "Jonathan Corbet" <corbet@lwn.net>, "Eric Biggers"
 <ebiggers@kernel.org>, "Theodore Y . Ts'o" <tytso@mit.edu>, "Jaegeuk Kim"
 <jaegeuk@kernel.org>, "Alexander Viro" <viro@zeniv.linux.org.uk>,
 "Christian Brauner" <brauner@kernel.org>, "Shuah Khan"
 <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Jan Kara"
 <jack@suse.cz>, "Alexander Aring" <alex.aring@gmail.com>, "Darrick J .
 Wong" <djwong@kernel.org>, "Andrey Albershteyn" <aalbersh@kernel.org>,
 "Miklos Szeredi" <miklos@szeredi.hu>, =?utf-8?q?Pali_Roh=C3=A1r?=
 <pali@kernel.org>, "Lauri Gates" <lauri.gates@gmail.com>, "Christoph
 Hellwig" <hch@infradead.org>, "Dave Chinner" <dgc@kernel.org>,
 <linux-btrfs@vger.kernel.org>, <linux-xfs@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-fsdevel@vger.kernel.org>,
 <ntfs@lists.linux.dev>, <linux-nfs@vger.kernel.org>,
 <linux-api@vger.kernel.org>, <linux-doc@vger.kernel.org>,
 <linux-unionfs@vger.kernel.org>
Subject: Re: [PATCH v4 5/7] ntfs: switch from flags to xflags in
 ntfs_fileattr_get/set()
From: "koraynilay" <koray.fra@gmail.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261202215427.798262-1-koray.fra@gmail.com>
 <20261202215427.798262-6-koray.fra@gmail.com>
 <CAOQ4uxhY+UzFub5Nh24jHpaZzC-7f5W-Y__r3vJCmqOquc1xsA@mail.gmail.com>
In-Reply-To: <CAOQ4uxhY+UzFub5Nh24jHpaZzC-7f5W-Y__r3vJCmqOquc1xsA@mail.gmail.com>

--681bde2c6ba6627d3e365e55d04b1fc92bcde119c5a7a38732be1690580f
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Thu Dec 3, 2026 at 6:03 PM CET, Amir Goldstein wrote:
> On Wed, Dec 2, 2026 at 10:54=E2=80=AFPM koraynilay <koray.fra@gmail.com> =
wrote:
>>
>> Switch ntfs_fileattr_get() and ntfs_fileattr_set() to use FS_XFLAG_*
>> xflags instead of FS_*_FL flags.
>>
>> Signed-off-by: koraynilay <koray.fra@gmail.com>
>> ---
>>  fs/ntfs/file.c | 44 ++++++++++++++++++++++----------------------
>>  1 file changed, 22 insertions(+), 22 deletions(-)
>>
>> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
>> index 50be49f4c913..ca088e7d636b 100644
>> --- a/fs/ntfs/file.c
>> +++ b/fs/ntfs/file.c
>> @@ -159,27 +159,27 @@ int ntfs_fileattr_get(struct dentry *dentry, struc=
t file_kattr *fa)
>>  {
>>         struct inode *vi =3D d_inode(dentry);
>>         struct ntfs_inode *ni =3D NTFS_I(vi);
>> -       u32 flags =3D 0;
>> +       u32 xflags =3D 0;
>>
>>         if (NVolShutdown(ni->vol))
>>                 return -EIO;
>>
>>         if (NInoCompressed(ni) || NInoWofCompressed(ni))
>> -               flags |=3D FS_COMPR_FL;
>> +               xflags |=3D FS_XFLAG_COMPR;
>>         if (NInoEncrypted(ni))
>> -               flags |=3D FS_ENCRYPT_FL;
>> +               xflags |=3D FS_XFLAG_ENCRYPT;
>>         if (vi->i_flags & S_IMMUTABLE)
>> -               flags |=3D FS_IMMUTABLE_FL;
>> +               xflags |=3D FS_XFLAG_IMMUTABLE;
>>         if (vi->i_flags & S_APPEND)
>> -               flags |=3D FS_APPEND_FL;
>> +               xflags |=3D FS_XFLAG_APPEND;
>>         if (vi->i_flags & S_NOATIME)
>> -               flags |=3D FS_NOATIME_FL;
>> +               xflags |=3D FS_XFLAG_NOATIME;
>>         if (ni->linuxflags & NTFS_LINUXFLAGS_NODUMP)
>> -               flags |=3D FS_NODUMP_FL;
>> +               xflags |=3D FS_XFLAG_NODUMP;
>>         if (!NVolCaseSensitive(ni->vol))
>> -               flags |=3D FS_CASEFOLD_FL;
>> +               xflags |=3D FS_XFLAG_CASEFOLD;
>>
>> -       fileattr_fill_flags(fa, flags);
>> +       fileattr_fill_xflags(fa, xflags);
>>         return 0;
>>  }
>>
>> @@ -207,8 +207,8 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap,=
 struct dentry *dentry,
>>  {
>>         struct inode *vi =3D d_inode(dentry);
>>         struct ntfs_inode *ni =3D NTFS_I(vi);
>> -       u32 allowed =3D FS_IMMUTABLE_FL | FS_APPEND_FL | FS_NODUMP_FL |
>> -                     FS_NOATIME_FL;
>> +       u32 allowed =3D FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | FS_XFLAG_=
NODUMP |
>> +                     FS_XFLAG_NOATIME;
>>         u32 readonly =3D 0;
>>         u32 linuxflags =3D ni->linuxflags & ~NTFS_LINUXFLAGS_MASK;
>>         unsigned int new_fl =3D 0;
>> @@ -219,42 +219,42 @@ int ntfs_fileattr_set(const struct mnt_idmap *idma=
p, struct dentry *dentry,
>>         if (err)
>>                 return err;
>>
>> -       if (fileattr_has_fsx(fa))
>> +       if (fa->fsx_extsize || fa->fsx_cowextsize || fa->fsx_projid)
>>                 return -EOPNOTSUPP;
>
> This open coding is ugly see my comment in patch 6 about
> fileattr_has_unsupported_fsx_flags().

Right, so this was the reason to introduce the helper and then change it
in the patch after, I forgot and the robot didn't notice it :(

>>
>>         /* chattr passes the unchanged read-only flags back to us too. *=
/
>>         if (NInoCompressed(ni) || NInoWofCompressed(ni))
>> -               readonly |=3D FS_COMPR_FL;
>> +               readonly |=3D FS_XFLAG_COMPR;
>>         if (NInoEncrypted(ni))
>> -               readonly |=3D FS_ENCRYPT_FL;
>> -       if ((fa->flags ^ readonly) & (FS_COMPR_FL | FS_ENCRYPT_FL))
>> +               readonly |=3D FS_XFLAG_ENCRYPT;
>> +       if ((fa->fsx_xflags ^ readonly) & (FS_XFLAG_COMPR | FS_XFLAG_ENC=
RYPT))
>>                 return -EOPNOTSUPP;
>
> There is a mid series regression here, which is fixed by patch 6:
>
> Setting xflags for compressed files fails with EOPNOTSUPP
> because vfs clear COMPR and ntfs does not allow clearing COMPR
> on compressed files.
>
> There is already a regression in patch 4 for encrypted files.
> vfs clears ENCRYPT and ntfs does not allow this.
>
> AKAICS, ntfs is the only filesystem that enforces those restrictions
> so it is the only filesystem regressed by patch 4.
>
> The fix is to include in patch 4 the fix to ntfs:
>
>          /* chattr passes the unchanged read-only flags back to us too. *=
/
>         if (fa->flags_valid &&
>             ((fa->flags ^ readonly) & (FS_COMPR_FL | FS_ENCRYPT_FL)))
>                 return -EOPNOTSUPP;
>
> The if (fa->flags_valid && stays in patch 5 and goes away in patch 6.

Ah, thank you, I'll investigate and include it in v5.

Thanks,
koraynilay

> Thanks,
> Amir.



--681bde2c6ba6627d3e365e55d04b1fc92bcde119c5a7a38732be1690580f
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCaxHozgAKCRDmj22qf5IG
XEN7AP9Cxev3Jw9jNIjhGlTFG7TocA5qbrM7HLJvAcjs4N2QEQD/Vi7qn0JLBYZI
Bg0Hep3bs46MsA3IW/pWw+CP8eV3wgI=
=EKXm
-----END PGP SIGNATURE-----

--681bde2c6ba6627d3e365e55d04b1fc92bcde119c5a7a38732be1690580f--
