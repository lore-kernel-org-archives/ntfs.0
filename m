Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796501371;
	b=zFwZ83fhYKm49x9CSXtL4h1z4Ic8nkoNpFZl3FSasrz/T55/6UQjMUUwqZ1Ind/hggNt
	 I0qkSNQTy5IucO2OeFCgKb4VjqSFX+RoXejBdaMqE2l7e0ezdaxfDJ3Fy+0cB88DtFy2/
	 meE15V9Bmoj9z3JSaLYwZtaHwts2HG+0+OO//siTjsZOcGeJI69bNVdXl3qDQxdD6sZQJ
	 Dgj7ZbpDv/BabO50aFp1ku2v+UHQJb1f13EshLdNwVrr6oDXJmldfWP3DsXzWgNJGHBzk
	 NMpJ73XLe+gfzy1/WhwwoCeEaReJ5fJ2LWRAOwluc375dWEB0Q/v0TWiZXPVvq/JrtQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796501371;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=58rqVUTUEaN8+PO3BaDZj7vl5G/Pt6fW+CEp8L6kQ+k=;
	b=gmw2wxsK7AoU89B2HZ2MzkT1+s4O74na1y3tVzuSb8SX0Nlz23PKzYDSlUD072xRBDcW
	 hB3e5eiBU8oy6aNxwKEp/Ehz3gKRRW9VaqwZPri35beL/exZ0tFxtp/E0Pa0mxeBiNx7H
	 BZ7tN+KyrZ42J0MHZYo56Bsh/5gERzqt0/nJt5IxlqvRdSUPrVdaT5wM9Xd5GKwFk1h2T
	 AJt+iosT1igxXFFpVBVHQQvndZycQ3PPrM3uM/XBJGQ5HqSUaDAUnDIYwnjWxJTuVqLV0
	 VA6pgV5EV8fh5mTG5DosSVw9fzaytNZcQrd6/uWHsryyBcKM79owoxoYEVLDVt9DADg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JHjFYZNU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69853606A31F
	for <ntfs@lists.linux.dev>; Sat,  5 Dec 2026 20:09:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69853606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JHjFYZNU
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b87a240de3so2267278a12.1
        for <ntfs@lists.linux.dev>; Sat, 05 Dec 2026 12:09:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796501369; cv=none;
        d=google.com; s=arc-20260327;
        b=LujDOnovMuJ9+sWm7rv8zMYNV9upWPqPkcQoLlx709iNMJuIdtY9PEj6C9DNnXuB6b
         uG5iqww6631ubp6dzQggYS8WVMTorAyECXuVV7WRnWHRsMV5E+4l5CuYJ0ijyIUN/OGC
         eW4CecphAJZGt5FDkb6eS0dPZ0Ze++N3TCazOkbdUT6BHJYGTTM6iv3NiZIGB+eM/3Ri
         8zizDQrkab8wGAfBe9AWnVYbdNisBdztyOJ7Ra7HwDdp9wCui2PUHQqXRY5oabEbqM6L
         1murVqmnjXjFypzzeQv2LPytwvt/QHDs59/55q+5DjW0hCoKo0PYz6vG/IQ97t6+4TqV
         P2pQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=58rqVUTUEaN8+PO3BaDZj7vl5G/Pt6fW+CEp8L6kQ+k=;
        fh=TfrSqC8m/PV2tV5dGyunAnInXGsHy2EupLt2j2GxBuU=;
        b=D16OoTSvhXiFPbEhV6MwfhjqBtyp4OmEnXWsoux1PnD+ACSIWkeVXASvLJf9pUp5Z4
         2MKbO30QwbGn09aeRSIR62ORLIHwonk53Qpgt2MoEtoygV+qdtoTp/r8FvPb8Z9+gcUv
         Av2BbM0iJlSCyOaqMc9tIbi+lp+7xSV1xl2ddTIJFFO8NmBMdSjz9Z+wGkkF1c7jRO3s
         4jkXaM3kDPkoylhobghZOYps/GXCc28KwrrZ2nWMynRg0VyZkSCuympPqO5HhSFpoNrD
         3jsz+5HeCyGooqRtTnwUr5cW+cvcwpfo0NDLOFnm5FdxTZc33fvsK39sgOKsSLS2eCo8
         46dQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796501369; x=1797106169; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=58rqVUTUEaN8+PO3BaDZj7vl5G/Pt6fW+CEp8L6kQ+k=;
        b=JHjFYZNUU6Ioo4B87ADF1fBCh98BSauPMljjh7T4f5SU+hOEYB7ucAC6b7X8nhEflf
         lN0jThjXdney+x4NAxBbiEyz6fKwYXvY26rJY02ebjb2E7zzjJnoxXimig4nWeUFhrBP
         m+CAHbRDnCpG5LnNC/846V2uXfX8B9HXETyu0cDxvDBNWsXMTkzwm8Pw932zRjSBdQmw
         ZTPRQjpokSd8bYfNZqfvJcbnFSe6x8E7QcEs7qzhZhhyIPRaSlYGv0Aidm/goypUbNd4
         AoWezhU0rEZrBcWa3ANe8K07L7xwKQdsHKHxmX15e7vpZ3Vh+BMo8yilpGmD0uMfW6pZ
         hPfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796501369; x=1797106169;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=58rqVUTUEaN8+PO3BaDZj7vl5G/Pt6fW+CEp8L6kQ+k=;
        b=1kvSh5jJbduekg4mq2QSOZfb3t2/aAKw18A/QvMukI/NaLVMPcX+t+e2Vn4tGDLxfx
         1GZphMSKIIteNtLHOoaXbceIlCEHwobthUX7NNB0c4JBoVFot4ZtIeOKlHtlofBDIsXq
         0qFEL2et8Xne3ZrryvT9M2o6sZ59+bnsnDLBVsMiow65JI9dqlvGAhTcOPejTiDX/G8h
         4jgPnRL8sqyMMwkgketSXVJlFn6a3uZctCw7UOLhpgZR+qhnYEFUr17IxkpWw3NztH1E
         t6X8I2WMq8BtR+ErNrEHt25Bc2AKMPMgRyov+cCbpJJgJbY7NwdEYWjrVLj+UWPHnccb
         8dSQ==
X-Forwarded-Encrypted: i=1; AL+hErGtTCE7OLc+yZcKBm+vKvd3mkI6XlK929b8NL/nTM8ONL593yhSg0gSeRcBWul9U6c0mESl@lists.linux.dev
X-Gm-Message-State: AB4q+uHKD+77IomZvwODQSLCZaG2dkoJpSVKIJZNAqU8aspTFlfFRRD4
	ETqM2ENHx8Nx1tX80e9iTszSoLCufK+9UlBoz2aUYNuVOtGwsnn4iPaNG0823VrkFod6ft2w4An
	QY75xlT+fUnnjD92xG6obwyrBam4fwzk=
X-Gm-Gg: AZFdTZeK1QxC8+9ksR+3jFAfsh/X7uzqokW1cdc1tyjFBdfKij63siL1mOGgu9pDYWB
	PQ3QoYbi7iCkQGKzNYwoXQqTqEpVNAf7lIkKkoOIbe7WVY/X1zhU22/hWQGZkPACDEbWkgeTf4i
	5Y6GHBrHgvf1CjIaHqbCVAY8zDQ6pQeJDXb3eck9QhT0FE3YohKoTqrj7aqN0cQTIfPLj2i7wMf
	Yu/Hsb0NwGE1izvix2XP7eI4Pmb1LVt3uyMfx+ibsZ549g906a75ZOXFt4EkH0EiCSML9Eqikop
	S3Ceo/JiwbgzQjWgWkvLRYakgDRh1otGtLFRJozutW9LDstPOLV5dBPQ7z+1aab05eJ33bVKUSD
	VWvRnw2GtzM7z2/gjSZo9Wz4q7syWl9MJKm2cYfGn0OfzF49KxPDkWX7BFLo3JQz8Pnu2Sg==
X-Received: by 2002:a05:6402:13c8:b0:6b7:6c8:70d5 with SMTP id
 4fb4d7f45d1cf-6bcc0bf5855mr2969415a12.3.1796501368577; Sat, 05 Dec 2026
 12:09:28 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-3-koray.fra@gmail.com>
In-Reply-To: <20261205142411.164484-3-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 5 Dec 2026 21:09:16 +0100
X-Gm-Features: Aa3M54onRNw4KwrbC67I1VpFXaSbEK4zei7NcfKHHJJ2XK_vZ22jrj-187ID4eE
Message-ID: <CAOQ4uxgfm6kqvGvDAXx2KtV43gKMcMmyDudAcCDeW_eod9iQ=A@mail.gmail.com>
Subject: Re: [PATCH v5 02/12] fs,overlayfs: rename FS_XFLAGS_MASK and shorten
 other internal macro names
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

On Sat, Dec 5, 2026 at 3:24=E2=80=AFPM koraynilay <koray.fra@gmail.com> wro=
te:
>
> Rename FS_XFLAGS_MASK to FSX_FSXATTR_MASK and make the internal xflags
> collection macros' names shorter so the code that uses them can be
> cleaner and more readable.
>
> Add an explanatory comment for FS_COMMON_FL/FSX_COMMON, FSX_RDONLY_MASK
> and FSX_FSXATTR_MASK, so it's clearer which xflags they include.
>
> Also add FSX_EXTSIZE_MASK to avoid long lines caused only by OR'ing
> FS_XFLAG_EXTSIZE and FS_XFLAG_EXTSZINHERIT.
>
> Don't touch the names of the actual xflags macros as those are exposed
> to userspace so they can't be easily changed.
>
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
>
> Sorry, dropped Reviewed-by: Amir Goldstein <amir73il@gmail.com> because
> I added FSX_EXTSIZE_MASK.
> (Wasn't sure if I could keep it or not)

As long as you say what you change the re-review is easy so now
may restore my RVB thanks.

One comment though

fs,overlayfs: rename FS_XFLAGS_MASK...

lose the ",overlayfs" prefix please - it's out of context and
a very robotic thing to do.

The commit message is NOT a list of changed subsystem

THIS is an fs: change. As such it can affect several filesystems
it happens to affect only one (overlayfs)

Thanks,
Amir.

>
> Thanks.
>
>  fs/file_attr.c           | 16 ++++++++--------
>  fs/overlayfs/copy_up.c   |  2 +-
>  fs/overlayfs/inode.c     |  2 +-
>  include/linux/fileattr.h | 34 +++++++++++++++++++++++-----------
>  4 files changed, 33 insertions(+), 21 deletions(-)
>
> diff --git a/fs/file_attr.c b/fs/file_attr.c
> index 0f2975c9b7bc..cc1621d3b710 100644
> --- a/fs/file_attr.c
> +++ b/fs/file_attr.c
> @@ -102,7 +102,7 @@ EXPORT_SYMBOL(vfs_fileattr_get);
>  static void fileattr_to_file_attr(const struct file_kattr *fa,
>                                   struct file_attr *fattr)
>  {
> -       __u32 mask =3D FS_XFLAGS_MASK;
> +       __u32 mask =3D FSX_FSXATTR_MASK;
>
>         memset(fattr, 0, sizeof(struct file_attr));
>         fattr->fa_xflags =3D fa->fsx_xflags & mask;
> @@ -122,7 +122,7 @@ static void fileattr_to_file_attr(const struct file_k=
attr *fa,
>  int copy_fsxattr_to_user(const struct file_kattr *fa, struct fsxattr __u=
ser *ufa)
>  {
>         struct fsxattr xfa;
> -       __u32 mask =3D FS_XFLAGS_MASK;
> +       __u32 mask =3D FSX_FSXATTR_MASK;
>
>         memset(&xfa, 0, sizeof(xfa));
>         xfa.fsx_xflags =3D fa->fsx_xflags & mask;
> @@ -141,12 +141,12 @@ EXPORT_SYMBOL(copy_fsxattr_to_user);
>  static int file_attr_to_fileattr(const struct file_attr *fattr,
>                                  struct file_kattr *fa)
>  {
> -       __u64 mask =3D FS_XFLAGS_MASK;
> +       __u64 mask =3D FSX_FSXATTR_MASK;
>
>         if (fattr->fa_xflags & ~mask)
>                 return -EINVAL;
>
> -       fileattr_fill_xflags(fa, fattr->fa_xflags & ~FS_XFLAG_RDONLY_MASK=
);
> +       fileattr_fill_xflags(fa, fattr->fa_xflags & ~FSX_RDONLY_MASK);
>         fa->fsx_extsize =3D fattr->fa_extsize;
>         fa->fsx_projid =3D fattr->fa_projid;
>         fa->fsx_cowextsize =3D fattr->fa_cowextsize;
> @@ -158,7 +158,7 @@ static int copy_fsxattr_from_user(struct file_kattr *=
fa,
>                                   struct fsxattr __user *ufa)
>  {
>         struct fsxattr xfa;
> -       __u32 mask =3D FS_XFLAGS_MASK;
> +       __u32 mask =3D FSX_FSXATTR_MASK;
>
>         if (copy_from_user(&xfa, ufa, sizeof(xfa)))
>                 return -EFAULT;
> @@ -166,7 +166,7 @@ static int copy_fsxattr_from_user(struct file_kattr *=
fa,
>         if (xfa.fsx_xflags & ~mask)
>                 return -EOPNOTSUPP;
>
> -       fileattr_fill_xflags(fa, xfa.fsx_xflags & ~FS_XFLAG_RDONLY_MASK);
> +       fileattr_fill_xflags(fa, xfa.fsx_xflags & ~FSX_RDONLY_MASK);
>         fa->fsx_extsize =3D xfa.fsx_extsize;
>         fa->fsx_nextents =3D xfa.fsx_nextents;
>         fa->fsx_projid =3D xfa.fsx_projid;
> @@ -247,7 +247,7 @@ static int fileattr_set_prepare(struct inode *inode,
>
>         /* Extent size hints of zero turn off the flags. */
>         if (fa->fsx_extsize =3D=3D 0)
> -               fa->fsx_xflags &=3D ~(FS_XFLAG_EXTSIZE | FS_XFLAG_EXTSZIN=
HERIT);
> +               fa->fsx_xflags &=3D ~FSX_EXTSIZE_MASK;
>         if (fa->fsx_cowextsize =3D=3D 0)
>                 fa->fsx_xflags &=3D ~FS_XFLAG_COWEXTSIZE;
>
> @@ -290,7 +290,7 @@ int vfs_fileattr_set(const struct mnt_idmap *idmap, s=
truct dentry *dentry,
>
>         /* initialize missing bits from old_ma */
>         if (fa->flags_valid) {
> -               fa->fsx_xflags |=3D old_ma.fsx_xflags & ~FS_XFLAG_COMMON;
> +               fa->fsx_xflags |=3D old_ma.fsx_xflags & ~FSX_COMMON;
>                 fa->fsx_extsize =3D old_ma.fsx_extsize;
>                 fa->fsx_nextents =3D old_ma.fsx_nextents;
>                 fa->fsx_projid =3D old_ma.fsx_projid;
> diff --git a/fs/overlayfs/copy_up.c b/fs/overlayfs/copy_up.c
> index c147ad155b79..20f369863faf 100644
> --- a/fs/overlayfs/copy_up.c
> +++ b/fs/overlayfs/copy_up.c
> @@ -220,7 +220,7 @@ static int ovl_copy_fileattr(struct inode *inode, con=
st struct path *old,
>         newfa.flags &=3D ~OVL_COPY_FS_FLAGS_MASK;
>         newfa.flags |=3D (oldfa.flags & OVL_COPY_FS_FLAGS_MASK);
>
> -       BUILD_BUG_ON(OVL_COPY_FSX_FLAGS_MASK & ~FS_XFLAG_COMMON);
> +       BUILD_BUG_ON(OVL_COPY_FSX_FLAGS_MASK & ~FSX_COMMON);
>         newfa.fsx_xflags &=3D ~OVL_COPY_FSX_FLAGS_MASK;
>         newfa.fsx_xflags |=3D (oldfa.fsx_xflags & OVL_COPY_FSX_FLAGS_MASK=
);
>
> diff --git a/fs/overlayfs/inode.c b/fs/overlayfs/inode.c
> index f1c6df39d0ae..92df4f5c071e 100644
> --- a/fs/overlayfs/inode.c
> +++ b/fs/overlayfs/inode.c
> @@ -709,7 +709,7 @@ int ovl_fileattr_set(const struct mnt_idmap *idmap,
>  static void ovl_fileattr_prot_flags(struct inode *inode, struct file_kat=
tr *fa)
>  {
>         BUILD_BUG_ON(OVL_PROT_FS_FLAGS_MASK & ~FS_COMMON_FL);
> -       BUILD_BUG_ON(OVL_PROT_FSX_FLAGS_MASK & ~FS_XFLAG_COMMON);
> +       BUILD_BUG_ON(OVL_PROT_FSX_FLAGS_MASK & ~FSX_COMMON);
>
>         if (inode->i_flags & S_APPEND) {
>                 fa->flags |=3D FS_APPEND_FL;
> diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
> index 09e32b84e02a..79371aa93a61 100644
> --- a/include/linux/fileattr.h
> +++ b/include/linux/fileattr.h
> @@ -3,37 +3,49 @@
>  #ifndef _LINUX_FILEATTR_H
>  #define _LINUX_FILEATTR_H
>
> -/* Flags shared betwen flags/xflags */
> +/*
> + * FS_COMMON_FL/FSX_COMMON are preserved through an RMW cycle via either=
 UAPI
> + * flavor. They must NOT include flags that are read-write via one API f=
lavor
> + * and read-only in another (e.g. CASEFOLD).
> + */
>  #define FS_COMMON_FL \
>         (FS_SYNC_FL | FS_IMMUTABLE_FL | FS_APPEND_FL | \
>          FS_NODUMP_FL | FS_NOATIME_FL | FS_DAX_FL | \
>          FS_PROJINHERIT_FL | FS_VERITY_FL)
>
> -#define FS_XFLAG_COMMON \
> +#define FSX_COMMON \
>         (FS_XFLAG_SYNC | FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | \
>          FS_XFLAG_NODUMP | FS_XFLAG_NOATIME | FS_XFLAG_DAX | \
>          FS_XFLAG_PROJINHERIT | FS_XFLAG_VERITY)
>
> -/* Read-only inode flags */
> -#define FS_XFLAG_RDONLY_MASK \
> +/*
> + * Read-only xflags via FS_IOC_FS[GS]ETXATTR and file_[gs]etattr().
> + * The respective flags may still be read-write via FS_IOC_SETFLAGS.
> + */
> +#define FSX_RDONLY_MASK \
>         (FS_XFLAG_PREALLOC | FS_XFLAG_HASATTR | FS_XFLAG_VERITY | \
>          FS_XFLAG_CASEFOLD | FS_XFLAG_CASENONPRESERVING)
>
>  /* Flags to indicate valid value of fsx_ fields */
> -#define FS_XFLAG_VALUES_MASK \
> +#define FSX_VALUES_MASK \
>         (FS_XFLAG_EXTSIZE | FS_XFLAG_COWEXTSIZE)
>
>  /* Flags for directories */
> -#define FS_XFLAG_DIRONLY_MASK \
> +#define FSX_DIRONLY_MASK \
>         (FS_XFLAG_RTINHERIT | FS_XFLAG_NOSYMLINKS | FS_XFLAG_EXTSZINHERIT=
)
>
>  /* Misc settable flags */
> -#define FS_XFLAG_MISC_MASK \
> +#define FSX_MISC_MASK \
>         (FS_XFLAG_REALTIME | FS_XFLAG_NODEFRAG | FS_XFLAG_FILESTREAM)
>
> -#define FS_XFLAGS_MASK \
> -       (FS_XFLAG_COMMON | FS_XFLAG_RDONLY_MASK | FS_XFLAG_VALUES_MASK | =
\
> -        FS_XFLAG_DIRONLY_MASK | FS_XFLAG_MISC_MASK)
> +/* Flags for fa/fsx_extsize value fields */
> +#define FSX_EXTSIZE_MASK \
> +       (FS_XFLAG_EXTSIZE | FS_XFLAG_EXTSZINHERIT)
> +
> +/* Flags supported by FS_IOC_FS[GS]ETXATTR and file_[gs]etattr() */
> +#define FSX_FSXATTR_MASK \
> +       (FSX_COMMON | FSX_RDONLY_MASK | FSX_VALUES_MASK | \
> +        FSX_DIRONLY_MASK | FSX_MISC_MASK)
>
>  /*
>   * Merged interface for miscellaneous file attributes.  'flags' originat=
es from
> @@ -69,7 +81,7 @@ void fileattr_fill_flags(struct file_kattr *fa, u32 fla=
gs);
>  static inline bool fileattr_has_fsx(const struct file_kattr *fa)
>  {
>         return fa->fsx_valid &&
> -               ((fa->fsx_xflags & ~FS_XFLAG_COMMON) || fa->fsx_extsize !=
=3D 0 ||
> +               ((fa->fsx_xflags & ~FSX_COMMON) || fa->fsx_extsize !=3D 0=
 ||
>                  fa->fsx_projid !=3D 0 || fa->fsx_cowextsize !=3D 0);
>  }
>
> --
> 2.56.1.dirty
>
