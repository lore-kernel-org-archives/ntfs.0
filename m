Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796079924;
	b=CjVp1DEMnnBfpgixlfovX1ErjHi4xekSN1qn7ITXkegSa2IqjXzM8FAV5ZM5iI2aalsc
	 afLA2QF/5ATH2PU/PzTHsl2jZ6v97aMRA4mrNbeoxheB+uB6PydwQWyWktBqpz9bFmelP
	 YqCSK5smL73aloWiXAuI0zd23cY1uMNXLZby7vmlPE//mRUwh90z0h0fwrgqiwAmk5Kjy
	 Yu3eQVtdO6CTGUbGS9f7qUv/4vUCK0Mia8rUYRIFyd2ocQJOigeSSsgkklsxdxTHXqhaZ
	 2atiouNbKV0Y3svGkgR8EF7o3jXvCBwcVX6Po09+dSNronTMFGx9p3Tdczdvq3QGlsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:To:Cc:Subject:From:X-Mailer:
	 References:In-Reply-To;
	bh=8e1xWTlEg4W3kq7Qcea55rx8JiARuOkXGQlFzp6tNyk=;
	b=4oNzqMeOxtcNQXz1+cR8xXXpqIem7XJVXK3yUTUG3/buUF0oPRdiZ+cuqM/Qvyh9AKxB
	 FPA2Dt0EJyqmAxtd1VFDBpP03bsjvuXKTIBB+ZX9Sek5zVGcM7ClOu/UQvI0IumZyMXTI
	 W5kyK+XQifu5OgeQIVIOp1nbKE+ktgeja631Diyljf4eLEKiBNYIop7MnVJx/MwRgjIGQ
	 1Qg3nu7QqIqK5M3ey32mRDO9/kN+uYJdlmCA7ehOeDkLNynYLI+McDBVm6ZqA2VKvt54h
	 K958wY6Elq/+gkm0v7lsAVcxkOXJCw0teSwajLgEIS7ONfpEQd5mPUNHPX9RBGcVfFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UMI6ZLYz;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AEF6606A32A
	for <ntfs@lists.linux.dev>; Mon, 30 Nov 2026 23:05:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AEF6606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UMI6ZLYz
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so7513404f8f.3
        for <ntfs@lists.linux.dev>; Mon, 30 Nov 2026 15:05:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796079923; x=1796684723; darn=lists.linux.dev;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=8e1xWTlEg4W3kq7Qcea55rx8JiARuOkXGQlFzp6tNyk=;
        b=UMI6ZLYzp2EyN58s5gswaaSLA69tMGMyGGGEJ7D6GJoqQT/K8LRshSK441r3tn7X6e
         HhVKJXJGwHuB+EzryvrGYK1hTcEjN/PZORK9PoPythFVcnltYZEz3WcPqqbjz9Cfn2Yd
         9CclKWY7Z7iY4TRE0RRaiii5MW/NTBCAjrLE9uOYtT/TQ6WNHg+bmppkDb8OV4aZae+w
         BToM4ysqluGjqfTHCGrPfEaxUHrEbXabhhfBhU7aApGCHcdQn1bgi5iJZibrSlpbQwvJ
         31z7ikSBh+1+dEDq2/SJ+oUmPQ/zGNqzk7YWqnGWXS3txpwhghH/I6HfStYepZxFqMSs
         12ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796079923; x=1796684723;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8e1xWTlEg4W3kq7Qcea55rx8JiARuOkXGQlFzp6tNyk=;
        b=AnReezoRpYmutQ1i+tR0MyQt6yr4PbdQzcOroCEeTIbe6Kq2/IZHZ01l0G7YwRGDAc
         rP03V+kT8INqWgX8UzUj+KbESqqmVZRQPenCCturTCulKXSR+Uj/LwpKlSYKamg6/RmD
         Rq5NFvDYJqwCCt1/kaU8/qZOsKqoNundTLwsL3CxLH1v6MBFHT5S3modRE6zmn6BBhna
         vu6IiAWWsYQhrLa9R+xRF3+wkibMHYnk0REi5pyxYDLBURg2XZqkaG3QhQxF4V765w+N
         iuH5XqEu5snllRYx3XVX7TRTcTI6EFemT6SYAESLHlpxl9cjro2rZg/BGVTnDHeQ0FsM
         lqmg==
X-Forwarded-Encrypted: i=1; AL+hErEYFWsEIIlte9z8TPc+ivmG26snuHWxXWXpDzTvsEoqr2WPfDUmM3DGEMHfyseGSqrYvh0p@lists.linux.dev
X-Gm-Message-State: APuU4Z+HaByeAVDzebF8d521RR6gvs4rk4Thg0hsELT0X16yeYCew9Ym
	YqLG1kKxTklt92vEmxL2DJMttnSD+wyT0lDcfLMlRGd71EKkqvJJ8eHU
X-Gm-Gg: AZFdTZdiBvMgyG+IcWU20OkZ2W1tIEwRCRLrJqu/HTWfalq013lg+weZ5PIxIbaW7vQ
	TNiaJGOhvjAceA17iCsydRWKF4kIskMFY8C2pWBVp8dTTm42JGk7IXcg+mgq2dIyKcWEa00BiZx
	T7f5obEfj0O7ZPvKXKJtuNCcLPSMn8FcW6U8cB8ttU25/uBfORZA2AkmUaHvlDkLOeFwzHLyxGK
	2V9jWEtIhMn9ljRQQufnv3M1cWtvZuOi1G5OUMryynthD+8AkUN7PG++elJQUdKjYfIIPAVCkjF
	J1pjrUBsfC7Lkivu2jUVbrXFw0/46wjJd8VIvYqJ9p1NViTuRdyQFeaf/IfB8OrzELMBIBndrwE
	XTE6GRrpxN4YqAaLHyE0n1wdT6/62WuIFbmMv2KWTT+pVmOMf6zETVZi3bmreeICG5Rnf7Sdz9S
	zi7+hFTDXrYLc5D2oyPz6LndsdTl4RTpRxwiEs9HizyV2LMT/pV/jLjE5Sia8RNsSkoSqCNZssN
	F7WAZ88b4tTu1YS0S7yFKGFpfeLSWWVD09T9xFTfjyJxo612i8+QUVWWkp/CUoe1W15xcYoPbu4
	mumWVA9Fbz9n5GTXsvJmmRAUjg==
X-Received: by 2002:a05:6000:2886:b0:4af:9172:3238 with SMTP id ffacd0b85a97d-4af917234abmr66925301f8f.43.1796079922666;
        Mon, 30 Nov 2026 15:05:22 -0800 (PST)
Received: from localhost ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67f281sm64217562f8f.22.2026.11.30.15.05.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 15:05:21 -0800 (PST)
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
 boundary=32fe4cacfd6502b9f1573240d1121a46ffe0bc047f8b98fa581cbfd9df21;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Tue, 01 Dec 2026 00:05:17 +0100
Message-Id: <DN8X6ZGF78ZH.1OHQO5COG7NC7@gmail.com>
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
Subject: Re: [PATCH v3 2/5] vfs: add xflags masks to fileattr API
From: "koraynilay" <koray.fra@gmail.com>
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
 <DN8V29K4KGG4.DIS2Z9VGT34B@gmail.com>
 <CAOQ4uxjjRWmUuSVP8fx3H+=QBY_x789eXBg1N8EotJF8_V-dSQ@mail.gmail.com>
In-Reply-To: <CAOQ4uxjjRWmUuSVP8fx3H+=QBY_x789eXBg1N8EotJF8_V-dSQ@mail.gmail.com>

--32fe4cacfd6502b9f1573240d1121a46ffe0bc047f8b98fa581cbfd9df21
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Mon Nov 30, 2026 at 11:54 PM CET, Amir Goldstein wrote:
> On Mon, Nov 30, 2026 at 10:25=E2=80=AFPM koraynilay <koray.fra@gmail.com>=
 wrote:
>>
> ...
>
>> > This is exactly what I was looking for.
>> > PROJID is only singled out in one place (here) when defining the macro
>> > and a comment above the macro explains why.
>> > From this point on the macro describes a trait, which has a very clear
>> > meaning, without mentioning any specific flag.
>> >
>> > Good job, bot ;)
>>
>> Yes, though, when trying to change the current code to use it, I'm not
>> liking the name too much, since it seems like it's a subset of
>> FS_XFLAGS_FSXATTR_MASK, while it's actually not, since
>> FS_XFLAGS_FSXATTR_MASK does not include PROJID.
>>
>
> IDK, you can try _[GS]ET_MASK
> it's a more accurate description.

Right, I'll with that as well.

>> >> Also, could we change FS_XFLAGS_FSXATTR_MASK to FS_XFLAGS_FSXATTR? (a=
nd
>> >> so also FS_XFLAGS_FSXATTR_RW)
>> >
>> > This reduces readability considerably IMO.
>> > There needs to be a clear separation between the
>> > flag macros and the flag collection macros (traits if you will).
>>
>> Hmm, fair, I proposed this change because the names are getting a bit
>> long and formatting the code is harder, also they have FLAG*S* that can
>> indicate it's a collection, but that's easily missable (and indeed, I
>> can never remember if it's FS_XFLAG_MASK or FS_XFLAGS_MASK, one more
>> reason removing the _MASK may be beneficial, at least to me lol).
>>
>> >> And I'd also change FS_FILE_ATTR_XFLAGS_MASK to maybe only
>> >> FS_FILE_ATTR_MASK, so it's not too long.
>> >
>> > Losing the FS_XFLAGS_ prefix is not good IMO.
>> > I did want to offer a change to FS_XFLAGS_FILEATTR_MASK
>> > to be consistent with the rest of the collection/trait macros.
>>
>> Hmm, right, FS_XFLAGS_FILEATTR_MASK does indeed look better, though it
>> is getting a bit hard to distinguish between them when they have such a
>> long prefix.
>>
>> FS_*_FL are easier to read.
>> Actually, could we maybe do something like FSX_ as prefix, if the FS_
>> prefix is not that important?
>
> It's not that important, but..
>
>>
>> FSX_IMMUTABLE
>
> This is in the uapi and changing them in kernel will be a lot of churn

Yeah, I remembered that after sending the email lol.

>> FSX_PROJID
>>
>> FSX_RDONLY_MASK
>> FSX_FSXATTR_MASK
>> FSX_FILEATTR_MASK
>
> Those are fine by me

Nice, then I'll switch to them if the patch wouldn't be too large.

>>
>> or if FS_ is important:
>>
>> FS_FSX_IMMUTABLE
>> FS_FSX_PROJID
>
> Those not for same reason
>
>>
>> FS_FSX_RDONLY_MASK
>> FS_FSX_FSXATTR_MASK
>> FS_FSX_FILEATTR_MASK
>
> Those fine
>
>>
>> or maybe?
>>
>> FS_XFL_IMMUTABLE
>> FS_XFL_PROJID
>>
>> FS_XFL_RDONLY_MASK
>> FS_XFL_FSXATTR_MASK
>> FS_XFL_FILEATTR_MASK
>
> Those are worse than all of the above IMO
>
>>
>> or something else that is shorter, idk.
>>
>> >>
>> >> And at this point, we should consider all _MASKs to be frozen and onl=
y
>> >> expand FS_FILE_ATTR_MASK, with the exception of converterd FS_*_FL
>> >> flags.
>> >
>> > This is something that we can definitely document as a guideline -
>> > use the latest v1 syscall uapi for new flags, with the exception of
>> > xflags for existing FS_*_FL flags.
>>
>> Yes.
>>
>> > However, a filesystem can only report a new flag after it has opted in=
to
>> > masks,
>>
>> Report as RW or as RO?
>>
>> Since for RO reporting it doesn't need to, it just needs to do that for
>> get (and actually, only for the wanted xflag, it probably doesn't even
>> need to report all its xflags in rw/ro masks apart from e.g. MAYSHARE...
>> or maybe not even in the masks, since on the set path vfs treats it as a
>> "legacy RMW"/VER0 filesystem).
>>
>
> Whatever guideline you write - if it makes sense its good,

Fair.

>> > so if a new flag requires converting many filesystems,
>> > it may not be realistic to maintain the freeze rule.
>> >
>> > Hopefully, the work on the may-share flag came just at the right time
>> > to allow for the ro_mask exception, so observing the guideline for
>> > new read-only flags seems doable.
>>
>> Yes, MAYSHARE for testing read-only, BTIME for testing read-write (and
>> read-only).
>>
>> >
>> >>
>> >> so:
>> >>
>> >> FS_XFLAGS_FSXATTR would have the ones that are in right now + all new
>> >> FS_*_FL converted ones (same for RDONLY and COMMON, etc)
>> >>
>> >> FS_FILE_ATTR_MASK would have all FS_XFLAGS_FSXATTR + all new ones
>> >> (MAYSHARE, BTIME, ...).
>> >>
>> >
>> > Yes, it sounds like we are converging :)
>>
>> Yes, though that has been my thinking since the first time I wrote
>> "FS_FILE_ATTR_MASK" for the ptime patch :D
>>
>
> Yeh this is a tough one
> and this is before the patch set got review from a wider audience...
> I praise your perseverance.

I really just want ptime or settable btime, lmao.

>
>> >> > Isn't PROJID in FS_XFLAGS_FILE_ATTR_MASK, but not in
>> >> > FS_XFLAGS_FSXATTR_MASK?
>> >> > Is there more to it than that?
>> >>
>> >> Currently it's set like this, and there shouldn't be anything more to
>> >> it.
>> >>
>> >
>> > Nice. Looking forward to v4.
>> > I hope I have some time to rest before, but probably not :)
>>
>> I should take >=3D 1 breaks too instead of working on this when I'm not
>> doing other stuff, but I already know I won't :)
>>
>
> Maybe if there is AI outage you can rest :D

I actually finished my normal tokens and using some API credits I got
for free right now, so maybe I'll take it as an excuse :)

Thanks,
koraynilay

> Thanks,
> Amir.



--32fe4cacfd6502b9f1573240d1121a46ffe0bc047f8b98fa581cbfd9df21
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCaw4BLQAKCRDmj22qf5IG
XGNAAP9cipNNRkl3b/wt+ge30TBRtIK5YY3b3z4HCKmRWC8WTAD/UvanMWjh+T/4
XSm+6I9afpFy5E8Q14Ai7nGOOWZkrg4=
=bPVy
-----END PGP SIGNATURE-----

--32fe4cacfd6502b9f1573240d1121a46ffe0bc047f8b98fa581cbfd9df21--
