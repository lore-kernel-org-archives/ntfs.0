Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796156540;
	b=JlzlkSC4w+hCjg+N98cY4vMo/09IMEeqCVgf6MNYkMDehD3pzbpizVcCFTkuOs0nthMC
	 WIV0YciLknfOnFchDSxOEUrFoLZm4Pq/urHDy4esTauRAw2yuvc60PYnSwOsiFHvnA3lu
	 2VWV62ZDlzbAHMNHoM36t25G4Apek29e16r1LP3jaCqnIrBq9UD7XW5HDYfKiTPkmdn3M
	 245j4EKvQ9nvMwj2/uVz97Mzli5OR5vRpQXOQYkmfDSOzsEG/rfdBVJTjiOXBmyzSwdsI
	 jCg695feXrB4+5w+iAYeFYDhftE6RXx8/R3gpUdgOrvtFlWEI7OC1y4Uhiv8sB4FC1g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796156540;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=FYA+yTHJbaxA+67SYUEu6ZSgJRQxoXqhndKddvRvfqI=;
	b=iGb0qm2B9hB5KFtPlYLe4YpUJ1Ml3KT9Kw6OHR0fxPCleIDO6N9gYXyhq7BjJc2MVb7G
	 IwdA17CMMdetVHwsA92D+ZCd2empvli6+aYGlueVEUwFgVQQJmEWzz77tww7SG8vBxtlp
	 R/GqTCoC3c5Gk+iTLluvX8fr2sIsKLIzYgtMoPwd968ehBrucn5bSKrWCtK03NOcMtahl
	 ofPvgo090Y3WBpHQIQ9vlW2BqDJHaLt5KS3ESyIuR2PP/abK+cIAmBrPw2PzLC28uFpP+
	 dT+7ZSXLs5PQaSWe2vVAGQxJj8toe9c1hNfvognvitSeeyEDSA4rzhlaeOI0mIJ+LAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QLTRexr+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1528B606A32D
	for <ntfs@lists.linux.dev>; Tue,  1 Dec 2026 20:22:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1528B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QLTRexr+
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso8222050a12.2
        for <ntfs@lists.linux.dev>; Tue, 01 Dec 2026 12:22:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796156538; cv=none;
        d=google.com; s=arc-20260327;
        b=disXMg0YOYQ8/FWLpFCOGrToMRzTYGjiojuN5zAYcy/6rqRNh0cGyG2BSIlEkAZ/LR
         CkapGwyuv8hm/NaxOKNZn90sHLirW4B2XZCrgfDRZSrUUsAmS2dyO6nT2wTrhucTdKiH
         7AHmFrFzpsQindrqrJA7kGTZ6ZA9w8Qd5Z4SCTcppYDzDDA8feXzzAUqkh724kSYbvS8
         hl7ZE1R9j6uKtfI0avn0aBjfasF32FO5v/qOUZbeK9yKUDu2eUwJ4eySFIyLr+++Asni
         kvOJZd0oSe4Y85gSUMAR88wFmdfpXy7oQ7flbDti86rC77DjxdoAtiKaBBsBCaei08P5
         XQeQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FYA+yTHJbaxA+67SYUEu6ZSgJRQxoXqhndKddvRvfqI=;
        fh=nccmu29ri00oI06UmSz3XO2xakh2uBkuIgfbvsQg1yk=;
        b=A/o0L8gFbrTA9UuWyxTdDqtGArGVRfCAOIQatDqiQVE+EHLGYNajz5D+Xnpmn+q2Ol
         QmedYbGILauK5bN8T8gfqlOLyMgtcLMABc6bt+gWGXKO5jeXQDVg1SoGsKqmIKI3PdFo
         wGKcsq0+rJTFa9f26Q0BfrERsGAacHIfnjprnolkiu/QbF9TTclVCKa45hPS89BZGzOD
         RzplkMWwwYgBk8uYYgvioVRSG8BaC3RMYbcNIOz6VTOme/L4PwkGn9kU5n013E/kb0ty
         cDGM6Rdt8Zb8t3rvYbGcFdnGeYATG5MNhteeNmNcr147xbvC0JasaaA/DhqtetVSyVV/
         2I2Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796156538; x=1796761338; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FYA+yTHJbaxA+67SYUEu6ZSgJRQxoXqhndKddvRvfqI=;
        b=QLTRexr+FHul839AsDRvptaRsVlp2vT2p6iPo+2Q6ELwUCbwM/5H/Bbc6WH+jGKQtx
         s2gbDZefxpXs67lJzATUKxY5al9uttwLy8PnwIk5XrKgX5ZhLWJf+2pJDhN7bz4LLed6
         E8aMQF5MDSChOAvPpaC07Pypn2pOms6MJyvI2vmiqOprV3Ywnjuv+U/bzqBFPoqOCyp5
         Qbid9fClxa1qtBHajWfQz3+W80YZ9WTt8WN/TCl3XU0T/+Z/vYMWnshabl5llx1UP6la
         i5DuZXzytl8U/qGHgvo9jOel+V4G8gKJmNdcO/widIO8iYIANjNu0bXFUKqwmJHqKsoM
         ntRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796156538; x=1796761338;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FYA+yTHJbaxA+67SYUEu6ZSgJRQxoXqhndKddvRvfqI=;
        b=1KR5C0usdbFJ6lF/TE9IGojYhF11ADEsVzLmlCte5RrNHFruw6LTfHbRDSTgtyqwBD
         wdyGc+Ih3FrQIedCX1bpzdSjvfY2DTlJkO7AsiNBW8gNo2bNRipbHpVAv5pdKGnaoJBR
         H2zp5G/5EpzeDwdgEdYcwcvjAXc8L73FDUqV8jWutoLKOrbCZxed389aijvriUHIX6cL
         2hUE1CO9eOozBP55HtOE1JCkZppZ7uaftUDBqkayjg3FQOZwjJUKmLvRgfflFslyWSEf
         DhiRKgR4Uab9fv1S1nqYyrJFI5h+QqOjTTbB4pVRZA87ZX3qeTtSDrD5ChHx76g8KtlU
         n48g==
X-Forwarded-Encrypted: i=1; AL+hErEGg28FKb1MPH0gUqeVDs+v7zCqQ4PCUETN/kRdS+rvxg36NpvXDAvXZ/wY1TmNNUeg6vSq@lists.linux.dev
X-Gm-Message-State: APuU4Z+C8NXp+PkyY1KLH4KYj7rvV4xqGAlfLqdLMT6I8GkZ5oiR9sps
	6CAlhwvlUK/2dXBwHQ/BR2/WPxNJoGDTgY2Pfq3PbM2EDmsuF3lDkZGq/4LdR4esNihubIPO2yC
	pxhdSw1L9Z1oeE0o7cLxUpWm/7FE0U14=
X-Gm-Gg: AZFdTZdj38DHShhVjMxoyYxILQDjflYFeFeW9sKm5eZ8uFIWczoiD/hKR7NfUgdRvbf
	gaXmfcWZ3NLfJgU5vommOxGWrvibUUolzTsNtLF9PmOthf9dVKokOoPtB0+tQD94DdoACMADuz/
	uyBsKq7najuT76z8PLjnNOAhsWg3VfwJJNaPfb8VpXoNmqUuUlyhW+08xnIf7qsVRCLiQzkyPgl
	1bbKcGszuu+HrOKkF4D2Amp6Q1beFdjYwb4DoFSdejVA6vtwMja95qQZmu8FN4vHmbnBgNqzzLS
	IFZuGS+WEvo6CJ4mMcTSSatKWBP2ZhZhS8TP1hIfZNdWrcbKjV3EAqsonslfjQaowyh49jAt9xL
	onAZdQRyQWLxo9lE1jYWjzlejbuYcnNov9M7NHM+UoVHaGCfscnlFinrLwWACI/I4vCpkAA==
X-Received: by 2002:a05:6402:13cb:b0:6b5:709e:2196 with SMTP id
 4fb4d7f45d1cf-6ba37ec43e9mr26435670a12.40.1796156538030; Tue, 01 Dec 2026
 12:22:18 -0800 (PST)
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
 <DN8V29K4KGG4.DIS2Z9VGT34B@gmail.com> <CAOQ4uxjjRWmUuSVP8fx3H+=QBY_x789eXBg1N8EotJF8_V-dSQ@mail.gmail.com>
 <DN9NOW6XVVRI.3M8UC7677DWI@gmail.com>
In-Reply-To: <DN9NOW6XVVRI.3M8UC7677DWI@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Tue, 1 Dec 2026 21:22:05 +0100
X-Gm-Features: Aa3M54oj-d3LyFAUqnwRz3v0K6CKB5ViQpEOtQPfU_NHy0JGK6AEFsEDF3p4gq4
Message-ID: <CAOQ4uxiyTc1z9HZSAapcmwA-QaZi9FMFBOu5i6D0JU7Cv=G1ig@mail.gmail.com>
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

On Tue, Dec 1, 2026 at 8:51=E2=80=AFPM koraynilay <koray.fra@gmail.com> wro=
te:
>
> On Mon Nov 30, 2026 at 11:54 PM CET, Amir Goldstein wrote:
> > On Mon, Nov 30, 2026 at 10:25=E2=80=AFPM koraynilay <koray.fra@gmail.co=
m> wrote:
> >>
> > ...
> >
> >> > This is exactly what I was looking for.
> >> > PROJID is only singled out in one place (here) when defining the mac=
ro
> >> > and a comment above the macro explains why.
> >> > From this point on the macro describes a trait, which has a very cle=
ar
> >> > meaning, without mentioning any specific flag.
> >> >
> >> > Good job, bot ;)
> >>
> >> Yes, though, when trying to change the current code to use it, I'm not
> >> liking the name too much, since it seems like it's a subset of
> >> FS_XFLAGS_FSXATTR_MASK, while it's actually not, since
> >> FS_XFLAGS_FSXATTR_MASK does not include PROJID.
> >>
> >
> > IDK, you can try _[GS]ET_MASK
> > it's a more accurate description.
>
> (definition reminder:)
>
> /*
>  * Writable xflags used to check and convert from masked request to unmas=
ked
>  * request.
>  * Includes FS_XFLAG_PROJID because masked requests use it but unmasked
>  * filesystems that support fsx_projid don't know about it (because
>  * FS_IOC_FSSETXATTR has no FS_XFLAG_PROJID bit).
>  */

If they don't know about it why don't we strip it?
This comment does not explain this at all.

Let me try:
/*
 * xflags that can be changed on a filesystem that does not support masks.
 * The VFS converts a masked request to an FS_IOC_FSSETXATTR style request
 * for such a filesystem, so these are the writable xflags of that interfac=
e.
 * FS_IOC_FSSETXATTR has no FS_XFLAG_PROJID, but it can change the project
 * ID via fsx_projid.  A masked request selects a project ID change with
 * FS_XFLAG_PROJID, so it is allowed here and converted to fsx_projid.
 */
> #define FSX_FSXATTR_SET_MASK \
>         ((FSX_FSXATTR_MASK & ~FSX_RDONLY_MASK) | FS_XFLAG_PROJID)
>
>
> Which of these do you think is better?
>
> FSX_FSXATTR_SET_MASK
> FSX_SET_MASK
> FSX_UNMASK_CONV_MASK
> FSX_UNMASKED_SET_MASK
> FSX_CONVERT_SET_MASK
> FSX_COMPAT_SET_MASK

FSX_FSXATTR_SET_MASK is ok.
None of the other names make much sense to me.

You could consider FSX_FSXATTR_MODIFIABLE
named after FS_FL_USER_MODIFIABLE.

I don't think it is better than _SET_MASK, but I could live with either.

Thanks,
Amir.
