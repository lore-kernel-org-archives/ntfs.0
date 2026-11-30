Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796072687;
	b=JYq4CkAazr8f2Le5twFseAv9jOmRiheoZsdmx/du4OJQNNFW1jxzoDbxlktYCZRgYZll
	 g5RTLAA/tzf8IdR3NzJ6K/Ls3+xk+YWZYxfRmACl8eUqTMCgOwFaIXOXWGmbZSimuX9eM
	 DdLZeYCTK5gbYr6rXXEIvaizM43tMjddng98Y6atWKuLP8oiX90jCIa6cq6SgJ+mdm8xT
	 tR/739mkEmDlWrwkbgaYiYUwDfFs/iosdfa/SFl2UpcuMrWP6bSFwcy+OKG8TcxYKOD3W
	 S4XY5Riw4IiRlQ4jWm4xcI7jlb9seT8tuDeSaeKPkVXvcWI24og13j+BsSwywlBdKqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796072687;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Jr5ZTV74xxpdP+cgdC97dO1ONHRJmgjcxaje/hqOZkQ=;
	b=i5SZPZn7c0+STo2nKccFy73Q8XHz6+++j0hW3Uts5v7Yaxk97bks+iSOWE/LHBN/A2Fa
	 TFUGGrHYGoiXw2DLSNF6Q3MJJFQZxveAQPo0X9XnqCuQJH48GeCuIdlucO+ICliE45FQx
	 KFaABDpkfzyAFoDf0BdMJJ+fjgINVeLFR/rL6ZMvFMXJtMxiyIPWFDrXPYOTLCJPTYzv9
	 SoLBc6WP6rqgItw8w3phbG5QrNWinNcWmzuIM1vuQGje9DhOmH9T/Z5H73BBNVLpEyGOi
	 rZVAzkMIO6aO1AKYuDRbJeYtBiNGCh9m8hKI/KHpp92Z1mTsf4bk11rIWbixtsYkc/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AdOo9e73;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E2D0606A332
	for <ntfs@lists.linux.dev>; Mon, 30 Nov 2026 21:04:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E2D0606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AdOo9e73
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b596afb4c5so13050308a12.1
        for <ntfs@lists.linux.dev>; Mon, 30 Nov 2026 13:04:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796072685; cv=none;
        d=google.com; s=arc-20260327;
        b=pzzKtGaxt6T/EhHZtJeH5j2+mZjblbFy6/Q8Xt+oejeJUHUkj30Atg4vDn6Yy3oCgn
         lmFYcvmD5I6cV8QAHO1hGIL5ZZ+YJUYt1TY40bNAinGlY7Z0Qtu11nk/eEoHxuXYHE6h
         5H0AlYTYJelsPA7E4rmQ+wk9Jqijf07zm02HqtP3aSYWh8tgS6Xv7bW144FrIM+MQzxE
         077KWfpZHzBWxp/pG4OcXFDWPfzFjIM1b+Ddln4pYfE/ldYrk/O2PAj3cm8a1k+fLtGN
         WSo4y52ZkKk7It2s7nLujvx1lWjkVvtQuljIq2F4c4rFb3JjcjqL73ynjrhpdVs7bJF/
         ROHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Jr5ZTV74xxpdP+cgdC97dO1ONHRJmgjcxaje/hqOZkQ=;
        fh=T/r1PbzFArb2tAdgN9K9RiJgYbzlE0XwqQ83bhbrgR4=;
        b=Slm4fUU7m0Yef51G8qgjDxSiP8o0KFAazUBl5BaS/nDOdTN5Bj7SVwIt2yVglKdrA5
         ZY1u53/1XCuhr4jagbwQQeiLqClzDsH9FiRdnFtO+tajcY+Il0+eaSOQUVZW1ZfX3M+q
         U25rxokFpAM6aHvxNObJn7ZafjjvhnOyAM8H1b5c4jirJQpyLZe+wN7Dnu0KVpLnp+fJ
         d9vrd7fIo39a08go8szrfJbJY+u9k+Vzar7Os9e2HBCjDr0QdwmJSWcvmvSR33ssWFIJ
         wWEVNgOc8hVhwqa+iW7GfjBtJti+6YYS2UWXEvT7wZHpr46u96HaFO91Q3MoFUNImVbY
         827Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796072685; x=1796677485; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Jr5ZTV74xxpdP+cgdC97dO1ONHRJmgjcxaje/hqOZkQ=;
        b=AdOo9e73fPa+evXzZGYF3c09hE6IK4EQtNsLDxaVCQllA3u29uUiXQJUDFHU4Wf/yc
         pjm1Z0nFHwz8q2STeFwt5luSw/5rgd8/HETYJxv/ERZEZtztsEZ2a7ZgBJRnhy01JK1A
         VBK99o9FDLYCS8KEdRrgOPosVWtvsrmYqHEK/FNRONkGQsDQEdI/fygnUvhW2iQl1fl+
         eH3nMPLiRDuTeP0XPC/qmMNO0nEujLRMKMBKFY0ebYhL50b+G/M4OkLj0aL7TEWrj42i
         ad/ekz26pJVuxQpKar1RUXCJv4XMfEDeW+791hAH+Pk5b+GhxhbCHlYeNDjTtFFxnbY+
         N6eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796072685; x=1796677485;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jr5ZTV74xxpdP+cgdC97dO1ONHRJmgjcxaje/hqOZkQ=;
        b=X/2txzKVWtISp9cYZOOxVjq0gd4wK4WG8P1WNv1G8eVKi12qXuftAFA9Y2GMVe40qC
         +brf7fkoU9IOFwQvxW4w8Qo5huo8C/U69rBCAIOd72n3zZJXcbJh2XIdZy3Hw1LpXZRY
         uzjFkJzOBZd9A5Nv/+/YW8NuptmqfAs4YjWAGn2ywveyiEVXdtVeF9+yN46JoqDF4FiE
         nMT7bNg/SfYMS24aA+Lu6/nY2bX3CL7Zbi5VvCWanWRnKynj9ncdftWNot3qWOnvf7CX
         CWFi6/O5+vhdk7/gdNoISkVd4zasaLV0txR3SWVqJ1BSc9cF8LRdCyi4IEDAx4PAd7q7
         chgA==
X-Forwarded-Encrypted: i=1; AL+hErE0GEbniZC1V9z9y+BW3vkr4JRZXZ51s7gEGbbOoNi72YkIlBu8IE+0nJLmr7GP3KuWWwkX@lists.linux.dev
X-Gm-Message-State: APuU4Z9s/A1WDmUt9uelaBtHs15s2ZsKo6osVp4LAcaZRatELf/dzqh9
	en30AmzeOcURGvwBZPDRLEf9In0z4C0ILU8cL9MyrnH/aDv6MbyAyMQhT8yI4pxThPXf9zTZfYk
	fngs4gEDrgfJBSCmS90+LxXicMEq3+no=
X-Gm-Gg: AZFdTZcTaEtvV6jBm6RjJo0dNj7wsghA77luD3m/up3cMnZhNuNaDbx6JoNScl0ha9V
	HXJkjBmGo7fxJjjbsobLFDhZOY5VushMuQgEATScfk6lwj+ERu6q/E36zXc6Jc+gPqY4EQCHNgc
	hcmtVsGgroIXpbv34ROHzDQaTr2t0u80s7xG79yhWO5DLL96LXqnBArQIstiy5C3IYISI8Thi/z
	0xU37zixGDSAmzDoY7B9OV9v3AmUPkQsGlSVgofZU1sMgHAHkCebTiCsc8Q5KtKKS/6qzSTTV3F
	ZR4cR5zUrG840cRJPFojSIvHO1DPlwKeLtUL/kLoWpjVNIOd8hudXKkkxHPVc4zp2sydgHBjGfq
	1zzlLzOtgsnJQtUdXV0Xk/tYN1kp8Ddwqzz1PJgKZJk7sYJl9b5aEQ3ozeVj3z47QmRF+UA==
X-Received: by 2002:a05:6402:42c7:b0:6ba:bdfe:e46e with SMTP id
 4fb4d7f45d1cf-6babdfee623mr17967235a12.44.1796072685313; Mon, 30 Nov 2026
 13:04:45 -0800 (PST)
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
 <CAOQ4uxjaUDL3psCOP0Lekrr-RoLL1j3g15OZNUWPaZ0EAo_YbQ@mail.gmail.com> <DN8PW80456E4.2VGKHJYNQRGJX@gmail.com>
In-Reply-To: <DN8PW80456E4.2VGKHJYNQRGJX@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Mon, 30 Nov 2026 22:04:33 +0100
X-Gm-Features: Aa3M54oM4FVK_jlgEZpzwsMu3Hf5id-wXwtWl2sRd7yfV_963rQO7N_K2Z5jRbI
Message-ID: <CAOQ4uxg-WYz6zu8LZbVrgBfS7rJx0hMeX9tZkLQ=WnYznjfOkA@mail.gmail.com>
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

On Mon, Nov 30, 2026 at 6:22=E2=80=AFPM koraynilay <koray.fra@gmail.com> wr=
ote:
>
...
> >> >>>
> >> >>> For PROJID, personally it could also just be put in FS_XFLAGS_MASK=
, my
> >> >>> concern is that it may break programs, even tho fsx_xflags is alre=
ady
> >> >>> expected to grow (as per your 276e136bff7e ("fs: prepare for exten=
ding
> >> >>> file_get/setattr()")).
> >> >>>
> >> >>
> >> >> I am too concerned that this would break programs.
> >> >
> >> > Hmm, I'll ask the robot a bit about solutions to this, but...
> >> > what about adding an exception for PROJID that it must never be set =
in
> >> > fsx_xflags and only used in rw_mask (so for chattr -p)?
> >> >
> >
> > I don't think this is the answer. Let's see what the bot has to offer.
>
> So the bot said that keeping PROJID outside of FS_FILE_ATTR_XFLAGS_MASK

Don't you mean the other way around?

PROJID is in FS_FILE_ATTR_XFLAGS_MASK and not in
FS_XFLAGS_FSXATTR_MASK?

> is the best solution, and suggested adding
>
> #define FS_XFLAGS_FSXATTR_RW_MASK \
>         ((FS_XFLAGS_FSXATTR_MASK & ~FS_XFLAG_RDONLY_MASK) | FS_XFLAG_PROJ=
ID)
>
> to be used in the code/docs.
> I'm not sure this is the best, but it would simplify reading the code.
>

This is exactly what I was looking for.
PROJID is only singled out in one place (here) when defining the macro
and a comment above the macro explains why.
From this point on the macro describes a trait, which has a very clear
meaning, without mentioning any specific flag.

Good job, bot ;)

> Also, could we change FS_XFLAGS_FSXATTR_MASK to FS_XFLAGS_FSXATTR? (and
> so also FS_XFLAGS_FSXATTR_RW)

This reduces readability considerably IMO.
There needs to be a clear separation between the
flag macros and the flag collection macros (traits if you will).

> And I'd also change FS_FILE_ATTR_XFLAGS_MASK to maybe only
> FS_FILE_ATTR_MASK, so it's not too long.

Losing the FS_XFLAGS_ prefix is not good IMO.
I did want to offer a change to FS_XFLAGS_FILEATTR_MASK
to be consistent with the rest of the collection/trait macros.

>
> And at this point, we should consider all _MASKs to be frozen and only
> expand FS_FILE_ATTR_MASK, with the exception of converterd FS_*_FL
> flags.

This is something that we can definitely document as a guideline -
use the latest v1 syscall uapi for new flags, with the exception of
xflags for existing FS_*_FL flags.

However, a filesystem can only report a new flag after it has opted into
masks, so if a new flag requires converting many filesystems,
it may not be realistic to maintain the freeze rule.

Hopefully, the work on the may-share flag came just at the right time
to allow for the ro_mask exception, so observing the guideline for
new read-only flags seems doable.


>
> so:
>
> FS_XFLAGS_FSXATTR would have the ones that are in right now + all new
> FS_*_FL converted ones (same for RDONLY and COMMON, etc)
>
> FS_FILE_ATTR_MASK would have all FS_XFLAGS_FSXATTR + all new ones
> (MAYSHARE, BTIME, ...).
>

Yes, it sounds like we are converging :)

> > Isn't PROJID in FS_XFLAGS_FILE_ATTR_MASK, but not in
> > FS_XFLAGS_FSXATTR_MASK?
> > Is there more to it than that?
>
> Currently it's set like this, and there shouldn't be anything more to
> it.
>

Nice. Looking forward to v4.
I hope I have some time to rest before, but probably not :)

Thanks,
Amir.
