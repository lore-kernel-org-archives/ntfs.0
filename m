Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796566062;
	b=YstFiQzkSDkVk+XC5C4kTC8abkER50IUOqHO55yLViDBmqrjGfC09y8z5JITNS2Bgv/w
	 18T+TXZfSy9L24VlC8yLwt9M8SDXcv1CCXGNl31hMLKxZ6l5B7bpwkufxlf7ivxyWzrQG
	 8G7/gmnt9LVFIMpgeFeebHX0v6zpqb6C4l+TgL47Z29BHvyTdYhvEkN1qz/owbPVuOwob
	 8EvY4q4qvbMWx0/G1kvIIzIY1aDWdrZOBAAIivA6dOaslgHDc8RZOjgQ6zgVDle0xnxyD
	 dPRxvIdBKz23IbE76QCM6rzjTItrM82keJfXCMcJ7GXbjmrtYb+GhL62vGNE3hK8IZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796566062;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:Subject:From:To:Cc:X-Mailer:
	 References:In-Reply-To;
	bh=NIfq5wxvt7dtjYXQEsH+V1X5F3RBHOBqcfg7nQ3MWCk=;
	b=Ys6WokI5tNXJRgVLL4ZT2HDpRtoxvLDwZPEbEhtCMZslx8Z0QKvTky/GAaUJ5IQVQqq3
	 OXtBMaOtN/00gN07PxW1hpE/B0rx0FLy0DQLT4KZhDp82ubhXJ3ub3he2sVq4HwXi6jh1
	 TfvP60AWgR9GDh+JRBZsMnRbecs0/8Lt4kNVfaq5IL3BJqnrL7I+QMhQzdgE5rZltW/5I
	 own0L6RSAcqYMKlKbYDFTyh2Qzh33x2jqj+CaJeVqS36hde3oL1k/gw4UgwwTpnlMeGgU
	 KDN1PD/J9J7+e8v6a9vMEcy9PY6IZ1B13PQKtZyxupHmG2uJH3TzbAzjziSJoA97GNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GxHKXbc5;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBB83606A337
	for <ntfs@lists.linux.dev>; Sun,  6 Dec 2026 14:07:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBB83606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GxHKXbc5
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so1453213f8f.1
        for <ntfs@lists.linux.dev>; Sun, 06 Dec 2026 06:07:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796566058; x=1797170858; darn=lists.linux.dev;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NIfq5wxvt7dtjYXQEsH+V1X5F3RBHOBqcfg7nQ3MWCk=;
        b=GxHKXbc5pob4t6ijOsT7HlPSeH0V07A2RAFbsUB5+9SVfZHgrGvqjOV5sEtk63h7FE
         M7aeaQHXNR8VMt6dn2V0P30WijAV5/k44vD+I/lNoHS+6dJdJ23jxde1wmUebVsyHBVy
         jIJgspkGFstcjHcObRAiRS7/qPit0mhKDMt1qIlFClk42uDJCxOSCsJLV0NriljZCjwg
         Nw4AvBPbA9Ty53ItU5RepA4LXyfyJZEDKq5xMfcXeTPxsZkD3xQcWVRRIItGuo7QM357
         1xzxfzUSBF4gZK/x3MIh2BBvuDRI+b+Dfl+3nF4w3/TPs+xGt6tal7H1/rRxDP69LTji
         xYQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796566058; x=1797170858;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NIfq5wxvt7dtjYXQEsH+V1X5F3RBHOBqcfg7nQ3MWCk=;
        b=JlwynZthDf8Q56UWmGqhfkjpIgWU05qldrl9t23ZgUyho5zK9a+ptDb6F8rAgzIJ9X
         vO+AAqY9UYEyj8onEh1BSIj6EkDr8VcBtuC2r0F+IoFMxyA3IEcp4RZuWImMenxxOYd0
         pl8z3Hv7kFbJvXw39N0WGW62FG2bMxk0+svx2cco4HyJbLUbZTws6s0NgEaDLArx+6/6
         c9uZXWvSP6I2KVxcgtmpwaKYUZcp0SdUz/3zkcZIubeiAtYxJXEOxj6MHKp7kok+Eivt
         K24BOm9iNjSZrKmprSXyMFReBM4m7OQhSsEU5y2jC6mOFfkzVpF4EUgAW2TgkdcJ82dz
         hi9g==
X-Forwarded-Encrypted: i=1; AL+hErEqmFH3zFtGhhARLnGA5CEs9B69LSE+vcyQItfRz9zYdYqfcUAorNVax+wq1OrpBksoG9Fb@lists.linux.dev
X-Gm-Message-State: AB4q+uHuMVMjIynaV8aJ7gcvlXsvcESIHNX9qGN668okHNsGQCQDHmMI
	ARcunlcpDveBztJdZHvZQqK1TmTD62GhvFCiTbRsq1I3+uXaIoF5xgEB
X-Gm-Gg: AZFdTZe3E3GOXt3W/HCvn2B9Z1cjzgjZKbuoTmglh5TpNc3njBzzLXbMw08/TIcgX5S
	5Ayh95+CS4FnNUEOIn89ocAcx7jjZQ0dj7hNzh7iAC/ETkJICBrF0+Ep6ruTKJ+Y/cFvUYYJSKv
	xSBEmvN6IyQroANNU7fvDh7co54hgrQCF7u7a0mh1iyu2yE8fs5wf5e4QJy1Gwkxtfnfq6Mx1LO
	kutyCstVwxmKamq9J6NdVqMlB1/gseMOsNOmcPuYeoCL0lNAmrXFSVd7k4APGuE4b1UQEeQTQSL
	1lG8vfaP+m0dIMGeo7WNw7sUSLxVkR42dsfdObJ4ka2qLxRPnnlpRKgIu281TTBm9/+x6Q0Gk9/
	DaqvgsQk7MYpGSlus2MpvKc9SbiOEFJaik5BAs2UEtn3aNEbMSMzBIaSjfGNbnwYriruvA+cvLU
	wgEOKgFAuQuuCac/pWH78ZZB+CqnlFa1M0lavHle7VxxmkV23mi1qJqfZscpldFszuuse+/TUJL
	i6rkZsYUcu57XtRycr4BYT5Ly5RrM73R6WsXfgoF7nr4eWaYI3qH9Y4jgMSnYlkcBwLemg/tt5T
	7QyJuwMSnSmMPuAaKkjEIgyebA==
X-Received: by 2002:a05:6000:2f87:b0:490:71a7:6f51 with SMTP id ffacd0b85a97d-4d1ea5a8a51mr14871615f8f.45.1796566058225;
        Sun, 06 Dec 2026 06:07:38 -0800 (PST)
Received: from localhost ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435e021sm16956832f8f.50.2026.12.06.06.07.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 06:07:37 -0800 (PST)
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
 boundary=0c72347b9d303144d49995b0820c9afee41f71d286bf4f6763a3a1f80d2c;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Sun, 06 Dec 2026 15:07:35 +0100
Message-Id: <DNDPIK3GGUT7.17PNKOZFIFVS3@gmail.com>
Subject: Re: [PATCH v5 04/12] fs: switch fileattr_set_prepare() to xflags
 and refactor projid check
From: "koraynilay" <koray.fra@gmail.com>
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
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261205142411.164484-1-koray.fra@gmail.com>
 <20261205142411.164484-5-koray.fra@gmail.com>
 <CAOQ4uxj3aP3pc7hhBe7FeQvcAuhq0HpHqKjudLYfEQT553actA@mail.gmail.com>
 <DNDPDAPAYIGC.3BI81Y22Q8QNT@gmail.com>
 <CAOQ4uxhkD4aQ8=gvh=3LXsmePyFEpifO1E-cWQkd5z4vgCjumQ@mail.gmail.com>
In-Reply-To: <CAOQ4uxhkD4aQ8=gvh=3LXsmePyFEpifO1E-cWQkd5z4vgCjumQ@mail.gmail.com>

--0c72347b9d303144d49995b0820c9afee41f71d286bf4f6763a3a1f80d2c
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Sun Dec 6, 2026 at 3:04 PM CET, Amir Goldstein wrote:
> On Sun, Dec 6, 2026 at 3:00=E2=80=AFPM koraynilay <koray.fra@gmail.com> w=
rote:
>>
>> On Sun Dec 6, 2026 at 1:19 PM CET, Amir Goldstein wrote:
>> > On Sat, Dec 5, 2026 at 3:24=E2=80=AFPM koraynilay <koray.fra@gmail.com=
> wrote:
>> >>
>> >> In preparation for the addition of masks to the fileattr API, switch
>> >> fileattr_set_prepare() checks from using FS_*_FL flags to FS_XFLAG_*
>> >> xflags and refactor project ID value check to be cleaner.
>> >>
>> >> Signed-off-by: koraynilay <koray.fra@gmail.com>
>> >> ---
>> >>  fs/file_attr.c | 30 ++++++++++++++++++++----------
>> >>  1 file changed, 20 insertions(+), 10 deletions(-)
>> >>
>> >> diff --git a/fs/file_attr.c b/fs/file_attr.c
>> >> index 77e2f1bc22ad..c1a0272f1a83 100644
>> >> --- a/fs/file_attr.c
>> >> +++ b/fs/file_attr.c
>> >> @@ -74,6 +74,14 @@ void fileattr_fill_flags(struct file_kattr *fa, u3=
2 flags)
>> >>  }
>> >>  EXPORT_SYMBOL(fileattr_fill_flags);
>> >>
>> >> +static u32 xflags_to_flags(u32 xflags)
>> >> +{
>> >> +       struct file_kattr tmp =3D {};
>> >> +
>> >> +       fileattr_fill_xflags(&tmp, xflags);
>> >> +       return tmp.flags;
>> >> +}
>> >> +
>> >>  /**
>> >>   * vfs_fileattr_get - retrieve miscellaneous file attributes
>> >>   * @dentry:    the object to retrieve from
>> >> @@ -201,17 +209,20 @@ static int fileattr_set_prepare(struct inode *i=
node,
>> >>                               const struct file_kattr *old_ma,
>> >>                               struct file_kattr *fa)
>> >>  {
>> >> +       u32 changed =3D (fa->fsx_xflags ^ old_ma->fsx_xflags) & FSX_F=
SXATTR_MASK;
>> >>         int err;
>> >>
>> >>         /*
>> >>          * The IMMUTABLE and APPEND_ONLY flags can only be changed by
>> >>          * the relevant capability.
>> >>          */
>> >> -       if ((fa->flags ^ old_ma->flags) & (FS_APPEND_FL | FS_IMMUTABL=
E_FL) &&
>> >> +       if (changed & (FS_XFLAG_APPEND | FS_XFLAG_IMMUTABLE) &&
>> >>             !capable(CAP_LINUX_IMMUTABLE))
>> >>                 return -EPERM;
>> >>
>> >> -       err =3D fscrypt_prepare_setflags(inode, old_ma->flags, fa->fl=
ags);
>> >> +       err =3D fscrypt_prepare_setflags(inode,
>> >> +                                      xflags_to_flags(old_ma->fsx_xf=
lags),
>> >> +                                      xflags_to_flags(fa->fsx_xflags=
));
>> >
>> > Why is this needed?
>> > fa->flags and old_ma->flags are kept in sync with fsx_xflags by the
>> > VFS in all paths,
>> Right,
>> > including the masks conversions,
>> > and fscrypt only cares about a newly set CASEFOLD flag.
>> > I think this hunk can be dropped and xflags_to_flags() can be introduc=
ed
>> > in the patch that first needs it.
>>
>> but wouldn't it be better to keep it for consistency, since from now on
>> set_prepare should only handle xflags, and not rely on the assumption
>> that flags is kept up to date?
>>
>> Though since right now it is kept up to date in all paths, we would just
>> need to be careful in later patches and wait until fscrypt_prepare_setfl=
ags
>> is switched to xflags (?).
>>
>
> I think it need to be switched to xlags with signature and name change
> as we discussed in v2, but for now, I think it is a bit of an overkill, s=
o
> a simple TODO: comment will do and no need for the xflags_to_flags().

Ok that makes sense, will do that.

Thanks,
koraynilay

> Thanks,
> Amir.



--0c72347b9d303144d49995b0820c9afee41f71d286bf4f6763a3a1f80d2c
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCaxVsJwAKCRDmj22qf5IG
XPMbAP9L29QaPNfMoLPeUMR3NSY0m9o7tENmtYfvuy97RuVsZQD/V7S601zK3WQM
y1pfOYONDSndF1xD/5sSi00KrE7XcA8=
=+Cwu
-----END PGP SIGNATURE-----

--0c72347b9d303144d49995b0820c9afee41f71d286bf4f6763a3a1f80d2c--
