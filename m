Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796337305;
	b=xl4F1rySYnUFBouiVyo38u6Isp5xE8f2h/x3HCJgnFZuxFgywEZGoQzJCzDT5spBL7Z4
	 03lfQaSxVcL4uL9Kff98VCk8COfYrzqNuUeVGkTJISvhkvniQMqpmMMkJMpJFQt+Bznbe
	 aB9iXk/u8YhyM0+4BL/vE3hOWn6OQlZGG982FKgHuNvNJlgunnD4OJm9p/JfZ7y5rQr+U
	 yHe/DNaqn80ZWoqYNcWWIPxzM6aLTEXHt5UAMGcBCCmGy8om8sgRXkynhcjhFfG9XVS3F
	 GGKqxYq9W6KbBZt1l0C9YzfpaDzcGNENdTynCq8FKnUHXtwYLs5lJ5MlP2MYqRFmVNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796337305;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:
	 References:In-Reply-To;
	bh=bg0G6hE1+kyUv4jXNCvxxozRjTnnogD1LIaUnXd0+uA=;
	b=pXqtJYJjceGauXHogRqkttxVRrOmZ+Gb+pnhdDfYT8ShVKkfvJWUPTtB3eFThFzduP9P
	 6q15hsKIM7JJEKvNwnfHB3jlIWLyhAJXQxHizpy8nvSndILf5B+Aw1/tV6zLl0IF7fun4
	 yZH7ITNn621wzQq+fpMoTuCGsv0KDdACARE2lRPRF1jrv/BQCiSrG5uSRYZkAKatVxu29
	 82dl67nIBKgJXI/7VRRZ5xVRrcEMv+aHz+Ke6yKNLWjKp1O9hrfsbp0NAq977K0BI6btr
	 eG7KZEvb1M+J1D9V/Z4y4MDxQFnZLWGNBuTIJz5HegBAxQQ3D/d0DaD7xVHdY5L7Ldg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=phKW4rSI;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EC06606A322
	for <ntfs@lists.linux.dev>; Thu,  3 Dec 2026 22:35:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EC06606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=phKW4rSI
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso2080395e9.1
        for <ntfs@lists.linux.dev>; Thu, 03 Dec 2026 14:35:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796337303; x=1796942103; darn=lists.linux.dev;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bg0G6hE1+kyUv4jXNCvxxozRjTnnogD1LIaUnXd0+uA=;
        b=phKW4rSIeIMXzh/YVoqaN809yHILm4QmcTzgLMF3J5FuAV7FaJIh3AxOub0UdKxEIO
         fxOVOJ2r9HlIng1wvXMiL6zp1YmlkucFXTu1Dx57blfKsgZyDWEyVzxzVYqnJM4xyxWy
         W+NzwFDZ4CXzS570tGsjwe+o0qgRroW4ugfWoicnLAhz8m3GgDf2s8OA0M4MH9zYb3e4
         qD9KbLzfy3Q925dECcJMQHcNlOD6pxI7360hplkv+4fTXiN4WdMF5d4HJjsqPjzxEAiD
         VARVbOxRQBoX0jQ78NBcKN47QWW74O9CKIcL5L3h/BxybtoK6DLMNa+fE5iyDaY7Zk08
         wkHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796337304; x=1796942104;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bg0G6hE1+kyUv4jXNCvxxozRjTnnogD1LIaUnXd0+uA=;
        b=cTGiNT82gfWAoXGQE9hvXWvI2MINabq7BaC//7DQ48RjQFtR8HsBTUtBhzRWtz8eJp
         /OwnaSSQ++RUJNE2u6GeOO/VFv0JgVEuf3SHvLBGyV0ToaOcxGbMiYlcc+kn6PnWgdSX
         +9OdZL03MoakfFmSm0DmBELNUhDaDW34sCHqqUExDbo9beySOoS9JQhT/bEv3t0LsAvt
         WwBQ5QKCWOnLY/h3jRSpHX4/FJmOeSyRdMbXzkgq7gKMCvlJy/wiefXnv6l3jF2Z4tPH
         D+dwcANDLS9yKQF2qYda1i93C1mDvcgAjJhdes8/r6Qs0GjSisjYWsgKefaIe7NocnkX
         TwyQ==
X-Forwarded-Encrypted: i=1; AL+hErHfEtTi1c8atKcs64w/6A1U6E5JMSneo4ItexwQz0AfSNeepNoZ+a5sCmzTR3Zc5kixfkF1@lists.linux.dev
X-Gm-Message-State: APuU4Z+S1Leqct1ZuB5TV67tl9EsJ422clR41DH9PHAkMX5mxaMSJyLI
	Kp6TfUmmU8fsuGGLN6btyFV5Ge772mI9OR7CCUnxm1f2ZaBo8uAWAWz+
X-Gm-Gg: AZFdTZcLnjAwjlWLIdOrCXKLt/RZ41SUpSIV6oXy9RLdajqoJMCjgtJ51sOlbp+5a60
	MOl9ftFz7VZ9NKGBuixTFiU4p4buIE2+JyZaz/17k+LkmBkweMqLsj1kqQ05oR0D9BAMEcYLt4m
	vWxsXFnKvbUr6K27lBOza5RMcxSHZpeSg6Gd+pRuGLUKnQ/PiejdCiO0fFeSsXz2CO/oZA2Rh0k
	dia9UxAfuyDsslT6d2vqfeqrvag9e3viyyBHcLfIsKSLfHjZQ4T2AVzCTkVGcMEA3pY8QLIdyCr
	juoyi8vvyjdJn9Gc/L8gz/L7Jp0LJ1rMcN09+lJhJn401+6At0jm0cOpspwliMfO5si68UH5xRD
	B3W7jhvTiXeBRDx+WaAHvJXqnqMTxpv3lZCe+DEo8zqeTQGy21eY13Sh87b8woHXFdrKukYdo5M
	bv1rAfXXTGm2BogByuBanlv8IWBTy5zggcKoJ751I6WeMvP6kHWQxs7bSan4Gd+Q5kCNFZfBNNw
	AKido7XJMPDaGzussjervayu+vF/Wne2/s+s/kqoyD9AYsRuguk/KE93wLVPImaQqKSmWjUz3ET
	ccPPUwz3TJG6RK/wBU6AUzcAOw==
X-Received: by 2002:a05:600c:800e:b0:4bb:6118:4f57 with SMTP id 5b1f17b1804b1-4bbeb8cb1f3mr1287475e9.18.1796337303467;
        Thu, 03 Dec 2026 14:35:03 -0800 (PST)
Received: from localhost ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbeb6ea33bsm1328345e9.4.2026.12.03.14.35.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 14:35:02 -0800 (PST)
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
 boundary=4f5c966b3328a25b0432cd289bc3d4d618d6609018baeb563460f7544937;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Thu, 03 Dec 2026 23:34:58 +0100
Message-Id: <DNBGFEMGA8HN.PZZWEE69Y3EK@gmail.com>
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
Subject: Re: [PATCH v4 6/7] ntfs: support the fileattr API masks in
 ntfs_fileattr_get/set()
From: "koraynilay" <koray.fra@gmail.com>
To: "Amir Goldstein" <amir73il@gmail.com>, "koraynilay"
 <koray.fra@gmail.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261202215427.798262-1-koray.fra@gmail.com>
 <20261202215427.798262-7-koray.fra@gmail.com>
 <CAOQ4uxj-fy+Js_03YGQdpgb=nje6K583wZC_wRgrEbwShPqEAA@mail.gmail.com>
 <DNBFX0TWI3EJ.11K0JQ9YMMN1T@gmail.com>
 <CAOQ4uxgRSEoRD97_KY2X0aoYRwnzE9r7xbr4b7TaodAnEQVbsQ@mail.gmail.com>
In-Reply-To: <CAOQ4uxgRSEoRD97_KY2X0aoYRwnzE9r7xbr4b7TaodAnEQVbsQ@mail.gmail.com>

--4f5c966b3328a25b0432cd289bc3d4d618d6609018baeb563460f7544937
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Thu Dec 3, 2026 at 11:29 PM CET, Amir Goldstein wrote:
> On Thu, Dec 3, 2026 at 11:11=E2=80=AFPM koraynilay <koray.fra@gmail.com> =
wrote:
>>
>> On Thu Dec 3, 2026 at 5:55 PM CET, Amir Goldstein wrote:
>> > On Wed, Dec 2, 2026 at 10:54=E2=80=AFPM koraynilay <koray.fra@gmail.co=
m> wrote:
>> >>
>> >> Add support for the new fileattr API with masks in ntfs_fileattr_get(=
)
>> >> and ntfs_fileattr_set().
>> >>
>> >> To check for unsupported xflags, add fileattr_has_invalid_fsx_masks()
>> >> helper and use it in place of the previous checks in ntfs_fileattr_se=
t().
>> >>
>> >> Signed-off-by: koraynilay <koray.fra@gmail.com>
>> >> ---
>> >>  fs/ntfs/file.c           | 72 +++++++++++++++++++++++---------------=
--
>> >>  include/linux/fileattr.h | 31 +++++++++++++++++
>> >>  2 files changed, 72 insertions(+), 31 deletions(-)
>> >>
>> >> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
>> >> index ca088e7d636b..44c025c7280a 100644
>> >> --- a/fs/ntfs/file.c
>> >> +++ b/fs/ntfs/file.c
>> >> @@ -150,6 +150,11 @@ int ntfs_file_release(struct inode *vi, struct f=
ile *filp)
>> >>         return 0;
>> >>  }
>> >>
>> >> +#define NTFS_RO_XFLAGS (FS_XFLAG_COMPR | FS_XFLAG_ENCRYPT | \
>> >> +                       FS_XFLAG_CASEFOLD)
>> >> +#define NTFS_RW_XFLAGS (FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | \
>> >> +                       FS_XFLAG_NOATIME | FS_XFLAG_NODUMP)
>> >
>> > I think you may have misunderstood or missed my comments about introdu=
cing those
>> > in the prep patch, or maybe I missed your answer, so I will repeat it =
here.
>> > Include the above and below in the prep patch...
>>
>> Ah, yeah, completely forgot about that.
>>
>> > #define NTFS_XFLAGS (NTFS_RO_XFLAGS | NTFS_RW_XFLAGS)
>> >
>> >> +
>> >>  /*
>> >>   * ntfs_fileattr_get - inode_operations::fileattr_get
>> >>   * @dentry: dentry to report the flags of
>> >> @@ -180,6 +185,9 @@ int ntfs_fileattr_get(struct dentry *dentry, stru=
ct file_kattr *fa)
>> >>                 xflags |=3D FS_XFLAG_CASEFOLD;
>> >>
>> >>         fileattr_fill_xflags(fa, xflags);
>> >> +       fa->fsx_xflags_ro_mask =3D NTFS_RO_XFLAGS;
>> >> +       fa->fsx_xflags_rw_mask =3D NTFS_RW_XFLAGS;
>> >> +       fa->has_masks =3D true;
>> >>         return 0;
>> >>  }
>> >>
>> >> @@ -207,65 +215,67 @@ int ntfs_fileattr_set(const struct mnt_idmap *i=
dmap, struct dentry *dentry,
>> >>  {
>> >>         struct inode *vi =3D d_inode(dentry);
>> >>         struct ntfs_inode *ni =3D NTFS_I(vi);
>> >> -       u32 allowed =3D FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | FS_XFL=
AG_NODUMP |
>> >> -                     FS_XFLAG_NOATIME;
>> >> -       u32 readonly =3D 0;
>> >> -       u32 linuxflags =3D ni->linuxflags & ~NTFS_LINUXFLAGS_MASK;
>> >> -       unsigned int new_fl =3D 0;
>> >> -       bool forced_immutable;
>> >> +       u32 linuxflags =3D ni->linuxflags;
>> >> +       u32 rw_user_mask =3D fa->fsx_xflags_rw_mask;
>> >> +       unsigned int new_fl =3D 0, mask_fl =3D 0;
>> >> +       unsigned int new_linuxflags =3D 0, mask_linuxflags =3D 0;
>> >> +       bool forced_immutable =3D false;
>> >>         int err;
>> >>
>> >>         err =3D ntfs_emergency_state(ni->vol);
>> >>         if (err)
>> >>                 return err;
>> >>
>> >> -       if (fa->fsx_extsize || fa->fsx_cowextsize || fa->fsx_projid)
>> >> -               return -EOPNOTSUPP;
>> >> -
>> >> -       /* chattr passes the unchanged read-only flags back to us too=
. */
>> >> -       if (NInoCompressed(ni) || NInoWofCompressed(ni))
>> >> -               readonly |=3D FS_XFLAG_COMPR;
>> >> -       if (NInoEncrypted(ni))
>> >> -               readonly |=3D FS_XFLAG_ENCRYPT;
>> >> -       if ((fa->fsx_xflags ^ readonly) & (FS_XFLAG_COMPR | FS_XFLAG_=
ENCRYPT))
>> >> +       if (fileattr_has_invalid_fsx_masks(fa, NTFS_RW_XFLAGS, NTFS_R=
O_XFLAGS))
>> >
>> > If has INVAL flag return EOPNOPSUPP? do you read how weird that sounds=
?
>>
>> Personally I find it fine lmao, but I can see what you mean.
>>
>> > Why not has_unsupported_?
>>
>> I did it with has_unsupported_ originally, but
>> fileattr_has_unsupported_fsx_masks() is a bit too long and I'd have had
>
> Yes it's a mouthful. If you prefer shorter something like:
>
>   if (!fileattr_check_fsx_{flags,masks}
>
> Is also fine IMO.

Yeah, that is better, I'll see if there is anything better than "check",
but I like the format.

Thanks,
koraynilay

> Thanks,
> Amir.



--4f5c966b3328a25b0432cd289bc3d4d618d6609018baeb563460f7544937
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCaxHukgAKCRDmj22qf5IG
XItzAQCpDufG2otd5DBLH8ZQvWiyXC5Eilm6cDP3YLZCtwUkYgEA+LDctO3zt92Q
TgcL1IIUFZtv/02LpgJkS5XuG/ToIQk=
=VjAx
-----END PGP SIGNATURE-----

--4f5c966b3328a25b0432cd289bc3d4d618d6609018baeb563460f7544937--
