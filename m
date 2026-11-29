Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795989321;
	b=NzGPDv4r5lAr0WA6xV3h1rN4z+4wQW53sjXrQMGmLtC9m7etMcL0dy3H+TNkNmQ25vu/
	 vSx2f+wQSxWwVDutdzoTQEiqxJhxUMyIWKhWYRy8rDeIoK7rXTTPCNWVrpu9f3S+7otdm
	 vbxApqhiAKoeLqqx6t6AXOU7em5FzzTn9Ya9xf8Ft2P3KYehy3plLEiET/PaX/MN+JMN2
	 /EsaRcSEvlM34wTQLJMiMPwIcJ4l51FbH7lxbN/UtvZAz2R5T8B3Uyc4AhIjrxrmG2XBw
	 ljHsqrKarxO09YK3xEGEYBpX3PnzBn5FRcaMURPowYO7Ey2iASrUClc7EIxLQR5uZqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795989321;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:
	 References:In-Reply-To;
	bh=GjWcfWDnSewTRzk5MRlK+k2JMeETf2SM2R8BlTiBfTE=;
	b=fAqkCkmrhv9/bjsCVxPBw9+DthtBSI/yoasJxzgLxNOJETqQlTWg1OkyotQy1taPTpOF
	 Li4iXPF1j93EaBdZHsGM4i97ZEXw34mqGwHi5jJI24nifTkkgLqOsKu70Jc16DyrHno6/
	 3qrEaZxTMWX7y3gO20OjJTwBSGXmUFH2BaSO0CSJHkNlk7/hEsAi3ho880MqnZLo/8m1S
	 MQFNOQeVKAvtGPS3Dt9tnNzwuPUGDkenYN0UpAaEjGH+i+Fx12Lg+2bd5Zplb+F3qptvD
	 2U2pHzFqva3IWFJtRuS1MeJna3OBvJ/0gOCerGOdTo7+59Uw9OwJTTmwnVBA/7arafw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TkjoiK2A;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27DB6606A325
	for <ntfs@lists.linux.dev>; Sun, 29 Nov 2026 21:55:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27DB6606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TkjoiK2A
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-49412eb1474so6477091f8f.3
        for <ntfs@lists.linux.dev>; Sun, 29 Nov 2026 13:55:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795989319; x=1796594119; darn=lists.linux.dev;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GjWcfWDnSewTRzk5MRlK+k2JMeETf2SM2R8BlTiBfTE=;
        b=TkjoiK2Ar20u5FM2cKHRZVF9HWlh1MEFLu+Jnmp62qFvSQaEG4kwXlH2wY/UeSTSSn
         tNPxCCB12a0rbptEUTmqcvNDgxlnTcssY9LaPMPTfhQvR/r+c9TrfBWr7jy27T9g3Oiv
         pUSxvOIFO6UwYwZHFrNQThzOG+Ace9ALfoUTkP1pioNttv2AmCAbm/38o/Txo5CFWKEs
         FZL5m8sBN3aVT9bs5VGb3cKhMCDhSoSH9XQArpDoXj+DsEhxjgfoRX8sxYc+e1bqU97l
         2sOzODEgUxlrgbg09gJcj/zR0stVbQLnEOrU8VrRK7iuXPmw3EJ49hBfOKK/kNxd83Tr
         s3Ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795989319; x=1796594119;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GjWcfWDnSewTRzk5MRlK+k2JMeETf2SM2R8BlTiBfTE=;
        b=V0pOAGC3AJnDn4nbapMvrcI7vPlUFJU2BpiAZtScETvlMNgbIv6RaFRymN1Y2ZvWnq
         v/QYgM/Qm7QasJuQZsIL5j+Qr6n+jY+GTR45UCDnuEECpEQfXIaahHbkUf6MCg1pRmpu
         AhvqlT6oxCaNVnFcJM4OA1rwBdXz1cxkw8qPs+skAHTtFrDWxWpZP58VfefLPWX45Jp9
         ksBfJevyCm+9w1OcRTMhqYfOsnTGD5EP0wSqovSSxAI2olBQ5ZC0QKVU66MtWtX0wcAp
         B+iy9Xn5jqDN5ycds/4Owsg33XVIi5672qQWlmXzC/KKLi9oLQibjVl7QQ3VdLHXhoeD
         Q20w==
X-Forwarded-Encrypted: i=1; AL+hErFSgM4qxl2C5kEe6Ccc37avhsUSwj6YNwz+6Y0RnuJ0CsoBK6glaRQzq1PidP0Ewzpi6ANw@lists.linux.dev
X-Gm-Message-State: APuU4Z8nXHLtDC+wntPJzJqkLg8YkNbEoZdIfimRkxFEyRhPdGwDlD0f
	LZH4GAXegrcvjy18SqdodmQD8Roz7AJqfI7RjR21mlum66RhQRq8RF0a
X-Gm-Gg: AZFdTZehNN6yPq6uxcGDj/6TLmbiarxyxM07HV+A8j/wZeBpo9AChS7xeimvVWv2DSO
	NJj+KTOkyDtLzPabPPyWXpLHhxJsN7/LwE2YytDZlbnbkq4XPV0YXlvmEVlsJp7otmW3xperW05
	YLwkXP8QiMhvSHtUe1jZPW235yETQ0oASxIwxx5JtdT+nBYmKDiBXfVMT4VtzN19U+285I6SZIT
	z0dt5x0tbBJ2PW1f48cdEAQeh2TPZpjMd9fwJ2vCUMmcCGtDXYb9fXqxRca4SPB7njAjnoba1cI
	EG05PmIoaX+sIIq+dz9xsb5UxEei/VDJLIPdVeF0TNZsHI4qO41KGs/A+zrRfmiCj2ctBmKOxQU
	NKKILgZKl3PFBxhRGtQI3j++tAGAB4bGpSwfYWUv5xSAuKrfE4a5DJlWDuPlhq41pJlAUZ/9h0r
	++wLg/CW39fGpubtraePzId56B5UVdZ6500YaOajHnYnIVaHhNLKpDB62UMiERUV8yO7haxxU1S
	TdJb8Oh6z+q0nbabeXIvjuld+3Gsmh1Zl1cME41wwlhpIVA0wQu6kBsnSk2IHZanSBB11qo8OlF
	1mVr/+Uc/KXasAFHaKhUd1pNeQ==
X-Received: by 2002:a5d:64c4:0:b0:48e:7b12:ac9f with SMTP id ffacd0b85a97d-4abb5fa17f2mr64462412f8f.40.1795989319461;
        Sun, 29 Nov 2026 13:55:19 -0800 (PST)
Received: from localhost ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2d55sm60188730f8f.5.2026.11.29.13.55.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 13:55:18 -0800 (PST)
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
 boundary=55d938c1187735d86cbf36ff5442822b1788f20fb9bab89bb4d96a9af24c;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Sun, 29 Nov 2026 22:55:17 +0100
Message-Id: <DN812U4PSXRJ.3CIKRGTNDHO15@gmail.com>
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
Subject: Re: [PATCH v3 3/5] vfs: add COMPR/ENCRYPT xflags from
 FS_COMPR_FL/FS_ENCRYPT_FL
From: "koraynilay" <koray.fra@gmail.com>
To: "Amir Goldstein" <amir73il@gmail.com>, "koraynilay"
 <koray.fra@gmail.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261129024233.2361718-1-koray.fra@gmail.com>
 <20261129024233.2361718-4-koray.fra@gmail.com>
 <CAOQ4uxhizfmELpBDVN2d8J_yABXTrvZEAAVPatixVj99cH_LMQ@mail.gmail.com>
 <DN7WI1DL7U19.G3OYMUYQGEL0@gmail.com>
 <CAOQ4uxhZSebgF1NBBtPg4UXZeUNOeaN3ORzxyyzbx=BnX-sryA@mail.gmail.com>
In-Reply-To: <CAOQ4uxhZSebgF1NBBtPg4UXZeUNOeaN3ORzxyyzbx=BnX-sryA@mail.gmail.com>

--55d938c1187735d86cbf36ff5442822b1788f20fb9bab89bb4d96a9af24c
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Sun Nov 29, 2026 at 10:30 PM CET, Amir Goldstein wrote:
> On Sun, Nov 29, 2026 at 7:20=E2=80=AFPM koraynilay <koray.fra@gmail.com> =
wrote:
>>
>> On Sun Nov 29, 2026 at 11:11 AM CET, Amir Goldstein wrote:
>> > On Sun, Nov 29, 2026 at 3:43=E2=80=AFAM koraynilay <koray.fra@gmail.co=
m> wrote:
>> >>
>> >
>> > "vfs: add COMPR/ENCRYPT xflags from FS_COMPR_FL/FS_ENCRYPT_FL"
>> >
>> > This is not the best description of this change.
>> >
>> > A better description would be
>> >
>> > "vfs: advertise COMPR/ENCRYPT xflags in file_getattr()"
>> >
>> > Which is exactly the behavior change that I asked you to spell out.
>> > You spelled it out in the cover letter, but not here.
>>
>> Hmm ok yeah now I understand what you mean.
>> I should make the commit more about "let userspace know we have these
>> too" instead of just a "add missing flags".
>>
>> > The commit message should also mention FS_IOC_FSGETXATTR
>> > but for brevity the subject above is enough.
>>
>> what about this?
>>
>> "vfs: fileattr: advertise COMPR/ENCRYPT xflags on get"
>>
>> and the masks patch could become:
>>
>> "vfs: fileattr: add xflags masks to internal and user API"
>>
>
> I see no reason to go there
>
> "fs: advertise COMPR/ENCRYPT xflags in file_getattr()"
>
> is better because it names the actual syscall name.

Hmm ok.

> fs: is more standard practice than vfs: in this code base.

Ah, I did see a bunch of commits had only fs: but didn't think it was
most of them, will change it.

> fs: add xflags masks to fileattr API
>
> is just fine as a subject IMO.
>
>> > The commit message should also mention FS_IOC_FSGETXATTR
>> (And I'll add this to the description)
>>
>> >> Introduce FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT to be used in the vfs
>> >> _masks API upgrade for fs/ntfs ([1] and newer versions).
>> >>
>> >> Following the FS_XFLAG_CASEFOLD example, put FS_XFLAG_COMPR in
>> >> FS_XFLAG_RDONLY_MASK but not in FS_XFLAG_COMMON, since it's read-writ=
e
>> >> for some filesystems and read-only for others, to avoid breaking
>> >> existing filesystems.
>> >
>> > This sentence is very hard to understand, because it is missing some
>> > important information.
>> > The CASEFOLD flag (and now COMPR) is only read-write via the legacy
>> > SETFLAGS ioctl and read-only via the xflag apis.
>> > Also in your documentation patch, you list them as RO/RW which does no=
t
>> > fully convey this meaning.
>> > Don't forget why you started this patch set - BTIME is also going to b=
e RO
>> > on some fs and RW on others, but in a very different category than tho=
se two.
>> >
>> >>
>> >> Following the FS_XFLAG_VERITY example, put FS_XFLAG_ENCRYPT in
>> >> FS_XFLAG_RDONLY_MASK and in FS_XFLAG_COMMON, since it's read-only for
>> >> all filesystems.
>> >
>> > ... in all the uapi flavors.
>>
>> Hmm, yes, but I should mention both "uapi flavors" and "filesystems",
>> since casefold can be toggled only with SETFLAGS, but not on all
>> filesystems, while saying that ENCRYPT is read-only for all uapi
>> flavours doesn't mean that no filesystems supports setting it (well, in
>> this case that's true, but in general there could be a filesystem that
>> decides to expose a FS-specific ioctl to enable/disable
>> FS_XFLAG_ENCRYPT and that reports FS_XFLAG_ENCRYPT in fileattr_get).
>>
>> Anyway, I'll change the message to be more easily readable and mention
>> these cases.
>>
>
> Just try to keep it minimal but also accurate.
>
> The fact that ENCRYPT is settable via another API is very much
> non interesting for this context, so just need to find a phrasing that
> is not incorrect but also conveys the rules about when it is ok to
> put a flag in the common mask.

Yes, what I'll say there will probably also depend on the new comments
for the constants in fileattr.h.

Thanks,
koraynilay

> Thanks,
> Amir.

--55d938c1187735d86cbf36ff5442822b1788f20fb9bab89bb4d96a9af24c
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCawyfRQAKCRDmj22qf5IG
XH5iAP46YExFZZcFyPb92rBl6Y72Y7Y14QPf3eqau18EqGwKdwD+IwLX24o/3OA+
9x1El7f5H4f/LPi7X5Yi9aQxKb7deA8=
=NChg
-----END PGP SIGNATURE-----

--55d938c1187735d86cbf36ff5442822b1788f20fb9bab89bb4d96a9af24c--
