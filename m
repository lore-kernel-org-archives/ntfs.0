Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796505365;
	b=PapsUvKorpdZHjmYu83jxu25km+f/ji7Upyo3iL0+H0MhMPFKWRLJquRGXL2X1/wzFtg
	 YrjmYyEUQPhPOwk40XVZgp/gJhnb/58AeVh9bCGBYoDOfvF6RzIkTOhS4QV76Ixqrfv2t
	 OY22Skt9EFYbAaxFuUxllWa4b5jiCSQqsh57ntNmJ2YDginEnUKV5Q/0W91VQNPC4anqR
	 9K3ol0ba4yAJVwJaIvtVVsUkeHtgYsLEs2p9wkXSZggfcD70cNR17kKrZFDOIDqzdNP0t
	 MrJO6B1Z6xqyZAgst7Th/mag/Njp0h7aFMVTJsd8P955Mn3HiZne/6gpDZNsplMF84w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796505365;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=sG+KsOyYCNMZv5DV4fHQgU+9Nr67d78Ahg8DiXseVOw=;
	b=m+vWQZ+SNsCcFKUPv0Cylxtl1mhY0SGmMLLPQTh96MaLd1tv29JCraPk5c3yH2+yU7e1
	 4yJKZyM37WWc1ijksowZge+e/Tax/z9sRhxhckxOKudoWkQd9FZQPuhH8Dx5MW+t+1+vC
	 oUke+e8/MbTQv0S0Mz0iFb3vkSx+M9bTvZj0CjXm6ieelDJOgC+wtAu9Nz95IP6E2M4K+
	 07sCojhTztI1WbHdiKoeWjAddT252C9Yqj5tAAWyHWmNyZcYfR8W1GKutTwsb/u+sHrrT
	 FRbKVNGRCpVs6NUXgPO/JZe6RlVRfcz1QUrsvU7ygCciA3ndMRm7bJS6YXrrHNV/hlA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MO7hFhFh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 473F5606A336
	for <ntfs@lists.linux.dev>; Sat,  5 Dec 2026 21:16:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 473F5606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MO7hFhFh
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6ae305e3bd9so3017443a12.0
        for <ntfs@lists.linux.dev>; Sat, 05 Dec 2026 13:16:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796505364; cv=none;
        d=google.com; s=arc-20260327;
        b=WXFzrr9RWYsaf/rDA28/KYqKgpmfstXcZFMfXFtfooDao0lyy9TliG1NiQG123+grb
         l4hoYtvrntIrW4TfkR+V4JTNQLZEVJxyvBgPbQV+OTUGJ+NQwff1DXVvKHqCtRcUbMZx
         /kvEepGeXt+uXIipyXtYgolHZfu1vhuZsyi3j4YUfPWPwITrFrLSkGlKxAIPG3TWj+/g
         gqBynCpIPpARe1D05lHQFR6aq/HyicNJzeLviB+ebhh4nNyc+5Rwtax741zl2TP8lYYX
         occTVwxiiBtxsEGLzy+D5GKrV8RWCIIZ8ym+t8rWrmL6MWzvFz1P3+npyq8hvlSnXaNW
         cHBw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=sG+KsOyYCNMZv5DV4fHQgU+9Nr67d78Ahg8DiXseVOw=;
        fh=Z6J3EQt7quj0T1ZDAHSvzBwU6N/r40bAtuHzoHeqzFg=;
        b=TMglH3qkjWNb9ujywMvD4L02wYkCI4e3oItKimod2JlFJj7WsXl0Ry4CEAq7/8lyG6
         UxRSjTeVllYNKHjx7s1yMgAL6bLaAD1R6PRt2OvXSiRolwGjZ5wJyS6q0WjPizw1z4/t
         zqHFb9WEWJN6yibktMsJg6hu28yfcRoL3jFL2/nxhksDi+O2cRRjtNWlGB1Fg3DuQ/Lq
         fOR6DLWrS7osFI3m1ZdfoSgH/HseqDeDPjPbne/BjjN1iSCFGcWNfHNyjX0RomdXILSW
         fYakt0C2gt1rWMooDv66PhBEsMvSByZrYTnto2NnUW4cnLbBwFYz1MOukjcAV+J810P7
         Z/4Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796505364; x=1797110164; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sG+KsOyYCNMZv5DV4fHQgU+9Nr67d78Ahg8DiXseVOw=;
        b=MO7hFhFhVrrbxEPAAO5P/csXKKMVq99PjoVNzweqPmXgJ39RqSseeuMwHp1PQEy+pe
         gCO24rVibVak3I35sbPJkE56flVwF3r9jrNIX/phRP45rj479ittujpTOT2DBZsQjtZH
         hE39x28vMz/CrXP/g6xRa0Tkq9h7BVTHdfiZLQRKHdfm8+iqd+UlcdmW6fowvhOrPK0H
         fB8r7lqjNKnhpMITBP9NNvqe4rBBhNQhQJpzXo5mCbat/3/csqPcmWuV8XoVXPhkk/Hm
         RTAURJrxf/fLHHg/TCkFsekfQWtY4uwH6TQFTCFFdR9ViH9FrlSLoU+JFAywvZtnnOSv
         aDTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796505364; x=1797110164;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sG+KsOyYCNMZv5DV4fHQgU+9Nr67d78Ahg8DiXseVOw=;
        b=iptsuKXgCFBsqxE6qzMOIMhssXn6OLx70l8Y/GPNm7EScwhow1JdUKya5EMRbSLbQU
         XSBQU42kjUOC932XVdi3c19igdB+FGChKOWdHIKrrCyaNFwQYHrgflFEi7xB0CgzKBvS
         XKWgI9D5sJyJVUn72Olq0cPzKdiCLlUF8Nsd0TubYzAjafAVzhNxH5PppAfMyuxzl5l4
         jU7gPYq/dImuWkusRNIHb0pzM8Y4xDe/vmNUtly41cZO5GnqDoJPBQDJ9GXoQL09DALK
         VJy3VVds2DK9Q5E4kBMGfVCSdBARKrqAwbM1JY5xQkOsDfM4EjxcjlQVR9diyrKhJP9p
         71yg==
X-Forwarded-Encrypted: i=1; AL+hErHYjxbRAxJ4N2WPxJisbC8RJOP5uwdulsI+6cmNLu+O3uiRLBwFW0gzeKBxqXoNnmuvL6r6@lists.linux.dev
X-Gm-Message-State: AB4q+uH5HES1DTu9YWycmfjqUpFIpoy16KOtq9PeGynPzFFIcBOkupWA
	vA1wg/JkH62pdDB/UbKL8V+j/HBilU84E70L/7ebC7+rFy7w2Lb8tNI4QO5sf6W/hsYzGfgpivb
	cRGhDre3yVSG/zsZCT75haIOY1QIt4UI=
X-Gm-Gg: AZFdTZe9ao0nntwFdMYHdSq4cwBQc/WWhm36Ta/CaLRo0gVG1pbxJ4dwo+j2vu8L7vT
	N+HrMhHv0UfojyP7H5Cb9jO0o9a5vIAj6OI9Ymuw3Lfjwo7owOPChpO/2bM8yAG+/IWbRLrK2bP
	QMwBaURxn+uKvPIwCPlbl10LQLDZtpZaP9puGJ8XpwTiHQ3x/+3zoItm1Z0mxvUSgLTNXVeY8xu
	vev4MK7YJDb9PAirWWmyivkWZAK21cdEp3Pz2y+ipQ/gQ8YrzEKftPPAvRWixLXpLUMo8AMd5sD
	ra2Ivdd1XRXv7LlAoQwc8XEyuK1mc8TNGd28ISmp0e4sj2e9ulztcnz/4fOPcz+lksXQ0EAvoyZ
	gkHdSzUYauSIE8nJYCWNci5FaLxjy3OM8/pQs05z198RBm5B7/f0KoGbhvk7mAUSS4iIuA5E=
X-Received: by 2002:a05:6402:1ed6:b0:6ba:649a:34c1 with SMTP id
 4fb4d7f45d1cf-6bcc2253034mr3017301a12.35.1796505363531; Sat, 05 Dec 2026
 13:16:03 -0800 (PST)
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-12-koray.fra@gmail.com>
In-Reply-To: <20261205142411.164484-12-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 5 Dec 2026 22:15:51 +0100
X-Gm-Features: Aa3M54pTj1fjzp0TRXvJJeSzO2kvNFrt8emAAYp3mRVzU2utUakcNSM9ayY_aqA
Message-ID: <CAOQ4uxgY4jTvhyf6Mw62v1=YPh3=1BRCogyVasrv3nwQxM+OMg@mail.gmail.com>
Subject: Re: [PATCH v5 11/12] ntfs: support the fileattr API masks in ntfs_fileattr_get/set()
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
> Add support for the new fileattr API with masks in ntfs_fileattr_get()
> and ntfs_fileattr_set().
>
> To check for unsupported xflags in the masks, add fileattr_fsx_masks_ok()
> helper and use it in place of the previous checks in ntfs_fileattr_set().
>
> Signed-off-by: koraynilay <koray.fra@gmail.com>

Nice and clean!

Reviewed-by: Amir Goldstein <amir73il@gmail.com>

> ---
>  fs/ntfs/file.c           | 67 +++++++++++++++++++++-------------------
>  include/linux/fileattr.h | 31 +++++++++++++++++++
>  2 files changed, 67 insertions(+), 31 deletions(-)
>
> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> index 68e66e7912ca..f20fa46c0d61 100644
> --- a/fs/ntfs/file.c
> +++ b/fs/ntfs/file.c
> @@ -185,6 +185,9 @@ int ntfs_fileattr_get(struct dentry *dentry, struct f=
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
> @@ -212,65 +215,67 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap=
, struct dentry *dentry,
>  {
>         struct inode *vi =3D d_inode(dentry);
>         struct ntfs_inode *ni =3D NTFS_I(vi);
> -       u32 allowed =3D NTFS_RW_XFLAGS;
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
> -       if (!fileattr_fsx_ok(fa, NTFS_RW_XFLAGS | NTFS_RO_XFLAGS))
> +       if (!fileattr_fsx_masks_ok(fa, NTFS_RW_XFLAGS, NTFS_RO_XFLAGS))
>                 return -EOPNOTSUPP;
>
> -       /* chattr passes the unchanged read-only flags back to us too. */
> -       if (NInoCompressed(ni) || NInoWofCompressed(ni))
> -               readonly |=3D FS_XFLAG_COMPR;
> -       if (NInoEncrypted(ni))
> -               readonly |=3D FS_XFLAG_ENCRYPT;
> -       if (fa->flags_valid &&
> -           ((fa->fsx_xflags ^ readonly) & (FS_XFLAG_COMPR | FS_XFLAG_ENC=
RYPT)))
> -               return -EOPNOTSUPP;
> -       allowed |=3D readonly;
> -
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
> index d62b1cafea84..d237465153ac 100644
> --- a/include/linux/fileattr.h
> +++ b/include/linux/fileattr.h
> @@ -129,6 +129,37 @@ static inline bool fileattr_fsx_ok(const struct file=
_kattr *fa,
>         return true;
>  }
>
> +/**
> + * fileattr_fsx_masks_ok - check if fileattr masks and values are valid =
and
> + * supported
> + * @fa:                pointer to the input request
> + * @allowed_rw:        bitmask of supported writable FS_XFLAG_* flags
> + * @allowed_ro:        bitmask of supported read-only FS_XFLAG_* flags
> + *
> + * Used in ->fileattr_set() by filesystems that support masks on set, in=
stead
> + * of fileattr_fsx_ok().
> + * See Documentation/filesystems/fileattr.rst for the full filesystem co=
ntract.
> + *
> + * Return: true if @fa satisfies mask invariants, only requests modifyin=
g flags
> + * in @allowed_rw and only contains supported xflags/values, false other=
wise.
> + */
> +static inline bool fileattr_fsx_masks_ok(const struct file_kattr *fa,
> +                                        const u32 allowed_rw,
> +                                        const u32 allowed_ro)
> +{
> +       if (WARN_ON_ONCE(!fa->fsx_valid || !fa->has_masks))
> +               return false;
> +
> +       if (WARN_ON_ONCE((fa->fsx_xflags & allowed_rw) &
> +                        ~fa->fsx_xflags_rw_mask))
> +               return false;
> +
> +       if (fa->fsx_xflags_rw_mask & ~allowed_rw)
> +               return false;
> +
> +       return fileattr_fsx_ok(fa, allowed_rw | allowed_ro);
> +}
> +
>  /**
>   * fileattr_has_fsx - check for extended flags/attributes
>   * @fa:                fileattr pointer
> --
> 2.56.1.dirty
>
