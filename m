Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796316969;
	b=iJEF9hbYfXtE7uM/O1UXGYAfsupF9rW2pLx11fDX+f2WnHRHrxMFfQvbZhQkmSUmNlzb
	 SmJb4w+DliVWOHKej0Z9lSDxC5mvh+ujwHS6Wr3YKZDkRXvRxgK88b4pg3vOBzL7TeBvf
	 yuj7bRPb0h/vV1m+c0cTdHYailAAnE9z0unJbccXSCpzxSp62rE11wWu6cNj7UZK+5NQr
	 RzMM4aqFlisarJPDbOHnqX5BKXRwjea/nVKCMHEfKayy8YF4mJ2HvLyzgpK1xgP9NbyTZ
	 VpZXbbkswPf9amqQllpqLwLhOI5l1tubwp6B6RK/p99dF3RjQ3yYUr/BVbSSsQSnL1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316969;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ILBzwGq7XvSGWah35i61fw67BFNLJPfKy+nDm9/S4rI=;
	b=dq13QRYbesPKZr0V/IsC+mj8EQoqoNooZU6yZ3G8W6of53FIJv0yl+pOlSieYO2PfKtm
	 rX54ruLf2vxip8dqQUiNC6kM3wLFvoXYF6NlfZZEV/Ae5HpxHFgC1QyJkYIzhS66pM7D1
	 xv+MCQGCwA2dkcB0+RMjKYc7xL+KKCD0cou/fFXO6HD8EgxBspJM1KmIKGCCsaeHNDXXN
	 OEDbpeABEssyXDj1XhAMdaGSQ8JJ7ZbU7zHtQYIO4F72GJRvSoHO2Y0g8TLl7e88bKjeE
	 AUUPVtqwD9/1xpYvcYhNQAP0FofxA3YvvjoCMgrQKSHu/RBmXH6VpfJWvkNNwHNpYrw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OVNNngBd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BCF3606A690
	for <ntfs@lists.linux.dev>; Thu,  3 Dec 2026 16:56:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BCF3606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OVNNngBd
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c505b2e1cb9so11307966b.2
        for <ntfs@lists.linux.dev>; Thu, 03 Dec 2026 08:56:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796316968; cv=none;
        d=google.com; s=arc-20260327;
        b=fl/nsgwO954rNFtNyEmiGYlfwfDWI9pPfvReHDOJudhfFuYQPBY3FznC8JDgCfapfV
         Ff07WjXYfGY5n1Nh4V4NW+Gh3JdqZEBqvMmWRid7nQ71tamSUG5A7q1VIRfg1rNwv2QJ
         CXhLAxgkZEcNK44HHj/OIsu1cR0J1pi+CIan0SIpAndd2juJW2EfVkACUOq6EQUpvcJ5
         8HAKpBs7faZPV/M12LDtG31NC+QDh76w+at4ywUnINsgGmCygHV3iQE8RLjONguMkOhr
         Kcs0X0iSWevYRhjqZtptHGVXm39d/611K8uJ5A/g/lr3VGUSDHgZvDmoDae05LLttIXX
         5xXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ILBzwGq7XvSGWah35i61fw67BFNLJPfKy+nDm9/S4rI=;
        fh=2UEyX+HL8HtlLgilek0ZSR06z2fsH1UEa70+Lt2EDEI=;
        b=Rtrz9UBBhO2lm6hZL4UKZsy7fygXZsEni0ZpuSitfKzPZ3Q81FgkSp3aYXfgSArfPQ
         xMiDJJ4GgtZrf+F5aIurK6GZqhHJFXT20ureqQ8qczO8CcgrQpLdtvQP5NlfF0kp3aiY
         3xzgrF9Un4I2n0m1QitO3d2esJ/3FvPbcKcD7u7z7Gpul6KvzFPYVx43RdA+dXIywcyH
         KIoYxfwlMtCm7Js9W+CcH7fm98VoJ61LN3iSubeF6dvsQctKa75m2rg0nQIObLP3ebQh
         jzhnrlkesrcFyBLvp+mPS/VVDy9rO3fk3A2i6IGn7xJgfVjZCmzQQChhtpM+SeVMbzOj
         gTgA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796316968; x=1796921768; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ILBzwGq7XvSGWah35i61fw67BFNLJPfKy+nDm9/S4rI=;
        b=OVNNngBdnf0X1MvHMDbzIB8++p12qesYjrg8HLrE20FYcS23bCsF0tQdQ4H5hWY+px
         7lU1wfLqfe4SHXsV/oBid+SpQgMbJxR3Xm7WHArzmaVD98bPiXieG6tb6I0/0mDthqvM
         D2aEi/CfZg0i09opLFXIcowXMotj5HNGrSfhqcNjZ1HKbYBt4Q/ai7umeqHOvXa+C5pI
         8K6PweZdCRmZtEh32QrrIjHqoPYgNC1wgGnmGutxQX0U1+2biOT0/Tl3GOxmWkixBKR6
         CGTSH+ljTdCk61tiYML9nsjaxkYNNW3aRpN43sd7e3Z9ipHei5BYMjRBdoFmKBlCXcLD
         5N+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316968; x=1796921768;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ILBzwGq7XvSGWah35i61fw67BFNLJPfKy+nDm9/S4rI=;
        b=mZclzga8zOZOokOh8ihi9qpEKnk/w5DnkPzk/hdup2KJELr1zUwznZQ0HiOThbubKI
         asKujNM+pPLCux5lRY2fj0cz2YJUKi4zeeBg3ANVPjdDzyULpTXcnOzvp5s+E+ZfP1qM
         QqcqhU774zkapRYi4XAWwPgxJKnS5kX5VW9fQUJn2c2y8OEtZBcqbiUPRGKSq0/iZ914
         XlGcD6KxcRgfaIB2ker6Z9iKYWNqRmeOk2FU3motEsn9hC0tS6FoJ93Uft01kbvX2CrH
         D4hIrLXJXSu8EKB7d0QkjG+LQa9EmG4BeSW4gQESMoPycRbeMLYWtuXfgUInUFS45SNd
         S4VA==
X-Forwarded-Encrypted: i=1; AL+hErFzfL0afTw34f5uQ46wtPOyk0P3G8ZEdwa7sLfhBERUHX2m7HK9y/TzI2coEmdiZsmcvavG@lists.linux.dev
X-Gm-Message-State: APuU4Z/HZjEO65yHH0OjmJHJj+U5gJNs9dDXwMyoqTaMwMfyeffBmPbL
	st3THDlOHVq9c8hdzdwx9It3GwjyzMa/AqiYYJNvR8D1dB+1GrLVBTlyPr+eVxLi5gm6e7r7DM8
	EPkh/w0azZtttKsRj+ku9HlDGnEZ9JRE=
X-Gm-Gg: AZFdTZf14PPhJKLFxp7o+I+f7cnXSgyh7STua7m3oYIG4KPxHP3kxJvSh4nlCMFtbQ1
	V/hKGy+pCiivMnBnusBERDjs8ZiyEETHSCtWuVO2ir0luionwOifwcD0tl4Hg86Rm5VHQT6B1YL
	WdIkpe26xa1e3Rx1bQmghq5EBl3aS5oq3nERogXB33VlPhNodBv/IrmmOOBI5I9+GJ8O7+rAJ7s
	Xc2vjKmgaQ3ElvVyuZstrVvn4FIKEQYY6qrQa6agXm1kN2D9eO4uuhSPmNIi1+XRbnF1EpIw78C
	3fbBg9kStAXrRb5YQ7lM2rSa3B9KgjVJABoVxYQkl/2ZSyW94Ykrn31AlWUHN8p4wKZkFbTDyKC
	9mMtmYlSRKfYiJ67A4V41e4+bLxDOYnMEYhDE1evmQLRt3lO4LOFRnU5EMc2aHXtV8FfLMQ==
X-Received: by 2002:a17:906:c144:b0:c51:fc9f:7073 with SMTP id
 a640c23a62f3a-c51fc9f887bmr1185096066b.11.1796316967587; Thu, 03 Dec 2026
 08:56:07 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261202215427.798262-1-koray.fra@gmail.com> <20261202215427.798262-7-koray.fra@gmail.com>
In-Reply-To: <20261202215427.798262-7-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Thu, 3 Dec 2026 17:55:55 +0100
X-Gm-Features: Aa3M54pcr6arMj81EPbPomwtouEPlDiy1BDxA5znfyjngCePxLQfI36jwUcuaag
Message-ID: <CAOQ4uxj-fy+Js_03YGQdpgb=nje6K583wZC_wRgrEbwShPqEAA@mail.gmail.com>
Subject: Re: [PATCH v4 6/7] ntfs: support the fileattr API masks in ntfs_fileattr_get/set()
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

On Wed, Dec 2, 2026 at 10:54=E2=80=AFPM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> Add support for the new fileattr API with masks in ntfs_fileattr_get()
> and ntfs_fileattr_set().
>
> To check for unsupported xflags, add fileattr_has_invalid_fsx_masks()
> helper and use it in place of the previous checks in ntfs_fileattr_set().
>
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
>  fs/ntfs/file.c           | 72 +++++++++++++++++++++++-----------------
>  include/linux/fileattr.h | 31 +++++++++++++++++
>  2 files changed, 72 insertions(+), 31 deletions(-)
>
> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> index ca088e7d636b..44c025c7280a 100644
> --- a/fs/ntfs/file.c
> +++ b/fs/ntfs/file.c
> @@ -150,6 +150,11 @@ int ntfs_file_release(struct inode *vi, struct file =
*filp)
>         return 0;
>  }
>
> +#define NTFS_RO_XFLAGS (FS_XFLAG_COMPR | FS_XFLAG_ENCRYPT | \
> +                       FS_XFLAG_CASEFOLD)
> +#define NTFS_RW_XFLAGS (FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | \
> +                       FS_XFLAG_NOATIME | FS_XFLAG_NODUMP)

I think you may have misunderstood or missed my comments about introducing =
those
in the prep patch, or maybe I missed your answer, so I will repeat it here.
Include the above and below in the prep patch...

#define NTFS_XFLAGS (NTFS_RO_XFLAGS | NTFS_RW_XFLAGS)

> +
>  /*
>   * ntfs_fileattr_get - inode_operations::fileattr_get
>   * @dentry: dentry to report the flags of
> @@ -180,6 +185,9 @@ int ntfs_fileattr_get(struct dentry *dentry, struct f=
ile_kattr *fa)
>                 xflags |=3D FS_XFLAG_CASEFOLD;
>
>         fileattr_fill_xflags(fa, xflags);
> +       fa->fsx_xflags_ro_mask =3D NTFS_RO_XFLAGS;
> +       fa->fsx_xflags_rw_mask =3D NTFS_RW_XFLAGS;
> +       fa->has_masks =3D true;
>         return 0;
>  }
>
> @@ -207,65 +215,67 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap=
, struct dentry *dentry,
>  {
>         struct inode *vi =3D d_inode(dentry);
>         struct ntfs_inode *ni =3D NTFS_I(vi);
> -       u32 allowed =3D FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | FS_XFLAG_N=
ODUMP |
> -                     FS_XFLAG_NOATIME;
> -       u32 readonly =3D 0;
> -       u32 linuxflags =3D ni->linuxflags & ~NTFS_LINUXFLAGS_MASK;
> -       unsigned int new_fl =3D 0;
> -       bool forced_immutable;
> +       u32 linuxflags =3D ni->linuxflags;
> +       u32 rw_user_mask =3D fa->fsx_xflags_rw_mask;
> +       unsigned int new_fl =3D 0, mask_fl =3D 0;
> +       unsigned int new_linuxflags =3D 0, mask_linuxflags =3D 0;
> +       bool forced_immutable =3D false;
>         int err;
>
>         err =3D ntfs_emergency_state(ni->vol);
>         if (err)
>                 return err;
>
> -       if (fa->fsx_extsize || fa->fsx_cowextsize || fa->fsx_projid)
> -               return -EOPNOTSUPP;
> -
> -       /* chattr passes the unchanged read-only flags back to us too. */
> -       if (NInoCompressed(ni) || NInoWofCompressed(ni))
> -               readonly |=3D FS_XFLAG_COMPR;
> -       if (NInoEncrypted(ni))
> -               readonly |=3D FS_XFLAG_ENCRYPT;
> -       if ((fa->fsx_xflags ^ readonly) & (FS_XFLAG_COMPR | FS_XFLAG_ENCR=
YPT))
> +       if (fileattr_has_invalid_fsx_masks(fa, NTFS_RW_XFLAGS, NTFS_RO_XF=
LAGS))

If has INVAL flag return EOPNOPSUPP? do you read how weird that sounds?
Why not has_unsupported_?

Also if you use the fileattr_has_unsupported_fsx_flags() (see below)
in prep patch,
this patch becomes:

-        if (fileattr_has_unsupported_fsx_flags(fa, NTFS_XFLAGS)
+       if (fileattr_has_unsupported_fsx_masks(fa, NTFS_RW_XFLAGS,
NTFS_RO_XFLAGS))

Do you see what I mean?

>                 return -EOPNOTSUPP;
> -       allowed |=3D readonly;
>
> -       /* Case folding is a read-only, mount-wide property. */
> -       if (!NVolCaseSensitive(ni->vol))
> -               allowed |=3D FS_XFLAG_CASEFOLD;
> -       if (fa->fsx_xflags & ~allowed)
> -               return -EOPNOTSUPP;
> -
> -       forced_immutable =3D ntfs_is_forced_immutable(vi);
> -       if (!(fa->fsx_xflags & FS_XFLAG_IMMUTABLE) && forced_immutable)
> -               return -EPERM;
> +       if (rw_user_mask & FS_XFLAG_IMMUTABLE) {
> +               forced_immutable =3D ntfs_is_forced_immutable(vi);
> +               if (!(fa->fsx_xflags & FS_XFLAG_IMMUTABLE) && forced_immu=
table)
> +                       return -EPERM;
>
> +               mask_fl |=3D S_IMMUTABLE;
> +               mask_linuxflags |=3D NTFS_LINUXFLAGS_IMMUTABLE;
> +       }
>         if (fa->fsx_xflags & FS_XFLAG_IMMUTABLE) {
>                 new_fl |=3D S_IMMUTABLE;
>                 /* Do not persist an immutable bit derived from the mount=
. */
>                 if (!forced_immutable ||
>                     (ni->linuxflags & NTFS_LINUXFLAGS_IMMUTABLE))
> -                       linuxflags |=3D NTFS_LINUXFLAGS_IMMUTABLE;
> +                       new_linuxflags |=3D NTFS_LINUXFLAGS_IMMUTABLE;
> +       }
> +
> +       if (rw_user_mask & FS_XFLAG_APPEND) {
> +               mask_fl |=3D S_APPEND;
> +               mask_linuxflags |=3D NTFS_LINUXFLAGS_APPEND;
>         }
>         if (fa->fsx_xflags & FS_XFLAG_APPEND) {
>                 new_fl |=3D S_APPEND;
> -               linuxflags |=3D NTFS_LINUXFLAGS_APPEND;
> +               new_linuxflags |=3D NTFS_LINUXFLAGS_APPEND;
>         }
> +
> +       if (rw_user_mask & FS_XFLAG_NODUMP)
> +               mask_linuxflags |=3D NTFS_LINUXFLAGS_NODUMP;
>         if (fa->fsx_xflags & FS_XFLAG_NODUMP)
> -               linuxflags |=3D NTFS_LINUXFLAGS_NODUMP;
> +               new_linuxflags |=3D NTFS_LINUXFLAGS_NODUMP;
> +
> +       if (rw_user_mask & FS_XFLAG_NOATIME) {
> +               mask_fl |=3D S_NOATIME;
> +               mask_linuxflags |=3D NTFS_LINUXFLAGS_NOATIME;
> +       }
>         if (fa->fsx_xflags & FS_XFLAG_NOATIME) {
>                 new_fl |=3D S_NOATIME;
> -               linuxflags |=3D NTFS_LINUXFLAGS_NOATIME;
> +               new_linuxflags |=3D NTFS_LINUXFLAGS_NOATIME;
>         }
>
>         mutex_lock(&ni->mrec_lock);
> -       err =3D ntfs_ea_set_linuxflags(vi, linuxflags);
> +       new_linuxflags |=3D linuxflags & ~mask_linuxflags;
> +       err =3D ntfs_ea_set_linuxflags(vi, new_linuxflags);
>         mutex_unlock(&ni->mrec_lock);
>         if (err)
>                 return err;
>
> -       inode_set_flags(vi, new_fl, S_IMMUTABLE | S_APPEND | S_NOATIME);
> +       inode_set_flags(vi, new_fl, mask_fl);
>         inode_set_ctime_current(vi);
>         mark_inode_dirty(vi);
>         return 0;
> diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
> index 898511c04f3f..2f9b9fed1600 100644
> --- a/include/linux/fileattr.h
> +++ b/include/linux/fileattr.h
> @@ -95,6 +95,37 @@ int copy_fsxattr_to_user(const struct file_kattr *fa, =
struct fsxattr __user *ufa
>  void fileattr_fill_xflags(struct file_kattr *fa, u32 xflags);
>  void fileattr_fill_flags(struct file_kattr *fa, u32 flags);
>

This would be the helper introduced in prep patch:
(document that it is used from set methods of fs that support setting
fsx flags but do not support masks)

static inline bool fileattr_has_unsupported_fsx_flags(const struct
file_kattr *fa,
                                                      u32 supported)
{
        if (fa->fsx_xflags & ~supported)
                return true;
        if (fa->fsx_extsize &&
            !(supported & (FS_XFLAG_EXTSIZE | FS_XFLAG_EXTSZINHERIT)))
                return true;
        if (fa->fsx_projid && !(supported & FS_XFLAG_PROJID))
                return true;
        if (fa->fsx_cowextsize && !(supported & FS_XFLAG_COWEXTSIZE))
                return true;
        return false;
}

> +static inline bool fileattr_has_invalid_fsx_masks(const struct file_katt=
r *fa,
> +                                                 const u32 allowed_rw,
> +                                                 const u32 allowed_ro)

This should be fileattr_has_unsupported_fsx_masks()
and document it would typically be used as a gate in
filesystem set methods which support the masks in set.

> +{
> +       const u32 allowed_all =3D allowed_rw | allowed_ro;
> +
> +       if (WARN_ON_ONCE(!fa->fsx_valid || !fa->has_masks))
> +               return true;
> +
> +       if (WARN_ON_ONCE((fa->fsx_xflags & allowed_rw) & ~fa->fsx_xflags_=
rw_mask))
> +               return true;
> +
> +       if (fa->fsx_xflags_rw_mask & ~allowed_rw)
> +               return true;
> +

        return fileattr_has_unsupported_fsx_flags(fa, allowed_rw | allowed_=
ro);
}

Do you see what I mean?

Thanks,
Amir.
