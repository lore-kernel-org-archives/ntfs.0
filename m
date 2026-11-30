Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796079294;
	b=UrWErRmSrDuvQ2M1rkCy1yl6+/8P3K38rR3iakzLcLEtFenY5hYhpxyKhp/1zs9TcFv1
	 lCO5TBdaqi+ZCoXGOcTR8gkJ6RTCc/hOeRdeId/42UwGieUICcq/vf9d3vTW/6oWWKv1S
	 CNJF0/3BlSzHHmbyY30jzpG7NtQD7shgM8PZinpKqhApQqTBg+2CMMGY+nqmOY0c0VEUv
	 UoDeeqDuEttLwv5t7l/zFqzE0i7d9isVuSIpcyqAJQ0Xq1Dk3IJJBAAeRb2Zze9R9Bg5Z
	 gulvMvuQCW92hFEoZba+jL+Ielhdzndj52WnZZ809q+OqSU4jFkvQ15xtRjoWNDfcdA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079294;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+RNhlpJ3v5I+8Z5qhCzq1ftfRUjeuXtI2ev59YIQhG8=;
	b=Bu1Y8a5eBjA5SRDiVDaQk1GzZ1GxWR0V9lxISUtpC/d7Q3jZvjxgwcGJ9VUZYEe8wrHu
	 e24gUrPpTHHxl0YiUCregYuIIJJpPqlTi4FkMJOZFpByqbMfi2icsHomVPzrqucX5ZX91
	 Gi+CdGwgeGSQ4mYPIa78yEiHYzcEqMm+Zovv3GvY5nS9wzWNT9C3pRMZ0meKXYYNG0l5D
	 f6GT+MSRpeE8Y9H5ZmvPeZuSe1E4icF20boRuFs3Oibo6Yfgii29jT5RXZEMcRLT1CSbo
	 4TGKvga8ycm9aL9ywEuKMSVr0Vq0NdZMPEVLqh/dPzVe5sGf/yrgLDkinqF09PXHzEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gex+8bqX;
	arc=fail smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADAE3606A33B
	for <ntfs@lists.linux.dev>; Mon, 30 Nov 2026 22:54:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADAE3606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gex+8bqX
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso14646761a12.1
        for <ntfs@lists.linux.dev>; Mon, 30 Nov 2026 14:54:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796079292; cv=none;
        d=google.com; s=arc-20260327;
        b=QiceIaAxcksf28dSUFADOt26kNq/gggPi42lw4bG4z6y4NepXewTNHBrYoOQjrzwMw
         ITCi6Qp4jJo3w1egALhohYNO7J19HwSGBAKvZ4iE6Sg+M1wpNuTkZC6kLa1wJq/0wXRI
         4DwnHPhekRpne35B3yHtTCdxSuZfx+sWWeX4cbDl0qM1p0+d/7+fR5Cc+tZgzxTgxfrF
         NtBAGlCpJ2SknU7L+K3jebiCjSVGqk0CERQ30WBLM0XphiYUMCWtvR7Hl/IPNM4f/K8A
         9Mwfsb3pD3kLE6PFkUL5DyaEqZ+feWNDugnpQd3AF76OFS68ruj/773XalimNbIHAFof
         Oxog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+RNhlpJ3v5I+8Z5qhCzq1ftfRUjeuXtI2ev59YIQhG8=;
        fh=LCE2Xcq2SN2R4byD9xgDoQnEGq4Ncj+1YApIA6BQApk=;
        b=jMIUptOQWA/gXLjgk7rHEY1/WtUe8nlxxb/srjdJ7Ll9+mJPOMV5S+sipdhSeicdWU
         BCwNsR4d1d60+0y9BVdsjx24tT7Ip+3WQpg1FAP1i4vIgqw68ceYG6RDuka926QNXT+k
         5NMAbTrswogIpq7h2tYS3qEP1xVHAyt3xakOJSxyX49PRYMSwOM71zuj7pcdDhQwdmYg
         0l+12cFiaAeC/FD2H4JI5/WIQ2ugEdXWckfhM9FrmuLDkq35Uuy/eGcujBzmq6VTi0g/
         myri8twNFntg/kBs2TN/tOaLlxLQ6uzlHSREJsfJFIUfHEvAEJgLfnmbcVZi9+G+S034
         qcSA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796079292; x=1796684092; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+RNhlpJ3v5I+8Z5qhCzq1ftfRUjeuXtI2ev59YIQhG8=;
        b=gex+8bqXaDUeZT4bDxD+gR/tDDZ+pF5fE6bYj/XbLssQhiVJ8Fu2DfnHywZ9zGYxGY
         47dJi05im8kwwkjIsEtC9frDAIGBK4sH2O4LGIW1gVe6cRdv73nfVHgc3zwKmnR5FEAd
         a73b6uHbRMkL6KOkYPgM5lK4r0nCBVsVePeruawr2laZ1qs7sfeVOFE1GSK3AXkHP6Zd
         zYSx0OVmHit9rpjixCc+N9xWX5KehPblzZ2BkNKsBURliaXCEEPOltt8VceNG+rkcV74
         7PRMSFg4HaZBQHy/kPBpL3B2zGSkgdpbdXLph7ecjgHwkWliM1DlGvKSbth4WkCtJ3Q/
         xRzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796079292; x=1796684092;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+RNhlpJ3v5I+8Z5qhCzq1ftfRUjeuXtI2ev59YIQhG8=;
        b=W3l8+cRxsXZGBgv146dy8F7mBm0Nxu65mKLBC3lJiigAUdUK5TQp/cqBCzdquh3L2K
         6l3Hj5DLAGR06OWnpKuC7WDuHWr34G5HaJS8vjZgCZwMGWWrLVjzcqBwxlcA3XbG7cIv
         MSQF2pcPYe1AhkqDMgmBmneJkID/7JTmKB0KbQOH6wkwSdGLS2R3Ny6FcBcSQw/uESX4
         ORtYaGklb3hHKsS/KGiBahjg05Y8WYL1HBmsjgagh/qmQ3HGEtSrIQS116mtrBXTSgmM
         smxYoc3bg6ZN3v4LC/o9frpd1ob81vK+YeUBcGV6i9tOlTUSPItIvpc3/d2Tag75Jgl5
         CAcg==
X-Forwarded-Encrypted: i=1; AL+hErFbMC4euXdyB8yEmu1427zhxhm6dAwe3+k0pCE4NRBRFOm9qjhxNpWa8zQQyg0LB4oGKYdi@lists.linux.dev
X-Gm-Message-State: APuU4Z+pbw4QrcF5mVkjxcgd8/AlUNS9k6Wm32TfC8qstKHVzFGN/1na
	iZxzuj9b1pvbNmPd5GTH3/BJI4NAajxFWNt0HtWGhiFMwFMUVVY6bxEb5HYvWF3zvxAA7lSEnE9
	598LnnNnVNYNjM2oiHRmeZSRldAo/SA4=
X-Gm-Gg: AZFdTZdvQD/7LyrxjfnCbzKD4Uktj0zTxqU6XIXVxLv7MpTTOZzsYYiovwlA81bwCoE
	ppP/IYOYgNmys5UKMemjHDv0EWQEu656l8gR6lMJTm4bqLcbPEkFK3WzAg2zmdn+ElCoB6biCZ3
	HfeiljfwfAlBzPEkGgmbYtVAWr6RfPYuRKI2dSCEm3+Iy24tvqj2nGH5AffMJlxvlAJzhizDg5w
	6b0JStd+kFq7oFzElBgjWgssuvsc/iepBFP3TVTQ8zGL+Jo5Mxlw9kJvdicY/l9s7AVrCcJR6fB
	NVS6DcNQ6spcP5zJOCfT/bS8hQOMUY9vRU5Ght53uaEv6473sGp6uzrMz088KgECdrpm5YUyXAv
	bT8w4jtGdn3RFLesoiUNzn03zzLSEN6Di1S2h7PBXHJKJuCE/xy/84uBKZsEh6JCG1irLbPA=
X-Received: by 2002:a05:6402:51cd:b0:6ba:447c:5b72 with SMTP id
 4fb4d7f45d1cf-6ba447c66f8mr27050251a12.38.1796079291793; Mon, 30 Nov 2026
 14:54:51 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261129024233.2361718-1-koray.fra@gmail.com> <20261129024233.2361718-3-koray.fra@gmail.com>
 <CAOQ4uxi_c-8Yu=X2xGow-Z0pnT0z5Qg6ioGg+hJtiz+jVakG8Q@mail.gmail.com>
 <DN80U8EGA94O.3CSQDV5GXEV75@gmail.com> <CAOQ4uxhb3bfsctKMtNZMEx35ofBw6rzsLP8SiX27TroscuQeTw@mail.gmail.com>
 <DN8I9NR5BOCA.2HY15ESL5G31P@gmail.com> <DN8IDPJTPASJ.26LBOB3ISEKXT@gmail.com>
 <CAOQ4uxjaUDL3psCOP0Lekrr-RoLL1j3g15OZNUWPaZ0EAo_YbQ@mail.gmail.com>
 <DN8PW80456E4.2VGKHJYNQRGJX@gmail.com> <CAOQ4uxg-WYz6zu8LZbVrgBfS7rJx0hMeX9tZkLQ=WnYznjfOkA@mail.gmail.com>
 <DN8V29K4KGG4.DIS2Z9VGT34B@gmail.com>
In-Reply-To: <DN8V29K4KGG4.DIS2Z9VGT34B@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Mon, 30 Nov 2026 23:54:40 +0100
X-Gm-Features: Aa3M54ptkYMJdJjIm30oaJNzEmSQOQChD3fCf7mzObyQ4OaqWkETs615wRWFFD0
Message-ID: <CAOQ4uxjjRWmUuSVP8fx3H+=QBY_x789eXBg1N8EotJF8_V-dSQ@mail.gmail.com>
Subject: Re: [PATCH v3 2/5] vfs: add xflags masks to fileattr API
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

On Mon, Nov 30, 2026 at 10:25=E2=80=AFPM koraynilay <koray.fra@gmail.com> w=
rote:
>
...

> > This is exactly what I was looking for.
> > PROJID is only singled out in one place (here) when defining the macro
> > and a comment above the macro explains why.
> > From this point on the macro describes a trait, which has a very clear
> > meaning, without mentioning any specific flag.
> >
> > Good job, bot ;)
>
> Yes, though, when trying to change the current code to use it, I'm not
> liking the name too much, since it seems like it's a subset of
> FS_XFLAGS_FSXATTR_MASK, while it's actually not, since
> FS_XFLAGS_FSXATTR_MASK does not include PROJID.
>

IDK, you can try _[GS]ET_MASK
it's a more accurate description.

> >> Also, could we change FS_XFLAGS_FSXATTR_MASK to FS_XFLAGS_FSXATTR? (an=
d
> >> so also FS_XFLAGS_FSXATTR_RW)
> >
> > This reduces readability considerably IMO.
> > There needs to be a clear separation between the
> > flag macros and the flag collection macros (traits if you will).
>
> Hmm, fair, I proposed this change because the names are getting a bit
> long and formatting the code is harder, also they have FLAG*S* that can
> indicate it's a collection, but that's easily missable (and indeed, I
> can never remember if it's FS_XFLAG_MASK or FS_XFLAGS_MASK, one more
> reason removing the _MASK may be beneficial, at least to me lol).
>
> >> And I'd also change FS_FILE_ATTR_XFLAGS_MASK to maybe only
> >> FS_FILE_ATTR_MASK, so it's not too long.
> >
> > Losing the FS_XFLAGS_ prefix is not good IMO.
> > I did want to offer a change to FS_XFLAGS_FILEATTR_MASK
> > to be consistent with the rest of the collection/trait macros.
>
> Hmm, right, FS_XFLAGS_FILEATTR_MASK does indeed look better, though it
> is getting a bit hard to distinguish between them when they have such a
> long prefix.
>
> FS_*_FL are easier to read.
> Actually, could we maybe do something like FSX_ as prefix, if the FS_
> prefix is not that important?

It's not that important, but..

>
> FSX_IMMUTABLE

This is in the uapi and changing them in kernel will be a lot of churn

> FSX_PROJID
>
> FSX_RDONLY_MASK
> FSX_FSXATTR_MASK
> FSX_FILEATTR_MASK

Those are fine by me

>
> or if FS_ is important:
>
> FS_FSX_IMMUTABLE
> FS_FSX_PROJID

Those not for same reason

>
> FS_FSX_RDONLY_MASK
> FS_FSX_FSXATTR_MASK
> FS_FSX_FILEATTR_MASK

Those fine

>
> or maybe?
>
> FS_XFL_IMMUTABLE
> FS_XFL_PROJID
>
> FS_XFL_RDONLY_MASK
> FS_XFL_FSXATTR_MASK
> FS_XFL_FILEATTR_MASK

Those are worse than all of the above IMO

>
> or something else that is shorter, idk.
>
> >>
> >> And at this point, we should consider all _MASKs to be frozen and only
> >> expand FS_FILE_ATTR_MASK, with the exception of converterd FS_*_FL
> >> flags.
> >
> > This is something that we can definitely document as a guideline -
> > use the latest v1 syscall uapi for new flags, with the exception of
> > xflags for existing FS_*_FL flags.
>
> Yes.
>
> > However, a filesystem can only report a new flag after it has opted int=
o
> > masks,
>
> Report as RW or as RO?
>
> Since for RO reporting it doesn't need to, it just needs to do that for
> get (and actually, only for the wanted xflag, it probably doesn't even
> need to report all its xflags in rw/ro masks apart from e.g. MAYSHARE...
> or maybe not even in the masks, since on the set path vfs treats it as a
> "legacy RMW"/VER0 filesystem).
>

Whatever guideline you write - if it makes sense its good,

> > so if a new flag requires converting many filesystems,
> > it may not be realistic to maintain the freeze rule.
> >
> > Hopefully, the work on the may-share flag came just at the right time
> > to allow for the ro_mask exception, so observing the guideline for
> > new read-only flags seems doable.
>
> Yes, MAYSHARE for testing read-only, BTIME for testing read-write (and
> read-only).
>
> >
> >>
> >> so:
> >>
> >> FS_XFLAGS_FSXATTR would have the ones that are in right now + all new
> >> FS_*_FL converted ones (same for RDONLY and COMMON, etc)
> >>
> >> FS_FILE_ATTR_MASK would have all FS_XFLAGS_FSXATTR + all new ones
> >> (MAYSHARE, BTIME, ...).
> >>
> >
> > Yes, it sounds like we are converging :)
>
> Yes, though that has been my thinking since the first time I wrote
> "FS_FILE_ATTR_MASK" for the ptime patch :D
>

Yeh this is a tough one
and this is before the patch set got review from a wider audience...
I praise your perseverance.


> >> > Isn't PROJID in FS_XFLAGS_FILE_ATTR_MASK, but not in
> >> > FS_XFLAGS_FSXATTR_MASK?
> >> > Is there more to it than that?
> >>
> >> Currently it's set like this, and there shouldn't be anything more to
> >> it.
> >>
> >
> > Nice. Looking forward to v4.
> > I hope I have some time to rest before, but probably not :)
>
> I should take >=3D 1 breaks too instead of working on this when I'm not
> doing other stuff, but I already know I won't :)
>

Maybe if there is AI outage you can rest :D

Thanks,
Amir.
