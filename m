Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795943574;
	b=0qbH+OkSJzefq5j4kw5MRBLmWRL84NxfiQFikKI2Ud5+r6yuwqdSj8h9ssh4OqZ19ncY
	 6PE5xe1nq14RG3A9npLFf0N2GYbw9WTDtYDRJJQKF/nogtSCVt4fApprejZU7u7GIpj+m
	 DyVuYbqolTzFzs6bbHUhmVicL9XdLMsK0HEY+Nn83jU9+6ncbch3FSgGRASjgAj22PNhU
	 PfypzHxJBA5dIPKepcBr3RkPd8BTP/1f2hM3crv7Ih3g3R/QoR/ZMSmO9EMvTfL77B/Xp
	 lGTltPfzfZUnjZ0E9mPSbfh0eG0tYci+NuIWOVpJy1D4vP2tHidGR7v//bX9Lor3xLw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795943574;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=UwnQsy88bGruDIYVm2dZ6+jjim4rqZU1tZckOU79DXA=;
	b=cLbytlzT6BOEeIZT8zmPdWZLjgJqefU7JYSrkQL57RpY9UxkvptFcpWLCt6TohliqiFa
	 dFYMR18cOwzbzuNcW/qww4m7Ndbp0NPrfiNo9wFLG3OL+Nd8CgYCyjAksaSa2Gk5tYNi9
	 jalSmbvh5Y2tQDuU1RZdojPfGF1wf2vhD+ofsW/o8s3B8pLeN1WuxixLoREwd6pYIn9Dn
	 UMIbEGL5W1MnBWwLNQAY3U2LnP01wlXFdXU7Rbf/M8ysNGu1xue2qTRLEqQTgJrB1Wjuw
	 pmSzvrfHEb/t8yTH+U1j6vkmm78fysoXLmwSUQdmEVocjG/0wCGEqB6zOomaaQhgifg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pMj6pl99;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D99A5606A329
	for <ntfs@lists.linux.dev>; Sun, 29 Nov 2026 09:12:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D99A5606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pMj6pl99
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b887ca9f5cso13548462a12.0
        for <ntfs@lists.linux.dev>; Sun, 29 Nov 2026 01:12:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795943572; cv=none;
        d=google.com; s=arc-20260327;
        b=KXFwhEdAoxXSos3d1PkNTpZJRMGMYxvjwSyqPjg18ZKiLv7fRf/2RzJpydA9IQnBBO
         U5edtGw4ZeSrvbZzVVm2HRywVomOhdD/fJhKz52omgdfOd8L2Vu+RWCVCpio+ouIK97p
         TpN18/8RyBrwZDP04yXPYKPnjSiGGAm9umZg175X1DzzNVlbtYVwHIywaslAPsX1PWdp
         YNtISGkzOO6K4ppOXgzJLGoYZXaXdZ7nLMoFyf5PELpcWF0C4rvfGj3BQxqOi9oNG6bW
         CVPfaALe1QXCpDxkJgwRk74DSLIZJt5PKDaHvKbAy07xjleto9H1nCY4dWHyiIMbbJSf
         WS+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=UwnQsy88bGruDIYVm2dZ6+jjim4rqZU1tZckOU79DXA=;
        fh=8Ff0+Y46RAya3cgAHVtI1b5QD9ZuCgPkRxlzIVKs19o=;
        b=LfxcLgcZRdRlrE00lrTwpJW2lRUtsLTwRdGL3dPW5NyAkea0M4J/DPXP/uAb4BioZT
         66BeHQ9vK3ORRLcqmZz2dgY/hs7p4/ulL8n4tEsmjX5Okf1ydLyjPAI7/4jKVlw9sKqA
         qwa646SQ868FdNkFw+H23oItBeToUpa8TI79dmJtMrebdvbAqn3Kl3lBD+chSss+ZiNq
         DWp/vM7AOc/c69K32CYGvZQKgWjo/Tps+E4GZmGEUNHUs51MCfPHQ47V2G4nS4e3he8A
         uftgNPHm7tLq6q+PCrrBQj0tNAbbY/2dIMcNCFFWgwrU9apzBXaSP6zbIv1ViZYtcWxj
         6sRg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795943572; x=1796548372; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UwnQsy88bGruDIYVm2dZ6+jjim4rqZU1tZckOU79DXA=;
        b=pMj6pl99chlf5LGfTiEh/bqoWIB6NWLyzVOkSIHkydWWNx34xjQ3RbANAWgBwCpv4w
         qnHtP9s8fRQef5dr4sqKg5lMFwNCGSHcPvDboVHB1aPy/ooYHRfSKJ42ao6ORtNk9VpC
         MXlOaSTp08To9i/xciCgnqmQZv66+TmIx5UTIAOokaq849DQC1XoxTeNDmCoquYWsbhe
         liNM+PBIPZdE4l471kHAE+1uNgeDk37GJZAE1p88zSxQKf+Q1mlUek4HlJvdUgw5+75F
         Aer3DkJCgJqgZ+2pFnYXYcQan7jwfvKze26ehi4faC2aRCe/r1snt+ACz5SKwDSYLmaR
         KPAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795943572; x=1796548372;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UwnQsy88bGruDIYVm2dZ6+jjim4rqZU1tZckOU79DXA=;
        b=AKfFOBNpAAaLa9/Ycv9eK6pPYjCb6mNN6g5JhIirVAEWYju9jgGnxYs4B0CsYaZWzz
         ZjoPEzCOjom9G8mRFzJQ9FkyQJ6qXnFk3tppAdPAg4XJUhThue3kcdZ2kEs6jq2ku740
         i0CyCI/ebOs+w4Ndlcy4nJnkOFmrvf5vYBP41UkZ8c6yb/qZaFpZALJBVb/pvFkZuu0d
         AoMQMcPxAnj2ngQJTCyTV71WJdtcete3yGiZHhNj4voMvASUT9uvtP7gbWc2fdesMVqg
         3Ez4zl8z5/vmHZsr7o2a9MROdeiqKqrb94rNrxl2iM6QSCgfVVQRfyR4OYPQb3JY9Ap5
         5IOA==
X-Forwarded-Encrypted: i=1; AL+hErFd+d1qr93HL72XpoaJ6T8kMHscvx4zeeEnsL3OHFqsVZGOe8PUwlnjXA5M0H73EJ79xoJa@lists.linux.dev
X-Gm-Message-State: APuU4Z/7wW3AySzK3fmewTtYVHSf3NOti2RlYYeq5p1LBI2es8mtYYQV
	GvpxwnNLYyaccTO2GNC/saLeABdG4VMKfgbOZh93/v3wXLAaB/bZ2jVODyLZoZitrYrkvLFGude
	7wFelIpI/F72qhYkQngYyRVH45lJxxYI=
X-Gm-Gg: AZFdTZdnbybHX1i1Ico9cmtcpOxlzxgwJs4dorhR38TEaGXWh2FolfPeqkX1qxVteEK
	LiNPROA28ENveYjc43RVOxv3cD2l8TVCMubQFwwPci26zMSrFdO65YxmKfp52uIke+2lwsHdeSG
	DH3TKAYHPyQN0a2+k1OgltYUWNP9oU2hdJPKeG9m+MjXNCUZsA/ImvoaBKQOgN2Y09E+f275o9t
	LMEkkKDWr05AeuzHOEBHQzAQggbI8bHNMmJwzCBmFDez6ipJGRcpRJ96WLTbHluCTUmuqv2HtiD
	s7jRxJCFdC0YlkVIqTsjWSNwemqMafekBTjyU9Bc5Gus+llJpTefADj4ll9ljDWMAoAcsc9K4Rs
	zn+3pbGk0lwjrwIAjBnT0qdu/gyNn3fxeTRuO1KoW1AW6ythBb3wmjKTqVy0N3xqLA1UzBiTBzL
	dJnqGWjdNnIDY3tJhs
X-Received: by 2002:aa7:d849:0:b0:6b6:e6a9:bf45 with SMTP id
 4fb4d7f45d1cf-6ba37cc0d05mr15287514a12.5.1795943571872; Sun, 29 Nov 2026
 01:12:51 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261129024233.2361718-1-koray.fra@gmail.com> <20261129024233.2361718-5-koray.fra@gmail.com>
In-Reply-To: <20261129024233.2361718-5-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 29 Nov 2026 10:12:40 +0100
X-Gm-Features: Aa3M54pjeJHxxAwBeb-ZLcmUKXSy9VxN5ZeKsuRbalKbX3nqGfUdWvqpdGNXJ14
Message-ID: <CAOQ4uxhDteU-jEoTk4UvXqPh-Jb3VJSo42BRMZMPo2tiU=yzNQ@mail.gmail.com>
Subject: Re: [PATCH v3 4/5] ntfs: switch to the new xflags fileattr API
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

On Sun, Nov 29, 2026 at 3:43=E2=80=AFAM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> Switch ntfs_fileattr_[gs]et() from the legacy FS_*_FL flags to the
> modern xflags (FS_XFLAG_*) fileattr API with masks.
>
> Assisted-by: Gemini:3.8-flash-high antigravity-cli-1.5.11

You know you are not required to add this tag anymore. Some vfs
maintainers would prefer that rather than specifying the model and
version of LLM to describe the how/what you used LLM in cover letter
or notes, which you already partly did.

I know how much extensive personal effort you put into this patch set
and for me this work is a great example of human+LLM synergy, but new
reviewers don't know that if the scope of "Assisted-by" is not spelled out.

So my recommendation is to drop it and add a small section in the cover let=
ter
about the essential role of LLM in auditing all the filesystems and all the
possible UAPI compatibility issues with legacy UAPI and internal vfs api.

Otherwise, this is a very clean patch and very nice reference example of
how to convert a filesystem to the new masks api.

Some minor comments below

> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
>  fs/ntfs/file.c | 109 ++++++++++++++++++++++++++-----------------------
>  1 file changed, 58 insertions(+), 51 deletions(-)
>
> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> index 50be49f4c913..34acf9333c41 100644
> --- a/fs/ntfs/file.c
> +++ b/fs/ntfs/file.c
> @@ -155,31 +155,38 @@ int ntfs_file_release(struct inode *vi, struct file=
 *filp)
>   * @dentry: dentry to report the flags of
>   * @fa: filled in with the flags of @dentry
>   */
> +#define NTFS_RO_XFLAGS (FS_XFLAG_COMPR | FS_XFLAG_ENCRYPT | \
> +                       FS_XFLAG_CASEFOLD)
> +#define NTFS_RW_XFLAGS (FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | \
> +                       FS_XFLAG_NOATIME | FS_XFLAG_NODUMP)
>  int ntfs_fileattr_get(struct dentry *dentry, struct file_kattr *fa)
>  {
>         struct inode *vi =3D d_inode(dentry);
>         struct ntfs_inode *ni =3D NTFS_I(vi);
> -       u32 flags =3D 0;
> +       u32 xflags =3D 0;
>
>         if (NVolShutdown(ni->vol))
>                 return -EIO;
>
>         if (NInoCompressed(ni) || NInoWofCompressed(ni))
> -               flags |=3D FS_COMPR_FL;
> +               xflags |=3D FS_XFLAG_COMPR;
>         if (NInoEncrypted(ni))
> -               flags |=3D FS_ENCRYPT_FL;
> +               xflags |=3D FS_XFLAG_ENCRYPT;
>         if (vi->i_flags & S_IMMUTABLE)
> -               flags |=3D FS_IMMUTABLE_FL;
> +               xflags |=3D FS_XFLAG_IMMUTABLE;
>         if (vi->i_flags & S_APPEND)
> -               flags |=3D FS_APPEND_FL;
> +               xflags |=3D FS_XFLAG_APPEND;
>         if (vi->i_flags & S_NOATIME)
> -               flags |=3D FS_NOATIME_FL;
> +               xflags |=3D FS_XFLAG_NOATIME;
>         if (ni->linuxflags & NTFS_LINUXFLAGS_NODUMP)
> -               flags |=3D FS_NODUMP_FL;
> +               xflags |=3D FS_XFLAG_NODUMP;
>         if (!NVolCaseSensitive(ni->vol))
> -               flags |=3D FS_CASEFOLD_FL;
> +               xflags |=3D FS_XFLAG_CASEFOLD;
>
> -       fileattr_fill_flags(fa, flags);
> +       fileattr_fill_xflags(fa, xflags);
> +       fa->fsx_xflags_ro_mask =3D NTFS_RO_XFLAGS;
> +       fa->fsx_xflags_rw_mask =3D NTFS_RW_XFLAGS;
> +       fa->has_masks =3D true;
>         return 0;
>  }
>
> @@ -207,11 +214,9 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap,=
 struct dentry *dentry,
>  {
>         struct inode *vi =3D d_inode(dentry);
>         struct ntfs_inode *ni =3D NTFS_I(vi);
> -       u32 allowed =3D FS_IMMUTABLE_FL | FS_APPEND_FL | FS_NODUMP_FL |
> -                     FS_NOATIME_FL;
> -       u32 readonly =3D 0;
> -       u32 linuxflags =3D ni->linuxflags & ~NTFS_LINUXFLAGS_MASK;
> -       unsigned int new_fl =3D 0;
> +       u32 linuxflags =3D ni->linuxflags;
> +       u32 rw_user_mask =3D fa->fsx_xflags_rw_mask;
> +       unsigned int new_fl =3D 0, mask_fl =3D 0;
>         bool forced_immutable;
>         int err;
>
> @@ -219,44 +224,46 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap=
, struct dentry *dentry,
>         if (err)
>                 return err;
>
> -       if (fileattr_has_fsx(fa))
> -               return -EOPNOTSUPP;

Something about this feels wrong, meaning that the filesystem should
protect itself
from getting called with the wrong fileattr and not fully rely on vfs
to do that.

This over trust is probably part of the problems you see with overlayfs
and also creates problems with ksmbd over ntfs.

We discussed at some point a replacement for this helper - I am
not sure what exactly it should be called or exactly doing and maybe
it even needs to WARN_ON_ONCE() if an internal caller passes
unexpected fa format, because this function now expects a certain fa format=
.

> -
> -       /* chattr passes the unchanged read-only flags back to us too. */
> -       if (NInoCompressed(ni) || NInoWofCompressed(ni))
> -               readonly |=3D FS_COMPR_FL;
> -       if (NInoEncrypted(ni))
> -               readonly |=3D FS_ENCRYPT_FL;
> -       if ((fa->flags ^ readonly) & (FS_COMPR_FL | FS_ENCRYPT_FL))
> -               return -EOPNOTSUPP;
> -       allowed |=3D readonly;
> -
> -       /* Case folding is a read-only, mount-wide property. */
> -       if (!NVolCaseSensitive(ni->vol))
> -               allowed |=3D FS_CASEFOLD_FL;
> -       if (fa->flags & ~allowed)
> -               return -EOPNOTSUPP;

It is very surprising to see this hunk removed when reviewing the series
backwards ;)

A commit should explain itself without relying on the reviewer keeping
context from previous patches, so the commit message needs to
explain why those protections were removed.


> -
> -       forced_immutable =3D ntfs_is_forced_immutable(vi);
> -       if (!(fa->flags & FS_IMMUTABLE_FL) && forced_immutable)
> -               return -EPERM;
> -
> -       if (fa->flags & FS_IMMUTABLE_FL) {
> -               new_fl |=3D S_IMMUTABLE;
> -               /* Do not persist an immutable bit derived from the mount=
. */
> -               if (!forced_immutable ||
> -                   (ni->linuxflags & NTFS_LINUXFLAGS_IMMUTABLE))
> -                       linuxflags |=3D NTFS_LINUXFLAGS_IMMUTABLE;
> +       if (rw_user_mask & FS_XFLAG_IMMUTABLE) {
> +               forced_immutable =3D ntfs_is_forced_immutable(vi);
> +               if (!(fa->fsx_xflags & FS_XFLAG_IMMUTABLE) && forced_immu=
table)
> +                       return -EPERM;
> +
> +               mask_fl |=3D S_IMMUTABLE;
> +               if (fa->fsx_xflags & FS_XFLAG_IMMUTABLE) {
> +                       new_fl |=3D S_IMMUTABLE;
> +                       /* Do not persist an immutable bit derived from t=
he mount. */
> +                       if (!forced_immutable ||
> +                           (ni->linuxflags & NTFS_LINUXFLAGS_IMMUTABLE))
> +                               linuxflags |=3D NTFS_LINUXFLAGS_IMMUTABLE=
;
> +               } else {
> +                       if (ni->linuxflags & NTFS_LINUXFLAGS_IMMUTABLE)
> +                               linuxflags &=3D ~NTFS_LINUXFLAGS_IMMUTABL=
E;
> +               }
>         }
> -       if (fa->flags & FS_APPEND_FL) {
> -               new_fl |=3D S_APPEND;
> -               linuxflags |=3D NTFS_LINUXFLAGS_APPEND;
> +       if (rw_user_mask & FS_XFLAG_APPEND) {
> +               mask_fl |=3D S_APPEND;
> +               if (fa->fsx_xflags & FS_XFLAG_APPEND) {
> +                       new_fl |=3D S_APPEND;
> +                       linuxflags |=3D NTFS_LINUXFLAGS_APPEND;
> +               } else {
> +                       linuxflags &=3D ~NTFS_LINUXFLAGS_APPEND;
> +               }
> +       }
> +       if (rw_user_mask & FS_XFLAG_NODUMP) {
> +               if (fa->fsx_xflags & FS_XFLAG_NODUMP)
> +                       linuxflags |=3D NTFS_LINUXFLAGS_NODUMP;
> +               else
> +                       linuxflags &=3D ~NTFS_LINUXFLAGS_NODUMP;
>         }
> -       if (fa->flags & FS_NODUMP_FL)
> -               linuxflags |=3D NTFS_LINUXFLAGS_NODUMP;
> -       if (fa->flags & FS_NOATIME_FL) {
> -               new_fl |=3D S_NOATIME;
> -               linuxflags |=3D NTFS_LINUXFLAGS_NOATIME;
> +       if (rw_user_mask & FS_XFLAG_NOATIME) {
> +               mask_fl |=3D S_NOATIME;
> +               if (fa->fsx_xflags & FS_XFLAG_NOATIME) {
> +                       new_fl |=3D S_NOATIME;
> +                       linuxflags |=3D NTFS_LINUXFLAGS_NOATIME;
> +               } else {
> +                       linuxflags &=3D ~NTFS_LINUXFLAGS_NOATIME;
> +               }
>         }


It's a bummer that email review has so much diffstat for what is essentiall=
y
indentation. Sometimes we need to accept that but I have a proposal
If you like it, maybe the diffstat will become even smaller.

      if (rw_user_mask & FS_XFLAG_IMMUTABLE) {
              mask_fl |=3D S_IMMUTABLE;
              linuxflags_mask |=3D NTFS_LINUXFLAGS_IMMUTABLE;
      }
      if (fa->fsx_xflags & FS_XFLAG_IMMUTABLE) {

[ no change here and no else ]

...
        err =3D ntfs_ea_set_linuxflags(vi, linuxflags & ~linuxflags_mask);

consistent with inode_set_flags(vi, new_fl, mask_fl);

Whether fa->fsx_xflags check should be logically in the nested scope
is a matter of taste. I personally like better the smaller patch which
is easier to review, but it is not a must.

Using linuxflags_mask instead of the else is definitely better IMO,
because it makes S_ flags and LINUXFLAGS handling consistent.

WDYT?

Thanks,
Amir.
