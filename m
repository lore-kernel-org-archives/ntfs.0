Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797089692;
	b=v56yfja6/Qz0yHzdASRy5U/cosk5qm3PedBDoHEBIQfPs2k2KoXhYap4IsHu7rOWq3TL
	 FiyyYNrzNgZOFrCnqIehZ9N6e30M56M3vaIshr/rkqt0sZzuy7wMGTA4brVnBhtiSI1Eh
	 YceJyZg4rve7dAzVsKRBLP2ZktzeYFUY2OiB3qk2K7NGIdySA7LBmgyCcXeMkayqyMX7m
	 dKb8ycL1gbDLJmXv4+hv/XPWYaOjPEXRsM8qFDzHrQgacsRwKZwlrXmJMNVd3InEpsLCr
	 SzAbYDQk2mrgLm/UkYuKLDV4+w4EfMIzjIG4g9vhYR0MMz0ZMuXx3Fb+kLfKFJznDMQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797089692;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9824nTEWXNpN63cpo8iwzU5DK+Mmr5QS6XUWf9W7cBo=;
	b=cRBI7TcKdjKf5I1EQJBV++nq8BPKV2Uq+BGVMa+4deyvCriIoFikh3bOCVCSbWEYtGik
	 2b4Fx1vOjv/YEDE43a6HvDm7e994jfKzXJG8wr8DbBSyTKcM0ee9MwI/tDDpSE+21yW8J
	 b8IzPrMDRK/W4THGK2W4iLiIx76OReoGsZuzkPgkrd87mPoSh+hmmqqXj4UamDkGSSLsy
	 jD9QbCw5YyhZCCQC0jveZ7bj0dhuLZzLEG/TkNmf++lE+WQEmzn/P+prI9BX/5h4ui93A
	 NqbLD9YuLjX/6aneW+Cg0mU/7UBSguWzquMw/7X3cgDYKwZ5EnO+ADcn2m04QlmKyjg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0mGBnCfV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC138606A325
	for <ntfs@lists.linux.dev>; Sat, 12 Dec 2026 15:34:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC138606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0mGBnCfV
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b8a2518f7cso2050541a12.2
        for <ntfs@lists.linux.dev>; Sat, 12 Dec 2026 07:34:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797089690; cv=none;
        d=google.com; s=arc-20260327;
        b=TN+GeDxGkWmEXDGgDHfmihv41qWBpIbctr+dowXM1FmK8hlbG8EG4PsEQx5bf8Fpg7
         7+Nx2h/AeU3N4+NiRzc43Y0JJCFy6mRgPJfmMTvlkR3Ft8cOe5a9p5XGygcAOrSGZ0bj
         BxTbO2Lq7HMLj6qm/8OGMR0qWclAM48cyYFMn2U88pg70qLAsAZVI3ASEpIuwTavZh8S
         ulx/AkDbYP+OeDQYVhRbiHEkwKg4Zm76RA8meN4iXr4Zi6cSo11cwn8Sr7U/qAzcE4NX
         DywmmSBqHc1r5zNxIu8pOHh+WKfnyp16hSXp7vx8VmzEXuX4II1e1sRni8AcamLkJ78W
         tBQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9824nTEWXNpN63cpo8iwzU5DK+Mmr5QS6XUWf9W7cBo=;
        fh=EH/Nfvystv7B/TXTBLiUAtcWQqEJYvJtVwVK/km3Sec=;
        b=XIdosNsvMB7AlNrUhkFnj/G156N24ITKfrO3AfX1dFxpe7veUFnERaIQ9DRmOGtT7t
         ybdeFbvPq7rQCNNctl1DuH67d8CEQ/arPQZHaN79TTSRTvWnc+wfv5I0mv6S0Vk6hLv3
         91mj5Es7fcTI10nYqwr2rlTzsNmCfli/x2ky5TM1i3eLGgc6ewU9GVB01k6T4rmUKxdV
         UxSn/HDd5lzSCajV4LZBuJywuR1AkQXre4tiDBvkFKcJQudFHtcJwiS+K1Z3mWXmW4tl
         p8HygzEg4Eb2Wt4yuVeVyUj67HH3PJHsn1uqSKgvQaX46eUBElNoGEyxVJVhxkRoFfd+
         U1vQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797089690; x=1797694490; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9824nTEWXNpN63cpo8iwzU5DK+Mmr5QS6XUWf9W7cBo=;
        b=0mGBnCfVT6sSMp3cfpjFbsWNf2s1FMeArkgp1pwsQQsAnrrhGP9/tpTYpDWhqr0GG5
         Qts0whoDJsvp7pc+/5rhNmqj8xI3Lhj4cyB3Ih+5TQsSeJyBFUuV+AXD1bTgb+/wvc9q
         lRQuE3+5Ov9iIIRf4QW1xh+DbKjxi73gBzubl7Zsn8dUagj0vJRhdNx3o/In8B9FmqYs
         5tGL9hy4/o68Rc+M0tyN16VH/e4DzOy+NyZZx2DEC9NPLfmzUAEjybhjThhZl2g5JuwX
         zz2nCxbgjaPfhWzpsWTD6rusaWbguy/LrVOUcur2TdorPLkDdVNq7ed2dnPA28UoRY2T
         qAbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797089690; x=1797694490;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9824nTEWXNpN63cpo8iwzU5DK+Mmr5QS6XUWf9W7cBo=;
        b=OthFjdund03sPQVm9jd3YyQAV9zPdpWcWQlNL1LEUxJyZk87Hy7DXEdmt8Dg3Pu8AS
         7rGN0c9z8ka/R4eBWMMzyfwpTnFoQ2FNAYvf3RVjJcCRITgDVX4r3DIiaiudw3qWRMqo
         GYYC/g7YTG52x4GWmZOe35cLndSwW5ugJEjjgUkudSYuFrcDs9MLP0sAXd2Tqpm+cw96
         ZTWvxva6ek2kXVyRNdqstDgDl23/nuevclrNvZMzN8YId3WWvRrYAJRmewwZ+6FOBIL3
         b6D5YrMaHnSI5ZMm5VzH8kjRj//aDVgRCWsG2TZGxQ06MMhJ2vjErN4hango5x6vBOcj
         9fSw==
X-Forwarded-Encrypted: i=1; AL+hErEfIaid24zI/tUwxebo5L1njDWmNaKyU4MgUKl/TUstyz+bzCKXAEAUQDAisEq0zQ5Lm1Ai@lists.linux.dev
X-Gm-Message-State: AB4q+uFJizxXIOgEm9J4iifrxjID5i90wtKV9EIhWr8h9QVGtPg1aZFx
	HT6xUrTvpaEyYS7lijgntvM5XH8z/t2V0eFF0krGuXihZIl2GwxyTd6dp8syoufFFfsGGOfUtuR
	k/M0GK7zRL5v5KYsIcVmPdOdptDo+lA4=
X-Gm-Gg: AZFdTZeL5zFonximDKtAVIddxzck8pXrHFgN9vwOlIaTSCTmdSJ5Om3Vgd+3A1+OZbw
	OvSUA2K4b21M+QD4sTmiS1/yw/0M0/PugffJXqPeYh1OqBUHzB9Jb0R2zRol0EU9LPZ/8z0YTxO
	atiIt7dXILGBtP24gxX0mlC0yUZpy/qDTCC92rrxQaU3eAKrnTYcdTzgjqdi52FmfEe8yfM61gz
	morpvDljwncz2a3fcd97TJfLQn0sumaVXg8AoYa+OLxJwnptxIaf9jLKSwW9ykqX8BnnL0lpxfn
	KxDNA12RkY4RzEcVnAJ21gY6k4GGfN6Hh0tZrNsDPI3Ng+2nKM0+MnAXW7itsUpZWwGNUcRT5Xz
	A4Rtqx/jJUFVAjUCAV4tEuvwv/mIVVCOvTLKTDlA0+Ct64iV98VEmgdpZOfVuqbGehOvsSA==
X-Received: by 2002:a05:6402:241f:b0:6c3:4ef2:dade with SMTP id
 4fb4d7f45d1cf-6c3c5ddb3b8mr593960a12.13.1797089689922; Sat, 12 Dec 2026
 07:34:49 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261209143951.211723-1-koray.fra@gmail.com> <20261209143951.211723-8-koray.fra@gmail.com>
In-Reply-To: <20261209143951.211723-8-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 12 Dec 2026 16:34:38 +0100
X-Gm-Features: Aa3M54qh7cbNCTyMaSLMzFMS4_UYJ5zu-IQk6qVrKF3kcysN_ocXreSItkJjaZY
Message-ID: <CAOQ4uxjhwWHYxX1Pi=ziJrY1OPVKkhPca_5AwOTTfV=65UaE3Q@mail.gmail.com>
Subject: Re: [PATCH v8 07/12] fs: add missing FS_XFLAG_PROJID xflag
To: koraynilay <koray.fra@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
	Paulo Alcantara <pc@manguebit.org>, Jonathan Corbet <corbet@lwn.net>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Miklos Szeredi <miklos@szeredi.hu>, Eric Biggers <ebiggers@kernel.org>, 
	"Theodore Y . Ts'o" <tytso@mit.edu>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
	Alexander Aring <alex.aring@gmail.com>, "Darrick J . Wong" <djwong@kernel.org>, 
	Andrey Albershteyn <aalbersh@kernel.org>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Lauri Gates <lauri.gates@gmail.com>, Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, 
	linux-btrfs@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	ntfs@lists.linux.dev, linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org, 
	linux-cifs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 3:40=E2=80=AFPM koraynilay <koray.fra@gmail.com> wro=
te:
>
> Add FS_XFLAG_PROJID to the UAPI header and include it in
> FSX_FILEATTR_MASK and FSX_FSXATTR_SET_MASK so file_[gs]etattr() with
> AT_FILEATTR_MASKS can advertise, set and clear the project ID using
> masks, while keeping it out of FS_IOC_FS[GS]ETXATTR and
> non-AT_FILEATTR_MASKS callers.
>
> In fileattr_set_to_masks(), change FSX_FSXATTR_SET_MASK to
> FSX_FSXATTR_MASK & ~FSX_RDONLY_MASK since FSX_FSXATTR_SET_MASK now
> includes FS_XFLAG_PROJID and unmasked requests don't have it.
>

This part is absolutely non defendable and non maintainable as is.

This makes FSX_FSXATTR_SET_MASK mean two things: the writable xflags
of the FS_IOC_FSSETXATTR format, which does not have PROJID, and the
writable xflags that a masked caller may select, which does.
The FS_IOC_FSSETXATTR conversion then cannot use the macro whose name
says exactly what it needs, and has to open code it.

Please keep one writable mask per API, the same way as
FSX_FSXATTR_MASK and FSX_FILEATTR_MASK:

/* Writable xflags in FS_IOC_FSSETXATTR format */
#define FSX_FSXATTR_SET_MASK \
        (FSX_FSXATTR_MASK & ~FSX_RDONLY_MASK)

/* Writable xflags of file_setattr() with AT_FILEATTR_MASKS */
#define FSX_FILEATTR_SET_MASK \
        (FSX_FILEATTR_MASK & ~FSX_RDONLY_MASK)

and use FSX_FILEATTR_SET_MASK in fileattr_set_from_masks() to check
the caller's mask.  Then fileattr_set_to_masks() can keep using
FSX_FSXATTR_SET_MASK, and the long comment is not needed.

This is the same split that I did for the flags in my fileattr-fixes branch=
 [1],
which I am planning to post regardless of your series:
FS_FSXATTR_SET_FL there is the flags counterpart of
FSX_FSXATTR_SET_MASK, so please name them consistently.

My branch takes your COMPR/ENCRYPT patch (reworked, with you as co-develope=
r).
Note that it allocates 0x00100000 to FS_XFLAG_COMPR so FS_XFLAG_PROJID
needs to be re-allocated.  The branch should also simplify the rest of
your series,
in particular the COMMON/RDONLY rules and the ntfs workaround for ENCRYPT,
which are no longer needed.

Please rebase v9 on that branch and let's make a few rounds of review
on github until I feel that the series is ready to continue bombing everyon=
e.

Thanks,
Amir.

[1] https://github.com/amir73il/linux/commits/fileattr-fixes

> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
> v7 changes:
> - fix regression from v5 that would make masks filesystems clear PROJID
>   on converted RMW operations.
> - (drop RVB because of this change)
>
> v6 changes:
> - move FSX_FSXATTR_SET_MASK initial definition to the VFS masks patch;
> - change `fa->fsx_projid > 0` to `fa->fsx_projid`.
>
>  fs/file_attr.c           | 30 +++++++++++++++++++++++++-----
>  include/linux/fileattr.h | 12 +++++++++---
>  include/uapi/linux/fs.h  |  6 ++++--
>  3 files changed, 38 insertions(+), 10 deletions(-)
>
> diff --git a/fs/file_attr.c b/fs/file_attr.c
> index 4bbba686ca3d..da149f79e760 100644
> --- a/fs/file_attr.c
> +++ b/fs/file_attr.c
> @@ -138,6 +138,8 @@ static void fileattr_to_file_attr(const struct file_k=
attr *fa,
>         fattr->fa_extsize =3D fa->fsx_extsize;
>         fattr->fa_nextents =3D fa->fsx_nextents;
>         fattr->fa_projid =3D fa->fsx_projid;
> +       if (fa->fsx_projid)
> +               fattr->fa_xflags |=3D FS_XFLAG_PROJID;
>         fattr->fa_cowextsize =3D fa->fsx_cowextsize;
>  }
>
> @@ -207,6 +209,13 @@ static int file_attr_to_fileattr(const struct file_a=
ttr *fattr,
>         else
>                 fa->fsx_extsize =3D 0;
>
> +       if (fa->fsx_xflags & FS_XFLAG_PROJID)
> +               fa->fsx_projid =3D fattr->fa_projid;
> +       else if ((rw_user_mask & FS_XFLAG_PROJID) && fattr->fa_projid)
> +               return -EINVAL;
> +       else
> +               fa->fsx_projid =3D 0;
> +
>         if (fa->fsx_xflags & FS_XFLAG_COWEXTSIZE)
>                 fa->fsx_cowextsize =3D fattr->fa_cowextsize;
>         else if ((rw_user_mask & FS_XFLAG_COWEXTSIZE) && fattr->fa_cowext=
size)
> @@ -283,7 +292,7 @@ static int fileattr_set_to_masks(struct file_kattr *f=
a,
>                 changed =3D flags_to_xflags(changed);
>         } else { /* if (fa->fsx_valid) */
>                 changed =3D fa->fsx_xflags ^ old_ma->fsx_xflags;
> -               changed &=3D FSX_FSXATTR_SET_MASK;
> +               changed &=3D FSX_FSXATTR_MASK & ~FSX_RDONLY_MASK;
>         }
>
>         new_xflags =3D fa->fsx_xflags;
> @@ -294,8 +303,11 @@ static int fileattr_set_to_masks(struct file_kattr *=
fa,
>                 if (fa->fsx_extsize !=3D old_ma->fsx_extsize)
>                         new_rw_mask |=3D new_xflags & FSX_EXTSIZE_MASK;
>
> -               if (fa->fsx_projid !=3D old_ma->fsx_projid)
> -                       return -EOPNOTSUPP;
> +               if (fa->fsx_projid !=3D old_ma->fsx_projid) {
> +                       new_rw_mask |=3D FS_XFLAG_PROJID;
> +                       if (fa->fsx_projid)
> +                               new_xflags |=3D FS_XFLAG_PROJID;
> +               }
>
>                 if ((new_xflags & FS_XFLAG_COWEXTSIZE) &&
>                     fa->fsx_cowextsize !=3D old_ma->fsx_cowextsize)
> @@ -361,7 +373,12 @@ static int fileattr_set_from_masks(struct file_kattr=
 *fa,
>                 }
>         }
>
> -       fa->fsx_projid =3D old_ma->fsx_projid;
> +       if (!(rw_user_mask & FS_XFLAG_PROJID))
> +               fa->fsx_projid =3D old_ma->fsx_projid;
> +       else if (!(fa->fsx_xflags & FS_XFLAG_PROJID))
> +               fa->fsx_projid =3D 0;
> +       /* Strip PROJID now that we've used it, old format doesn't have i=
t. */
> +       new_xflags &=3D ~FS_XFLAG_PROJID;
>
>         if (!(rw_user_mask & FS_XFLAG_COWEXTSIZE))
>                 fa->fsx_cowextsize =3D old_ma->fsx_cowextsize;
> @@ -445,7 +462,8 @@ static int fileattr_set_prepare(struct inode *inode,
>          * namespace. Enforce that restriction only if we are trying to c=
hange
>          * the quota ID state. Everything else is allowed in user namespa=
ces.
>          */
> -       if (!fa->has_masks && old_ma->fsx_projid !=3D fa->fsx_projid) {
> +       if ((rw_user_mask & FS_XFLAG_PROJID) &&
> +           old_ma->fsx_projid !=3D fa->fsx_projid) {
>                 /* Caller is not allowed to change the project ID. */
>                 if (current_user_ns() !=3D &init_user_ns)
>                         return -EINVAL;
> @@ -490,6 +508,8 @@ static int fileattr_set_prepare(struct inode *inode,
>                 fa->fsx_xflags &=3D ~FSX_EXTSIZE_MASK;
>         if (fa->fsx_cowextsize =3D=3D 0)
>                 fa->fsx_xflags &=3D ~FS_XFLAG_COWEXTSIZE;
> +       if (fa->fsx_projid =3D=3D 0)
> +               fa->fsx_xflags &=3D ~FS_XFLAG_PROJID;
>
>         return 0;
>  }
> diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
> index 164d8273d5a5..8dcabbb294fa 100644
> --- a/include/linux/fileattr.h
> +++ b/include/linux/fileattr.h
> @@ -52,13 +52,19 @@
>         (FSX_COMMON | FSX_RDONLY_MASK | FSX_VALUES_MASK | \
>          FSX_DIRONLY_MASK | FSX_MISC_MASK)
>
> -/* Writable xflags for filesystems that don't support masks. */
> +/*
> + * Writable xflags for filesystems that don't support masks.
> + * The VFS converts masked requests to FS_IOC_FSSETXATTR format, which l=
acks
> + * FS_XFLAG_PROJID and uses only file_kattr.fsx_projid instead.
> + * Include FS_XFLAG_PROJID here so masked callers can use it to select p=
roject
> + * ID changes on unmasked filesystems.
> + */
>  #define FSX_FSXATTR_SET_MASK \
> -       (FSX_FSXATTR_MASK & ~FSX_RDONLY_MASK)
> +       ((FSX_FSXATTR_MASK & ~FSX_RDONLY_MASK) | FS_XFLAG_PROJID)
>
>  /* All xflags supported by VER1+ file_[gs]etattr() with AT_FILEATTR_MASK=
S */
>  #define FSX_FILEATTR_MASK \
> -       (FSX_FSXATTR_MASK)
> +       (FSX_FSXATTR_MASK | FS_XFLAG_PROJID)
>
>  /*
>   * Merged interface for miscellaneous file attributes.  'flags' originat=
es from
> diff --git a/include/uapi/linux/fs.h b/include/uapi/linux/fs.h
> index d402db1a2254..337bb00b0e64 100644
> --- a/include/uapi/linux/fs.h
> +++ b/include/uapi/linux/fs.h
> @@ -236,8 +236,8 @@ struct fsxattr {
>   *              suggests a preferred extent size for new allocations. (i=
n/out)
>   * @fa_nextents: Number of data extents in the file, read-only. Filled i=
n by
>   *               file_getattr(2) and ignored by file_setattr(2). (out)
> - * @fa_projid: Project identifier. Used by quota systems quotactl(2) to =
group
> - *             related files. (in/out)
> + * @fa_projid: Project identifier, value of FS_XFLAG_PROJID. Used by quo=
ta
> + *             systems quotactl(2) to group related files. (in/out)
>   * @fa_cowextsize: Copy-on-Write (CoW) extent size hint in bytes, value =
of
>   *                 FS_XFLAG_COWEXTSIZE. This value suggests a preferred =
extent
>   *                 size for CoW operations. (in/out)
> @@ -294,6 +294,8 @@ struct file_attr {
>   */
>  #define FS_XFLAG_CASEFOLD      0x00040000      /* case-insensitive looku=
ps */
>  #define FS_XFLAG_CASENONPRESERVING 0x00080000  /* case not preserved */
> +#define FS_XFLAG_PROJID                0x00100000      /* project ID */
> +
>  #define FS_XFLAG_HASATTR       0x80000000      /* no DIFLAG for this   *=
/
>
>  /* the read-only stuff doesn't really belong here, but any other place i=
s
> --
> 2.56.1.dirty
>
