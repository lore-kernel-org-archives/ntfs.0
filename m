Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796508531;
	b=TA9BolvzW1Wg2SkNILWlPH8k71KG0i35NNfGpoDLzYImEEhN0s8tMHD0YWL3AQWmk1Fl
	 Ntb/e9hYwaQopaBTJ+ByeoDfrf93LoGs8Sd6C57rOnangNf6QH/6rCx5tq/0usfcTUB+z
	 LL66lH7AQedYMCgyqCmm5yQl1cxQU3+4F7kLAFSX4Pf7IrLfUm1Wn4q2fy9pTjaCqw1Wq
	 nWbUsnVaP0ncpFhrgmOmFVeAaQKKMhst8EHdIo76A9tw0rjLTNCbKwA+VLWDriRUS2xVm
	 rzn/KNq0hBoK9E4K1EYvpCI3Yi8BoK8i/TrjwOsN1mWhL6vrZ7ngSjKVLo5mwlj/ODQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796508531;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=a0s3vy7M6q+gZoko2sCSgqUcf2jv+OLAJVX5USVpWjc=;
	b=oJiuE1xoUO/hb8GLMAWwx6WqrHOSxokt5fxCC9lcn4l9RH4dDRtjSdL6pBcQzalc9g/K
	 2z7qbxuzRIplLJuh/7otrouUKTZLTVrQZph4NzQvjrSqNmCGSOrFzu2ejslpdfsyi4+0o
	 w0YV6n7a99IqMarvsMIv6UwftGq8aa63clMn+CMt6XpVactEPHSwq2mCvR+6ueB3M/kqH
	 l/XkVR/iJw2AH4wakM4/GfqJaiK1VM6bDu8w4Jty9XdGiQMcWEC8oB3FX0z1cFe+AMIDd
	 L3skYKp8XrZIESMtTdb19cXH9DdqPMLip/E+X3v0GkGMQxeRMfx7snDFsslZDyVIbfw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v+oefsMz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7EF9606A335
	for <ntfs@lists.linux.dev>; Sat,  5 Dec 2026 22:08:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7EF9606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v+oefsMz
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6baa6f27904so2685835a12.0
        for <ntfs@lists.linux.dev>; Sat, 05 Dec 2026 14:08:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796508529; cv=none;
        d=google.com; s=arc-20260327;
        b=LLDS6MQgHTiUFQYZq2HyyDDh+uJmzsincm3zcdMfTjKp22ZJXQ4GtPg98QuoYDgowT
         EqGi7g+QLg0gsi5FJ7Ix6xXK3tOw6AEn97omFLtxxOnL5P20Y0xIFvIhGOQVrTQ4FP7J
         WYMEF3fyZ3EXekOkMTuthWa8mU6gUMiG8b9/PEkSRhQiM5FUg4DYoc9t74/J509olAWB
         +YroAOkhHnHeRmWJMO191k6hb8F6FgE1OxXnyv5F6HeNYd+lCt5K5kL89N5f74K15Qnc
         rW1fPKM6hdFlQHny40NESfYFni/Z/7NCpc7aXZw8/6VqYX4zY3Az702771karDLIxGkf
         yYig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=a0s3vy7M6q+gZoko2sCSgqUcf2jv+OLAJVX5USVpWjc=;
        fh=6IveMFuUdRett52mjFt8FGJfgN20LSCmUfXzWdmLUgI=;
        b=EcRUviZE2owkGMR9qs8Z4poTkDSjl0zd1EK/YRQinyVlfvnBgG6oyZitcX89SLaGu1
         wpyqM2PSD689zDy+Kf/9C2aEKUPQDhHrgQrLtkl4dnaZNuJIgz5cJ/eoc8P2nk3CCIWV
         sPmW6p31HBxBgsEHPKYE/Q+TNmZSua1kLe+No040c24Q7uvfX7rGYbmeAhI7meBHzKX3
         r3QOjCFs5F9WxLyqo890o6d/INz1zzi4XLPqmIxlLjt1DIRWnJdBtay3O20U2LF0cQ20
         wH/zn7Ch0w+qgrg8LZ6WDWL0hus+doL8rZxQSvDdhbuwIpo7OwaxETQMLpw2UOhRJJaV
         H8qg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796508529; x=1797113329; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=a0s3vy7M6q+gZoko2sCSgqUcf2jv+OLAJVX5USVpWjc=;
        b=v+oefsMz11g5ucVKY/zoqtIp7W41wrXq+g9QUGwf6UUZ73V7MlAkHiChj6ShGL+/ii
         Jv2KxC5d5fDFYaYnpPwEwgxjGYPKiiKANIZDLIk90JtzgiaQ3atVdL8zJ5nAj77843TU
         SBIOzIsxzz5Qnr697vmZzJvgupy9XxXVRgf/UOyLtfoTdWwlscoTOdxKuFa0cM/btyyG
         51bD2235qM6FSv8U939uE+84GB+6iA5u/Bm/d+R8BoRyQUW5tEIsMwdEYXsfde7d/n5D
         xJCvGrNrb1PEJJehzYKr0dSAXxVWWkFPXspQ7tKWLIwPTdtIqrgHmbRKVDLiIkunMax+
         NjYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796508529; x=1797113329;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a0s3vy7M6q+gZoko2sCSgqUcf2jv+OLAJVX5USVpWjc=;
        b=HestcAxg0sFS7qD/81eEjlFVZzgPgqs/x22v/hloMv6WUCZ6DkhjC5w5RLnXPLr0Ow
         uCEQzVf3yLJkUr5FATWGtDsBKrjtqitkcwqPJVnwYzQFuU94MNq2YiLJi13IFkU8DWcg
         tbO4CVt69+gfpqz+cKCaYjt0efDWPeC3g5t1OmjVx2Zrkkc26iy7Xr8zcgP0PZupTwt1
         FKvAR+4JhqjPCrgP9RoqfBbYnbBxbIYOCudtu8YTn3bM/lg05RXRwLpxBUkH7bUZnqgY
         KhGdB0O5DZlkFZ9kgHHwpnHrpsEs+7m1uabKy/6us0xEhI23WhbuPrWnKeZ5IMkDbdz+
         Cd+w==
X-Forwarded-Encrypted: i=1; AL+hErFhlq2XXUkaLUoP0TzB2uJBEoaXAjLNEQhkxgAbQ+4FRLb9wtYm4+bZSOota1P9bJZNht6C@lists.linux.dev
X-Gm-Message-State: AB4q+uFQKuM9Z4ddrqM4Mv+rHbmLAs/Ol7LBVV6ija/8F7Xt1eH7wQhD
	Gp+7rLlv68nJzsIWLI02VLf7oy79/CuF2H0mzNdMPb9WWexDB48QMNQwS1KSUmGp2KPQggeaWvD
	HqRekVLw2XsT+FQcGraZhCdlxQKoEcBU=
X-Gm-Gg: AZFdTZcJ8TMjAFP0HT+ETJsxTHkgXkPJ1c10Aq+TuuCJkdhtGC9lBQlT+sAuibk6X1S
	JdykYAsSOaMop4/KKb/MZBuTRlWlxKj/emhTw7CRJFYfeyf3HVb3sWSL7f35xWI95JuBEKQmYYl
	I9dOZzLvlP5/uyN4qE5ekwne/DSqDMiEPgqiYPEX3tmvh12zPKsE+VbtAs4IjNJPsXIM9itZRAb
	M7dVE1cEBNdxO3Oq7IqiIR490e5tGsChBpElESyB2p2wZo4pWmD5xlo79Ei8gHXrHc7D5JU2z0a
	cjxH/iJMybWMhT5N5pRm322BVKT6V4xiKWGufkLqJjniCynak0+2D4BEoRJbuWOe4erot1afEV1
	VEZlqDVu9bWjU1Hkr+27VGr9QiJrk5dMaHX+aEsbT6wE9HhDNtYXKnA967sIR6gS48ZpWYw==
X-Received: by 2002:a05:6402:13cc:b0:6bc:31f7:146a with SMTP id
 4fb4d7f45d1cf-6bcc116162amr3675642a12.26.1796508529156; Sat, 05 Dec 2026
 14:08:49 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-8-koray.fra@gmail.com>
In-Reply-To: <20261205142411.164484-8-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 5 Dec 2026 23:08:37 +0100
X-Gm-Features: Aa3M54ouEBnKni2hlDx95e96ZUnkM9KYLY79cedlxR46ZW0G-RMpVAcBimORig8
Message-ID: <CAOQ4uxhX6jOwMJ=NEi25QvUG2Rb4LVg2zFO7nKqYLDUoB1SR8A@mail.gmail.com>
Subject: Re: [PATCH v5 07/12] fs: add missing FS_XFLAG_PROJID xflag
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

On Sat, Dec 5, 2026 at 3:25=E2=80=AFPM koraynilay <koray.fra@gmail.com> wro=
te:
>
> Add FS_XFLAG_PROJID to the UAPI header and include it in
> FSX_FILEATTR_MASK so file_[gs]etattr() with AT_FILEATTR_MASKS can
> advertise, set and clear the project ID using masks, while keeping it
> out of FS_IOC_FS[GS]ETXATTR and non-AT_FILEATTR_MASKS callers.
>
> Add FSX_FSXATTR_SET_MASK to specify xflags that are settable by
> file_setattr with masks on non-masks filesystems. This macro is then
> used to validate input xflags in fileattr_set_from_masks().
>
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
>  fs/file_attr.c           | 32 ++++++++++++++++++++++++++------
>  include/linux/fileattr.h | 12 +++++++++++-
>  include/uapi/linux/fs.h  |  6 ++++--
>  3 files changed, 41 insertions(+), 9 deletions(-)
>
> diff --git a/fs/file_attr.c b/fs/file_attr.c
> index 8b9785447e72..7bfd7651d1d8 100644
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
> @@ -208,6 +210,13 @@ static int file_attr_to_fileattr(const struct file_a=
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
> @@ -290,8 +299,11 @@ static int fileattr_set_to_masks(struct file_kattr *=
fa,
>                 if (fa->fsx_extsize !=3D old_ma->fsx_extsize)
>                         new_rw_mask |=3D new_xflags & FSX_EXTSIZE_MASK;
>
> -               if (fa->fsx_projid !=3D old_ma->fsx_projid)
> -                       return -EOPNOTSUPP;
> +               if (fa->fsx_projid !=3D old_ma->fsx_projid) {
> +                       new_rw_mask |=3D FS_XFLAG_PROJID;
> +                       if (fa->fsx_projid > 0)
> +                               new_xflags |=3D FS_XFLAG_PROJID;

Where did this > 0 come from
All other places including fileattr_fsx_ok() treat this as
if (fa->fsx_projid) or
if (fa->fsx_projid !=3D 0)
if you want the uglier version of fileattr_has_fsx()
which I anyway suggested to convert to use fileattr_fsx_ok().

Other than this nit, nice readable patch, so:

Reviewed-by: Amir Goldstein <amir73il@gmail.com>

Thanks,
Amir.


> +               }
>
>                 if ((new_xflags & FS_XFLAG_COWEXTSIZE) &&
>                     fa->fsx_cowextsize !=3D old_ma->fsx_cowextsize)
> @@ -326,14 +338,14 @@ static int fileattr_set_from_masks(struct file_katt=
r *fa,
>         u32 new_xflags =3D fa->fsx_xflags;
>         u32 new_flags =3D 0;
>
> -       if (rw_user_mask & ~(FSX_FSXATTR_MASK & ~FSX_RDONLY_MASK))
> +       if (rw_user_mask & ~FSX_FSXATTR_SET_MASK)
>                 return -EOPNOTSUPP;
>
>         /* Do RMW. */
>         new_xflags |=3D old_ma->fsx_xflags & ~rw_user_mask;
>
>         /* RMW filesystems only expect writable fsxattr xflags. */
> -       new_xflags &=3D FSX_FSXATTR_MASK & ~FSX_RDONLY_MASK;
> +       new_xflags &=3D FSX_FSXATTR_SET_MASK;
>
>         new_flags =3D xflags_to_flags(new_xflags);
>         new_flags |=3D old_ma->flags & ~FS_COMMON_FL;
> @@ -357,7 +369,12 @@ static int fileattr_set_from_masks(struct file_kattr=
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
> @@ -443,7 +460,8 @@ static int fileattr_set_prepare(struct inode *inode,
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
> @@ -488,6 +506,8 @@ static int fileattr_set_prepare(struct inode *inode,
>                 fa->fsx_xflags &=3D ~FSX_EXTSIZE_MASK;
>         if (fa->fsx_cowextsize =3D=3D 0)
>                 fa->fsx_xflags &=3D ~FS_XFLAG_COWEXTSIZE;
> +       if (fa->fsx_projid =3D=3D 0)
> +               fa->fsx_xflags &=3D ~FS_XFLAG_PROJID;
>
>         return 0;
>  }
> diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
> index adb586e21fd5..8dcabbb294fa 100644
> --- a/include/linux/fileattr.h
> +++ b/include/linux/fileattr.h
> @@ -52,9 +52,19 @@
>         (FSX_COMMON | FSX_RDONLY_MASK | FSX_VALUES_MASK | \
>          FSX_DIRONLY_MASK | FSX_MISC_MASK)
>
> +/*
> + * Writable xflags for filesystems that don't support masks.
> + * The VFS converts masked requests to FS_IOC_FSSETXATTR format, which l=
acks
> + * FS_XFLAG_PROJID and uses only file_kattr.fsx_projid instead.
> + * Include FS_XFLAG_PROJID here so masked callers can use it to select p=
roject
> + * ID changes on unmasked filesystems.
> + */
> +#define FSX_FSXATTR_SET_MASK \
> +       ((FSX_FSXATTR_MASK & ~FSX_RDONLY_MASK) | FS_XFLAG_PROJID)
> +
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
