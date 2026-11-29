Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795960642;
	b=vdx4wh4J2cVcD66SufMfO8fvgkvrQGiaibUnGrjARE1N9paNJr32EfTotFdJZqOIRxbx
	 uq3+0wVgxi3lmdIb74sW2lkmqSEgpo+QGQzJnGOyF7Px3akojkpdzsN9gC+KXLAAlVrOo
	 N5ovLwgVmft5xdXaaKKvIkzF48aQ2SWn5pGlMxnSKxySstZRNGYzxHqpvtewADldoR9l5
	 ZKigd6ZisIqL0yTjEUIimE8mJ3nitxU3pJ9dTqP0mXZVFSKbGzm9NF3OlZAz3i+Va1TU+
	 cOXMiIuLt2YjjbsAfL9rl7qKQdghUsLy7c0cbkp3vmORWfAfPmUzJtWeYMKQAnQzzqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795960642;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=HJsl7e0YnWCTeV5rS8milg4a40CL+IpzAZCckGsC1+M=;
	b=eIoCZimbXmDA8CP87icPUfIilacvrmNfQd5qdakEhpVJGIOWmgnkumNO/E9OvhdOxZuX
	 Z4MouIWrKcqFgCMZOQeNd1FaH3jZ+tuJoIo/JQhslvmGik1prNYbho68r1BFH+J2grzWF
	 eBP41KPJFXFdq30oaiE/9K8LNTkNJyCR1nBpY2vf/CDpflvrD4oIuidn5gkGWUhY9Vx7M
	 ag0N5ZQc/Z3XEKTPk+HQuJKLY7ARcIpXsgMj1tmLAymg9LAGjgM2VvhIFKvxtJ9tyCSGz
	 nypGZGOYA7Ufb063IunrQqdjLPQP0uC3U1WghWPqzkYlyluqdfx2cAbkLbn/QfmYv3w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EIckcY77;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96C57606A32D
	for <ntfs@lists.linux.dev>; Sun, 29 Nov 2026 13:57:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96C57606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EIckcY77
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fd5so7890401a12.1
        for <ntfs@lists.linux.dev>; Sun, 29 Nov 2026 05:57:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795960641; cv=none;
        d=google.com; s=arc-20260327;
        b=PlNzgcQozC4v1yVpasnlT5XtYrQI3IMsTV173F6HKWAnmCGwjRkcYBh8yfGU2UYspA
         23iQHpwizisEHjitRKmIQABLo4NVSjgmL9XU6LHthUC4m55vFk29vMnoatalcron0aZt
         wtL1sT70gJmoP0i0I0DP8eRG+4gC7zfw/NQ405gp2VJ+YC5shKORWC1R7/ks2eALJyNU
         GZiE0i0qo5B9uPkADYIEjtXF0BGcBmVnXnlCBlmQGnsLJOC0KHwy2yrnZZgR+23nR7Hq
         Lg9pWvtQ/LKigE4BhO6YwKfQVNdoMG3tNqJuJbIfTF4Yiy4087aXI2fVpebk6DOhCwan
         +aFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HJsl7e0YnWCTeV5rS8milg4a40CL+IpzAZCckGsC1+M=;
        fh=30Ku82dikLgq97T0s6cIO1EdsZLiVMzEpCKCrmSVxoI=;
        b=CPY0C4IolIeqTPwIhh9kzJ2aiOTF5RPMokX/kUgYh2ovvz5TriiMjppHkQ3OSLUFya
         nlk1OAIwAeHJslb4ZY+dUIGF9rsUdQbDu5iE6GGJPm1SXT8MkKXYMp8P/g2c7WODbX7O
         1ecBOnTuzxGKqo+xrpyaYL9LxiK91xdGD0TBdlu4l5p+RszH2a/C55rHrJ3+HarSsoQM
         tvR5vyhAmCIeHRFuT69VYGPJ6xZl53uqcUvbIEQ3iq3dAAqY1c0iHWDKQYzt8hrgmkYN
         WKmEm/AGqnut7+kV51GHTTixESgi5M7mpM/Dm4LphRBBIuzFgP7Y5ieuARQZGtvCVkC4
         r8hg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795960641; x=1796565441; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HJsl7e0YnWCTeV5rS8milg4a40CL+IpzAZCckGsC1+M=;
        b=EIckcY77usT4KAwFxHa4QP630JSof6/8+ztUr4fdyPWAmtC/8luXK5RG0fBTYhyuRq
         h33+OQByqgZhZJy8U2YO0c/GNMgw1/EE7ZSK3ju1JvBWZgngM9IhfCcKtMflNoEvHKPG
         +mYYHRLS1uC3M7N3rXg4VsOfop7uhxAcNZ2qROqZPWxcWPmDl0e6afHj277JLbWJWk+A
         80HtJ1TvPwbD0mxLfSYaL1zD26ppMUxtY+IJ0mhtFJD9YgZ5QfaAFGzOPJIt8/twRuIg
         O0I3cZtXS0UF51b16HVDzmiMCUsFvUTuDQj3ivgMbB0peZrg9EvvDrnEc0SGz6HAPxKe
         0Qsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795960641; x=1796565441;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HJsl7e0YnWCTeV5rS8milg4a40CL+IpzAZCckGsC1+M=;
        b=sT7sCdz1oilgQpxk0xEgSIlKYYx9ofsjr64w7CXCDubpx9ZRqnfDejNlntDMHsGGOI
         4e9vAPDVvoEGAiQQlHR5OjQej4yfMZd+F3ltq2I9apxuW+NyhUtpdfCN+XngYNX62se7
         wSGuPMdpWzwO4DY9yFCCu0W2t9A9eLT+QiHcTIWoXOCJ3D2YVrbUTN0DnaYbX4KtmL+T
         L00bCS9qeU/dnvRKxvaLh23g2tJmPv6XCbvdtVq2sLLzagf21tIcXBym6czQz/QKOVBX
         2vR5Ohs1EkPb8BXBYfjiNk6EG7QxD4hXiU4WyjssTZalghBClZilNlNWgnRQxjzIYSsb
         RCKw==
X-Forwarded-Encrypted: i=1; AL+hErGtlI2RFAKXJbpiyI7gziHG+h0lOg4h/eVfxq5Ylw+ymf37bJelDWn18bUJHTuOnkIFMHvR@lists.linux.dev
X-Gm-Message-State: APuU4Z/BgWtJML4XQKAh7y0f2i1O6wyJUFTTcMvCxS7M0BEkslMExJeq
	nF7FbBjknFfwrsBQk+1U0PO9GJoE3bAPSHsLIYtIeksYHcu6838XWsB3B6WwToF/ySID/Sg2sPd
	lwRaxE4mWVwFmWQEToBzT8/I8VrQAmmw=
X-Gm-Gg: AZFdTZcZigidbFrZ/iiJNgPgVJqf2RCZOEov7xCSu/+izo/P0DJvBCRRPwUNudlsJ0l
	6aDILCydGVryuRAcdTPTzWZqctHT1dbnWYTnBSRpraF4K8YfRIHrBgsq71gcmh05yzzbkxKRLoK
	7PH1/3ukfbWoQTqPHo6wb1SQe/iJL3ITN1JnYMwLHz/xNr/n3oUgk5t+eD/UN2t9I92GPo6u2Gv
	9HcMNEgt80iEP5yspAxB0DLltp7We5+Q2unVs6r5QQY2Lco1y4QrdIUlX2unm1dVnl39v3Rpc9f
	OGPmDyWpDMFnTeA7y6jLVpFfW5gYecrg7FVEEt51CGOOz2LQxR/iiRWpdncX2IEUTJTfa5PN29H
	AYJE813JPnptRAwJ8llIvtUtYiOZf/k560o+SP28h4Kmw7sBjQdAzeVZXtUhc/oyacASIkw==
X-Received: by 2002:a05:6402:1cc3:b0:6b8:7816:8735 with SMTP id
 4fb4d7f45d1cf-6ba37cc09f1mr20377394a12.3.1795960640584; Sun, 29 Nov 2026
 05:57:20 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261129024233.2361718-3-koray.fra@gmail.com> <20261129131024.92875-1-lauri.gates@gmail.com>
In-Reply-To: <20261129131024.92875-1-lauri.gates@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 29 Nov 2026 14:57:09 +0100
X-Gm-Features: Aa3M54oCMbgFN2NfTgTyoNApo8YYPTVG3vsoCrBfZWsG7k91DlDQfzcMcW86CyM
Message-ID: <CAOQ4uxjP+RoLg15gnijBUE666fvK3WJW+-=GgVOjZSSMSwuyRw@mail.gmail.com>
Subject: Re: [PATCH v3 2/5] vfs: add xflags masks to fileattr API
To: Lauri Gates <lauri.gates@gmail.com>
Cc: koraynilay <koray.fra@gmail.com>, Namjae Jeon <linkinjeon@kernel.org>, 
	Hyunchul Lee <hyc.lee@gmail.com>, Jonathan Corbet <corbet@lwn.net>, Eric Biggers <ebiggers@kernel.org>, 
	"Theodore Y . Ts'o" <tytso@mit.edu>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
	Alexander Aring <alex.aring@gmail.com>, "Darrick J . Wong" <djwong@kernel.org>, 
	Andrey Albershteyn <aalbersh@kernel.org>, Miklos Szeredi <miklos@szeredi.hu>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, linux-btrfs@vger.kernel.org, 
	linux-xfs@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, ntfs@lists.linux.dev, 
	linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 29, 2026 at 2:10=E2=80=AFPM Lauri Gates <lauri.gates@gmail.com>=
 wrote:
>
> On Sun, Nov 29, 2026 at 03:42:30AM +0100, koraynilay wrote:
> > +     if (fa->flags_valid) {
> > +             /*
> > +              * Assume that if the filesystem supports masks it suppor=
ts its
> > +              * writable FS_*_FL flags via FS_XFLAG_* and fsx_xflags_r=
w_mask.
> > +              */
> > +             changed =3D fa->flags ^ old_ma->flags;
> > +             if (changed & ~xflags_to_flags(old_ma->fsx_xflags_rw_mask=
))
> > +                     return -EOPNOTSUPP;
>
> I would like to ask for a change here before v4: let FS_IOC_SETFLAGS
> keep working for flags that the rw mask cannot express, instead of
> failing with EOPNOTSUPP. A sketch and the reason follow; would you take
> something like it?
>
> I ran into this assumption while putting the may-share flag from the
> FIEMAP thread [1] on top of v3, in a series I have not posted yet. The
> flag is read-only, so it is reported through fa_xflags_ro_mask, which
> the VFS fills only when the filesystem sets has_masks. My series
> therefore sets has_masks for ocfs2 as well as xfs. On ocfs2 that broke
> FS_IOC_SETFLAGS for six flags it accepts today. Five have no FS_XFLAG_*
> counterpart: SECRM, UNRM and NOTAIL on files, DIRSYNC and TOPDIR on
> directories. The sixth is COMPR, whose xflag from 3/5 is read-only, so
> it can never be in fsx_xflags_rw_mask. Each set failed with EOPNOTSUPP
> (QEMU, v7.4-rc1 plus v3 1-3 and my series); without my series all six
> work.
>
> ocfs2 is only the first case. Of the filesystems in v3 only ntfs sets
> has_masks, but ext4 (DIRSYNC, TOPDIR, JOURNAL_DATA, EXTENTS) and btrfs
> (DIRSYNC, NOCOW) have the same kind of flags, so neither could set it
> without losing chattr for them. COMPR on btrfs is the case Amir asked to
> footnote in 5/5 as "RW only via SETFLAGS": with masks, chattr +c would
> fail the same way, and the footnote would no longer be true. With the
> fallback below it stays true. FS_IOC_FSSETXATTR is not affected, since
> it has never been able to set these flags.
>
> The sketch, against v3 2/5: when an FS_IOC_SETFLAGS call changes a flag
> that the rw mask cannot express, give the filesystem the full
> read-modify-write request it got before masks. The check quoted above
> can then never fire, so the sketch removes it:
>
> --- a/fs/file_attr.c
> +++ b/fs/file_attr.c
> @@ static int fileattr_set_rmw_to_mask(struct file_kattr *fa,
>         if (fa->flags_valid) {
> -               /*
> -                * Assume that if the filesystem supports masks it suppor=
ts its
> -                * writable FS_*_FL flags via FS_XFLAG_* and fsx_xflags_r=
w_mask.
> -                */
> -               changed =3D fa->flags ^ old_ma->flags;
> -               if (changed & ~xflags_to_flags(old_ma->fsx_xflags_rw_mask=
))
> -                       return -EOPNOTSUPP;
> -
> -               changed =3D flags_to_xflags(changed);
> +               changed =3D flags_to_xflags(fa->flags ^ old_ma->flags);
>         } else { /* if (fa->fsx_valid) */
> @@ static int fileattr_set_convert(struct file_kattr *fa,
> -       if (old_ma->has_masks)
> +       /*
> +        * A masked request names only flags with an FS_XFLAG_* counterpa=
rt.
> +        * FS_IOC_SETFLAGS changing any other flag (e.g. FS_DIRSYNC_FL) g=
ets
> +        * the full request below, which the filesystem handled before ma=
sks.
> +        */
> +       if (old_ma->has_masks &&
> +           !(fa->flags_valid && ((fa->flags ^ old_ma->flags) &
> +                                 ~xflags_to_flags(old_ma->fsx_xflags_rw_=
mask))))
>                 return fileattr_set_rmw_to_mask(fa, old_ma);
>
> With it, all six ocfs2 flags set and clear again, and nothing else in my
> xfs, ocfs2 and overlayfs checks changes. The cost is in the contract: a
> filesystem that sets has_masks must still accept a full, unmasked
> request from FS_IOC_SETFLAGS. Every ->fileattr_set() does today, because
> has_masks on set is new in this series, but the documentation in 5/5
> would need to say so. The other way I can see is to keep the masked
> request and pass the unmapped FS_*_FL changes beside it, which needs a
> second mask. That seems like more API than the case needs, so I would go
> with the fallback.

I didn't look at the sketch, but I agree with the request, it makes a lot
of sense and for the context of FS_XFLAG_BTIME, it will also allow simpler
conversion for all the filesystems that only want to advertise read-only bt=
ime.

w.r.t describing capabilities, we need at least three different properties
instead of the single has_masks:
- filesystem can report masks in get
- filesystem can accept masks in set
- caller has specified masks (AT_FILEATTR_MASKS)

The single has_masks in v3 is probably the root cause of most of the
reported v3 overlayfs bugs.

With those properties, I think it is simpler than your sketch:
ocfs2 can advertise read-only flags in get without accepting masks
in set, so its legacy requests are passed as is.

The long term goal is for all fs methods to be converted to deal only
with the canonical masked format, so they don't need to carry legacy
code and all conversions will be done in the vfs.  A fs should accept
masks in set only when all its writable flags can be expressed with xflags,
which may require adding new xflags first (e.g. DIRSYNC).

Thanks,
Amir.
