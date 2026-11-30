Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796073912;
	b=sghp4mX2Z6e9u+4zeuNnf21AEXf2vH6gIAKm2ueGg0qKUjmlKQRnaxb6ahpSosv0g/mr
	 JNkLVBaHTAi9Ova89vTG0dk/D06Q6TuqIq+1XEtrWYRIqIcPJVdGZ038u4gA7GnyF4gcS
	 6+Yg/mr6tLTyTPexPasPZCqrMwDEBNkU8r9I0/VS43KRm1GtWSnAy/a829BXTxMvcbaHW
	 ufZlheia5Ru0gJSAviQleSHWKascEhE7hER0oiMUQZX9/NG4X5veNRte5OAsmOA7AThaf
	 bUSQys/0F7FpKJ3cyiwm0Sg7mdBFM3Tpo6c2qEmZrVaOObun3rRYZpC3wZ59Wu5jBWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796073912;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:
	 References:In-Reply-To;
	bh=2e/D5bfTuQoMxtHuS0/us4lflbrQtqZ+zs8iKnnkTNc=;
	b=nK8+z2EePsJhPUdwCdSzB1jJDynJDrj4MIb12rogzELwjpbAkv1z36Z/XIWDIRs/tcQa
	 7LxFOOFJKGfRYOEF++3Z3gA3LAT4PBX8tLwobgLoYmn7/JayEE0XCtYDssBqWcWGvD3gj
	 YPvV9U9qNTIqmakRneoN19MH5hBwkyd2wmdQIj1erHa2+8SUP9uq5GwtU1Q+kp14UDbDj
	 WJWwjvG/ZEHhUE0Jl8zmw4ohRuVSnWLK+H0wk8rpMSATTL3wuCnhktRCBrCF9EYhaGnwM
	 o6GrzlVEgaBfqJZPHZRZdZur+m7TbWggXz8zF1FHv4ofcTyluBzLzrU2A+WlVA4hi5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dLfYonva;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B487606A32E
	for <ntfs@lists.linux.dev>; Mon, 30 Nov 2026 21:25:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B487606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dLfYonva
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso5101338f8f.1
        for <ntfs@lists.linux.dev>; Mon, 30 Nov 2026 13:25:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796073911; x=1796678711; darn=lists.linux.dev;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2e/D5bfTuQoMxtHuS0/us4lflbrQtqZ+zs8iKnnkTNc=;
        b=dLfYonvaw4k3Kox3nEQQZTvMPpH8KV/pQY+m4N4s7FBjz40gDyZhhuyaJWxlBndAkO
         vEq3Hp8b3YA+GMZ02AnFLZl4tLO/AM9B7NDal0j6Gn9D/MPutRiJseNsGfua4QXYRY+a
         oQ8vY2tqyfK7I/9j8aovl94zvLwlWlA7diB+O5kDS63eqZli1Ef2t/zAwgUdjlvtLIkA
         S7YwYbCp5ZncWIgjg1R430E+nwLRavekocbiCxF2uiJQe80Gi6G+iOs6/mWOoHqbwSqT
         iaNDFAcn0wEsTFr2xCXbsKeCzeBs/5i29/Oh1QSiEex+H1mTCeUYJZxxPHgPiFI9TBnK
         93ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073911; x=1796678711;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2e/D5bfTuQoMxtHuS0/us4lflbrQtqZ+zs8iKnnkTNc=;
        b=ynJFMdaq/RRFWYPAvyIyoa17aOu744zrP5PSnCtxX5cue6OjB6lHgIAZRrdQwJ9MaT
         LWDcsrbibxqyII4257INsBhGJjEpdc4PquqOFvA5KKqSGagSPwuY3tB7lluiDHabJSxf
         yiozOgtHLegUuRZtC489yw4iy9IgOyV3VJd4K/J58nsFdDqvDOsyi2G8p/DN3uiV1SQv
         YZN0A39bRaZ5SqvAmniH1NruBQcWV27cRDxfPwmiwFqjRIt6WyIW7d1lcLV+bM+Oklda
         tEPFOiBs7sZYyGmmlgXC8HCkW4FWyt7mkZ0e8D82JNyqSnd6020wJUyxdA9e/vgbq275
         eDDA==
X-Forwarded-Encrypted: i=1; AL+hErGbdZmHAxuJTRRBbmlQR2XAZ8u435Fw26lhGyde0BOPVGcmjFqLHAEbuhzQLm3TvcnZRJy1@lists.linux.dev
X-Gm-Message-State: APuU4Z/8O3p+csVBjR8bpL5jGHg6RK4ULiT4dn4rwDF2a4CVMIPdcBlI
	VWp2rXlRnnPW/tCxiSBP033cX7WbCzk92IorOVRrXMPJ0tfuiRVDLmOK
X-Gm-Gg: AZFdTZdj+S0a8xOWH3TaA8HvEI4Jk5mhS0ACGVmHz4SUElTf8EjKSLvWU/sUi6J8Hg4
	6OvsHZvR38vCT8exbYmKRNF9nLmjRGEwyseqgBXUYhkShmwHutrr9Bn5Ex0XEaJaSPh/OUwj9y7
	0aeBpXDeZHq/np1fE7RVJqFAJN6SbCDaiInduDxYd/n4KdWHpSAN5bqV4zAGn/t5clU2wHNtzk1
	rxvl4PkH6U6ZpHOiyRswrsMupnWikG4qT3WRfdQ+AIszrDNdivz2c8DdT86nbWGTl027kPC/kl3
	U7m9pYj1PD4z1NaQI+7Iw0SuaSv4qqlGPCfbVF+1ImdVzgszHeCl0q7wtXs4eFSOtJtehvMG9CO
	40PTYAixv1EYKrcIDQ6G9Z2lbkeRE0uUDoxBYuNUzHRm1tuHtvk9h3kHGpNbUSGWODXwqIEJ3U6
	jiE13VdMhAZHiRYeQKIsO3r0sIoTp6NGnYbq2LBXIAaFcQgx+qc/n1HXDHpT8Zcz1GL9yISelaA
	rNVgRCGlmmbUhLDDwtlLfEYh4Vti2B8rD+MP0Y/8r3L6GNWdLRlpMXQZiAVK+REPaClEVvwyJ9p
	H2mCacZ+Y+7u6Egx27sBnUsQ/Q==
X-Received: by 2002:a5d:5f91:0:b0:48d:f4ea:49c9 with SMTP id ffacd0b85a97d-4abb84071c2mr66294139f8f.54.1796073910481;
        Mon, 30 Nov 2026 13:25:10 -0800 (PST)
Received: from localhost ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67f1b2sm62111594f8f.25.2026.11.30.13.25.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 13:25:09 -0800 (PST)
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
 boundary=2c9925415dff7772f4334fab411b7f45b129f5eaa9712ab764cbefd7cc2d;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Mon, 30 Nov 2026 22:25:05 +0100
Message-Id: <DN8V29K4KGG4.DIS2Z9VGT34B@gmail.com>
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
Subject: Re: [PATCH v3 2/5] vfs: add xflags masks to fileattr API
From: "koraynilay" <koray.fra@gmail.com>
To: "Amir Goldstein" <amir73il@gmail.com>, "koraynilay"
 <koray.fra@gmail.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261129024233.2361718-1-koray.fra@gmail.com>
 <20261129024233.2361718-3-koray.fra@gmail.com>
 <CAOQ4uxi_c-8Yu=X2xGow-Z0pnT0z5Qg6ioGg+hJtiz+jVakG8Q@mail.gmail.com>
 <DN80U8EGA94O.3CSQDV5GXEV75@gmail.com>
 <CAOQ4uxhb3bfsctKMtNZMEx35ofBw6rzsLP8SiX27TroscuQeTw@mail.gmail.com>
 <DN8I9NR5BOCA.2HY15ESL5G31P@gmail.com>
 <DN8IDPJTPASJ.26LBOB3ISEKXT@gmail.com>
 <CAOQ4uxjaUDL3psCOP0Lekrr-RoLL1j3g15OZNUWPaZ0EAo_YbQ@mail.gmail.com>
 <DN8PW80456E4.2VGKHJYNQRGJX@gmail.com>
 <CAOQ4uxg-WYz6zu8LZbVrgBfS7rJx0hMeX9tZkLQ=WnYznjfOkA@mail.gmail.com>
In-Reply-To: <CAOQ4uxg-WYz6zu8LZbVrgBfS7rJx0hMeX9tZkLQ=WnYznjfOkA@mail.gmail.com>

--2c9925415dff7772f4334fab411b7f45b129f5eaa9712ab764cbefd7cc2d
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Mon Nov 30, 2026 at 10:04 PM CET, Amir Goldstein wrote:
> On Mon, Nov 30, 2026 at 6:22=E2=80=AFPM koraynilay <koray.fra@gmail.com> =
wrote:
>>
> ...
>> >> >>>
>> >> >>> For PROJID, personally it could also just be put in FS_XFLAGS_MAS=
K, my
>> >> >>> concern is that it may break programs, even tho fsx_xflags is alr=
eady
>> >> >>> expected to grow (as per your 276e136bff7e ("fs: prepare for exte=
nding
>> >> >>> file_get/setattr()")).
>> >> >>>
>> >> >>
>> >> >> I am too concerned that this would break programs.
>> >> >
>> >> > Hmm, I'll ask the robot a bit about solutions to this, but...
>> >> > what about adding an exception for PROJID that it must never be set=
 in
>> >> > fsx_xflags and only used in rw_mask (so for chattr -p)?
>> >> >
>> >
>> > I don't think this is the answer. Let's see what the bot has to offer.
>>
>> So the bot said that keeping PROJID outside of FS_FILE_ATTR_XFLAGS_MASK
>
> Don't you mean the other way around?
>
> PROJID is in FS_FILE_ATTR_XFLAGS_MASK and not in
> FS_XFLAGS_FSXATTR_MASK?

Ah yes, typo.

>> is the best solution, and suggested adding
>>
>> #define FS_XFLAGS_FSXATTR_RW_MASK \
>>         ((FS_XFLAGS_FSXATTR_MASK & ~FS_XFLAG_RDONLY_MASK) | FS_XFLAG_PRO=
JID)
>>
>> to be used in the code/docs.
>> I'm not sure this is the best, but it would simplify reading the code.
>>
>
> This is exactly what I was looking for.
> PROJID is only singled out in one place (here) when defining the macro
> and a comment above the macro explains why.
> From this point on the macro describes a trait, which has a very clear
> meaning, without mentioning any specific flag.
>
> Good job, bot ;)

Yes, though, when trying to change the current code to use it, I'm not
liking the name too much, since it seems like it's a subset of
FS_XFLAGS_FSXATTR_MASK, while it's actually not, since
FS_XFLAGS_FSXATTR_MASK does not include PROJID.

>> Also, could we change FS_XFLAGS_FSXATTR_MASK to FS_XFLAGS_FSXATTR? (and
>> so also FS_XFLAGS_FSXATTR_RW)
>
> This reduces readability considerably IMO.
> There needs to be a clear separation between the
> flag macros and the flag collection macros (traits if you will).

Hmm, fair, I proposed this change because the names are getting a bit
long and formatting the code is harder, also they have FLAG*S* that can
indicate it's a collection, but that's easily missable (and indeed, I
can never remember if it's FS_XFLAG_MASK or FS_XFLAGS_MASK, one more
reason removing the _MASK may be beneficial, at least to me lol).

>> And I'd also change FS_FILE_ATTR_XFLAGS_MASK to maybe only
>> FS_FILE_ATTR_MASK, so it's not too long.
>
> Losing the FS_XFLAGS_ prefix is not good IMO.
> I did want to offer a change to FS_XFLAGS_FILEATTR_MASK
> to be consistent with the rest of the collection/trait macros.

Hmm, right, FS_XFLAGS_FILEATTR_MASK does indeed look better, though it
is getting a bit hard to distinguish between them when they have such a
long prefix.

FS_*_FL are easier to read.
Actually, could we maybe do something like FSX_ as prefix, if the FS_
prefix is not that important?

FSX_IMMUTABLE
FSX_PROJID

FSX_RDONLY_MASK
FSX_FSXATTR_MASK
FSX_FILEATTR_MASK

or if FS_ is important:

FS_FSX_IMMUTABLE
FS_FSX_PROJID

FS_FSX_RDONLY_MASK
FS_FSX_FSXATTR_MASK
FS_FSX_FILEATTR_MASK

or maybe?

FS_XFL_IMMUTABLE
FS_XFL_PROJID

FS_XFL_RDONLY_MASK
FS_XFL_FSXATTR_MASK
FS_XFL_FILEATTR_MASK

or something else that is shorter, idk.

>>
>> And at this point, we should consider all _MASKs to be frozen and only
>> expand FS_FILE_ATTR_MASK, with the exception of converterd FS_*_FL
>> flags.
>
> This is something that we can definitely document as a guideline -
> use the latest v1 syscall uapi for new flags, with the exception of
> xflags for existing FS_*_FL flags.

Yes.

> However, a filesystem can only report a new flag after it has opted into
> masks,

Report as RW or as RO?

Since for RO reporting it doesn't need to, it just needs to do that for
get (and actually, only for the wanted xflag, it probably doesn't even
need to report all its xflags in rw/ro masks apart from e.g. MAYSHARE...
or maybe not even in the masks, since on the set path vfs treats it as a
"legacy RMW"/VER0 filesystem).

> so if a new flag requires converting many filesystems,
> it may not be realistic to maintain the freeze rule.
>
> Hopefully, the work on the may-share flag came just at the right time
> to allow for the ro_mask exception, so observing the guideline for
> new read-only flags seems doable.

Yes, MAYSHARE for testing read-only, BTIME for testing read-write (and
read-only).

>
>>
>> so:
>>
>> FS_XFLAGS_FSXATTR would have the ones that are in right now + all new
>> FS_*_FL converted ones (same for RDONLY and COMMON, etc)
>>
>> FS_FILE_ATTR_MASK would have all FS_XFLAGS_FSXATTR + all new ones
>> (MAYSHARE, BTIME, ...).
>>
>
> Yes, it sounds like we are converging :)

Yes, though that has been my thinking since the first time I wrote
"FS_FILE_ATTR_MASK" for the ptime patch :D

>> > Isn't PROJID in FS_XFLAGS_FILE_ATTR_MASK, but not in
>> > FS_XFLAGS_FSXATTR_MASK?
>> > Is there more to it than that?
>>
>> Currently it's set like this, and there shouldn't be anything more to
>> it.
>>
>
> Nice. Looking forward to v4.
> I hope I have some time to rest before, but probably not :)

I should take >=3D 1 breaks too instead of working on this when I'm not
doing other stuff, but I already know I won't :)

Thanks,
koraynilay

> Thanks,
> Amir.

--2c9925415dff7772f4334fab411b7f45b129f5eaa9712ab764cbefd7cc2d
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCaw3psQAKCRDmj22qf5IG
XIzQAP9RwvTfFqD/Q7o2WiUmFjxXFiRDdSY66rdR5ZXKQy3CQAEAxkslbqkQgKA/
CRayT74v8iH+6va61QhLpiuArp8Bnw8=
=0OOI
-----END PGP SIGNATURE-----

--2c9925415dff7772f4334fab411b7f45b129f5eaa9712ab764cbefd7cc2d--
